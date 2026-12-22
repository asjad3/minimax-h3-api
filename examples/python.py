"""MiniMax H3 through the ImagineArt API: start frame (imagineart-2.0), then image-to-video (minimax-h3-frames).

pip install requests, set IMAGINE_API_KEY, then: python examples/python.py
"""
import os
import sys
import time

import requests

API = "https://api.imagine.art/v1"
KEY = os.environ.get("IMAGINE_API_KEY") or sys.exit("Set IMAGINE_API_KEY (see .env.example)")
HEADERS = {"Authorization": f"Bearer {KEY}"}

FRAME_PROMPT = "Real 35mm film still, eye-level medium-wide shot on an old subway platform, the camera facing straight across the platform toward the far tiled wall, so the train track runs horizontally from the left edge of the frame to the right edge behind him. In the foreground on the platform a busker in his mid 30s with a short beard and a dark wool beanie, wearing a worn brown corduroy jacket, sits on a small stool on the left third of the frame playing an acoustic guitar, an open plain guitar case at his feet. Behind him the platform edge with a painted safety line, then the empty track bed running left to right, then the white old ceramic tile wall. Cool fluorescent light mixed with warm light. Kodak Vision3 500T grain, muted true-to-life colour, real skin texture with pores, real wood and fabric. Correct hands with five fingers each on the strings and frets. No text, no station names, no signs, no logos on the guitar, no watermarks, no CGI sheen, no HDR."
VIDEO_PROMPT = "A busker plays acoustic guitar on the subway platform while a real subway train rushes past on the track behind him from left to right, its lit windows streaking by; he keeps playing. Locked-off camera, real 35mm film look, correct hands on the strings, no text. Sound: guitar on the left channel, the train panning left to right."


def generate(kind, body):
    r = requests.post(f"{API}/{kind}/generate", json=body, headers=HEADERS, timeout=60)
    r.raise_for_status()
    gen_id = r.json()["data"]["id"]
    while True:
        s = requests.get(f"{API}/generations/{gen_id}/status", headers=HEADERS, timeout=60)
        s.raise_for_status()
        data = s.json()["data"]
        if data["status"] == "completed":
            return data
        if data["status"] == "failed":
            sys.exit(f"generation {gen_id} failed")
        time.sleep(5)


frame = generate("image", {"model": "imagineart-2.0", "input": {"prompt": FRAME_PROMPT, "aspect_ratio": "16:9"}})
frame_url = frame["images"][0]["url"]
print("start frame:", frame_url)

clip = generate("video", {"model": "minimax-h3-frames", "input": {"image_url": frame_url, "prompt": VIDEO_PROMPT, "duration": 6, "resolution": "768P"}})
print("video:", clip["videos"][0]["url"])
