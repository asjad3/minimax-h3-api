#!/usr/bin/env bash
# MiniMax H3 through the ImagineArt API: start frame (imagineart-2.0), then image-to-video (minimax-h3-frames).
# Needs IMAGINE_API_KEY, curl and jq. Run: bash examples/curl.sh
set -euo pipefail
: "${IMAGINE_API_KEY:?Set IMAGINE_API_KEY (see .env.example)}"
API=https://api.imagine.art/v1
FRAME_PROMPT="Real 35mm film still, eye-level medium-wide shot on an old subway platform, the camera facing straight across the platform toward the far tiled wall, so the train track runs horizontally from the left edge of the frame to the right edge behind him. In the foreground on the platform a busker in his mid 30s with a short beard and a dark wool beanie, wearing a worn brown corduroy jacket, sits on a small stool on the left third of the frame playing an acoustic guitar, an open plain guitar case at his feet. Behind him the platform edge with a painted safety line, then the empty track bed running left to right, then the white old ceramic tile wall. Cool fluorescent light mixed with warm light. Kodak Vision3 500T grain, muted true-to-life colour, real skin texture with pores, real wood and fabric. Correct hands with five fingers each on the strings and frets. No text, no station names, no signs, no logos on the guitar, no watermarks, no CGI sheen, no HDR."
VIDEO_PROMPT="A busker plays acoustic guitar on the subway platform while a real subway train rushes past on the track behind him from left to right, its lit windows streaking by; he keeps playing. Locked-off camera, real 35mm film look, correct hands on the strings, no text. Sound: guitar on the left channel, the train panning left to right."

post() { curl -sf "$API/$1" -H "Authorization: Bearer $IMAGINE_API_KEY" -H "Content-Type: application/json" -d "$2"; }
wait_for() {
  while :; do
    s=$(curl -sf "$API/generations/$1/status" -H "Authorization: Bearer $IMAGINE_API_KEY")
    case $(jq -r .data.status <<<"$s") in
      completed) echo "$s"; return ;;
      failed) echo "generation $1 failed" >&2; exit 1 ;;
    esac
    sleep 5
  done
}

id=$(post image/generate "$(jq -n --arg p "$FRAME_PROMPT" '{model: "imagineart-2.0", input: {prompt: $p, aspect_ratio: "16:9"}}')" | jq -r .data.id)
frame=$(wait_for "$id" | jq -r '.data.images[0].url')
echo "start frame: $frame"

id=$(post video/generate "$(jq -n --arg u "$frame" --arg p "$VIDEO_PROMPT" '{model: "minimax-h3-frames", input: {image_url: $u, prompt: $p, duration: 6, "resolution": "768P"}}')" | jq -r .data.id)
wait_for "$id" | jq -r '.data.videos[0].url'
