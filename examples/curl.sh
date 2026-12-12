#!/usr/bin/env bash
# MiniMax H3 through the ImagineArt API: start frame (imagineart-2.0), then image-to-video (minimax-h3).
# Needs IMAGINE_API_KEY, curl and jq. Run: bash examples/curl.sh
set -euo pipefail
: "${IMAGINE_API_KEY:?Set IMAGINE_API_KEY (see .env.example)}"
API=https://api.imagine.art/v1
FRAME_PROMPT="Over-the-shoulder shot of one astronaut in a white suit stepping down from a single rover onto a red desert planet, a huge dust storm rolling in on the horizon, cinematic photo"
VIDEO_PROMPT="An astronaut steps out of a rover onto a red desert planet as a huge dust storm rolls in on the horizon, her suit lights flickering on. Camera starts over her shoulder, then swings around to her visor reflecting the storm. Sound: boots crunching on gravel, radio static on the left channel, wind building on the right."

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

id=$(post video/generate "$(jq -n --arg u "$frame" --arg p "$VIDEO_PROMPT" '{model: "minimax-h3", input: {image_url: $u, prompt: $p, duration: 5, "resolution": "768P"}}')" | jq -r .data.id)
wait_for "$id" | jq -r '.data.videos[0].url'
