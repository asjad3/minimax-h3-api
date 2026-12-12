"""MiniMax H3 through the ImagineArt API: start frame (imagineart-2.0), then image-to-video (minimax-h3).

pip install requests, set IMAGINE_API_KEY, then: python examples/python.py
"""
import os
import sys
import time

import requests

API = "https://api.imagine.art/v1"
KEY = os.environ.get("IMAGINE_API_KEY") or sys.exit("Set IMAGINE_API_KEY (see .env.example)")
HEADERS = {"Authorization": f"Bearer {KEY}"}

FRAME_PROMPT = "Over-the-shoulder shot of one astronaut in a white suit stepping down from a single rover onto a red desert planet, a huge dust storm rolling in on the horizon, cinematic photo"
VIDEO_PROMPT = "An astronaut steps out of a rover onto a red desert planet as a huge dust storm rolls in on the horizon, her suit lights flickering on. Camera starts over her shoulder, then swings around to her visor reflecting the storm. Sound: boots crunching on gravel, radio static on the left channel, wind building on the right."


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

clip = generate("video", {"model": "minimax-h3", "input": {"image_url": frame_url, "prompt": VIDEO_PROMPT, "duration": 5, "resolution": "768P"}})
print("video:", clip["videos"][0]["url"])
