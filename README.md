<sub>Last updated 2026-12-12</sub>

# MiniMax H3 API (Hailuo H3 API, MiniMax Hailuo 3, minimax-h3)

**TL;DR:** MiniMax H3 (Hailuo H3) is MiniMax's video model with stereo sound. Through the ImagineArt API it animates one start image into a 5 to 15 second clip at 480p or 768p. It costs $0.033 per second at 768p ($0.165 for a 5 s clip), from $0.03 per second at 480p.

[![GitHub stars](https://img.shields.io/github/stars/imagine-art/minimax-h3-api?style=flat&label=stars)](https://github.com/imagine-art/minimax-h3-api) [![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](./LICENSE) [![Powered by ImagineArt](https://img.shields.io/badge/Powered_by-ImagineArt-111111)](https://platform.imagine.art/models/minimax/h3?utm_source=github&utm_medium=repo&utm_campaign=minimax-h3-api&utm_content=badge)

<p align="center"><img src="./assets/hero.gif" width="800" alt="MiniMax H3 API example clip: busker plays guitar as a subway train rushes past behind him"></p>

<p align="center"><a href="./assets/clips/hero.mp4">▶ Watch with sound</a> · <a href="https://platform.imagine.art/models/minimax/h3?utm_source=github&utm_medium=repo&utm_campaign=minimax-h3-api&utm_content=hero">Try MiniMax H3 on ImagineArt</a></p>

If this page saved you time, a ⭐ helps other developers find it.

## MiniMax H3 API price

Checked 2026-12-12 on each provider's own model page, image-to-video, US dollars.

| Clip | ImagineArt | fal | Replicate | Higgsfield | muapi |
|---|---|---|---|---|---|
| 5 s, 768p | **$0.165** | $0.30 | $0.40 | – | $0.50 |
| 10 s, 768p | **$0.33** | $0.60 | $0.80 | – | $1.00 |

Looking for the cheapest MiniMax H3 API? At these list prices ImagineArt costs less than fal, Replicate, Higgsfield and muapi for every clip in the table. ImagineArt charges 10 credits per second at 480p ($0.03/s) and 11 at 768p ($0.033/s). Higgsfield lists only H3 Highspeed and H3 Lite, not base H3. "–" means not listed. [Live MiniMax H3 price](https://platform.imagine.art/models/minimax/h3?utm_source=github&utm_medium=repo&utm_campaign=minimax-h3-api&utm_content=price).

## Same prompt, 4 models

The same start frame and the same prompt, 5 seconds on each of four video models. Sound is on in every clip.

<p align="center"><img src="./assets/compare.gif" width="800" alt="One tea-pouring prompt and start frame run on Magi 2, Kling 4, Seedance 2.5 and MiniMax H3"></p>
<p align="center"><a href="./assets/clips/compare-grid.mp4">▶ Watch all 4 with sound</a> (each model's sound plays in turn)</p>

| Model | Repo | 5 s clip on ImagineArt | Watch |
|---|---|---|---|
| Magi 2 | [imagine-art/magi-2-api](https://github.com/imagine-art/magi-2-api) | being confirmed | [clip with sound](https://github.com/imagine-art/magi-2-api/blob/main/assets/clips/compare.mp4) |
| Kling 4 | [imagine-art/kling-4-api](https://github.com/imagine-art/kling-4-api) | $0.465 (720p) | [clip with sound](https://github.com/imagine-art/kling-4-api/blob/main/assets/clips/compare.mp4) |
| Seedance 2.5 | [imagine-art/seedance-2.5-api](https://github.com/imagine-art/seedance-2.5-api) | $0.975 (720p) | [clip with sound](https://github.com/imagine-art/seedance-2.5-api/blob/main/assets/clips/compare.mp4) |
| MiniMax H3 | [imagine-art/minimax-h3-api](https://github.com/imagine-art/minimax-h3-api) (this page) | $0.165 (768p) | [clip with sound](https://github.com/imagine-art/minimax-h3-api/blob/main/assets/clips/compare.mp4) |

```text
He pours the tea slowly, steam rising through the sunlight, he sets the kettle down, looks out the window and gives a small smile. Locked-off camera. Sound: kettle pour, cup clink, birds outside, quiet room.
```

<details><summary>Start frame prompt (seedream-v5.5, 16:9)</summary>

```text
Real 35mm film still, eye-level medium shot, 40mm lens. An old man in his late 70s with white stubble, thinning white hair and a lined face, wearing a grey wool cardigan over a plain collared shirt, sits at a small worn wooden kitchen table by a window in the early morning. He holds an old steel kettle with a clearly visible dent in its side, the spout just above an empty clear glass cup on the table, about to pour; nothing is pouring yet, the glass is completely empty and dry. A thin wisp of steam rises from the kettle spout. Very low, warm golden sunrise light comes through the window at a shallow angle, long warm shadows across the table, the steam glowing in the light, a small potted plant on the sill, a simple plain kitchen behind him slightly out of focus. Kodak Portra 400 grain, muted true-to-life colour, real skin texture with pores, age spots and fine wrinkles, real wool texture, real scratches on the steel. Correct hands with five fingers each. No text, no labels, no logos, no watermarks, no CGI sheen, no HDR.
```
</details>

## Contents

- [MiniMax H3 examples](#minimax-h3-examples)
- [Quickstart (60 seconds)](#quickstart-60-seconds)
- [MiniMax H3 parameters](#minimax-h3-parameters)
- [MiniMax H3 prompt tips](#minimax-h3-prompt-tips)
- [FAQ](#faq)
- [Related projects](#related-projects)

## MiniMax H3 examples

Real MiniMax H3 clips with the exact prompts that made them. Click a clip to watch with sound, copy the prompt, or run it on ImagineArt.

### Busker and passing train · 6 s

<a href="./assets/clips/hero.mp4"><img src="./assets/hero.gif" width="640" alt="MiniMax H3 example: busker plays guitar as a subway train rushes past behind him, silent preview"></a>

Video prompt (`minimax-h3-frames`, 6 s, 768P):

```text
A busker plays acoustic guitar on the subway platform while a real subway train rushes past on the track behind him from left to right, its lit windows streaking by; he keeps playing. Locked-off camera, real 35mm film look, correct hands on the strings, no text. Sound: guitar on the left channel, the train panning left to right.
```

<details><summary>Start frame prompt (seedream-v5.5, 16:9)</summary>

```text
Real 35mm film still, eye-level medium-wide shot on an old subway platform, the camera facing straight across the platform toward the far tiled wall, so the train track runs horizontally from the left edge of the frame to the right edge behind him. In the foreground on the platform a busker in his mid 30s with a short beard and a dark wool beanie, wearing a worn brown corduroy jacket, sits on a small stool on the left third of the frame playing an acoustic guitar, an open plain guitar case at his feet. Behind him the platform edge with a painted safety line, then the empty track bed running left to right, then the white old ceramic tile wall. Cool fluorescent light mixed with warm light. Kodak Vision3 500T grain, muted true-to-life colour, real skin texture with pores, real wood and fabric. Correct hands with five fingers each on the strings and frets. No text, no station names, no signs, no logos on the guitar, no watermarks, no CGI sheen, no HDR.
```
</details>

[Run this prompt on ImagineArt →](https://platform.imagine.art/models/minimax/h3?utm_source=github&utm_medium=repo&utm_campaign=minimax-h3-api&utm_content=example-hero)

### Barbershop in stereo · 6 s

<a href="./assets/clips/stereo.mp4"><img src="./assets/previews/stereo.gif" width="640" alt="MiniMax H3 example: barber runs clippers over a fade, old radio on the shelf, silent preview"></a>

Video prompt (`minimax-h3-frames`, 6 s, 768P):

```text
An old-school barbershop, a barber in a plain grey t-shirt runs clippers over a customer's fade, an old radio plays softly on a shelf. Locked-off camera, the barber stays on the left, his t-shirt stays plain grey with no print, real 35mm film look, correct hands, no text, no logos. Sound: clippers buzzing on the left, the radio on the right, low chatter in the middle.
```

<details><summary>Start frame prompt (seedream-v5.5, then nano-banana-pro edit: plain grey t-shirt, 16:9)</summary>

```text
Real 35mm film still, eye-level medium shot inside an old-school barbershop. A barber in his 40s with tattooed forearms and a short beard, wearing a white short-sleeved barber's tunic, runs electric clippers up the back of a seated customer's short fade haircut; the customer, a man in his late 20s with dark hair, sits in a classic red leather barber chair with a striped cape, seen from a three-quarter angle. On a wooden shelf to the right sits an old cream-coloured tube radio. Warm practical light, mirrors and chrome, hair clippings on the cape. Kodak Portra 400 grain, muted true-to-life colour, real skin texture with pores, correct hands with five fingers each. No text, no signs, no logos, no brand names on the clippers or radio, no posters, no watermarks, no CGI sheen, no HDR.
```
</details>

[Run this prompt on ImagineArt →](https://platform.imagine.art/models/minimax/h3?utm_source=github&utm_medium=repo&utm_campaign=minimax-h3-api&utm_content=example-stereo)

## Quickstart (60 seconds)

Get an API key at [platform.imagine.art](https://platform.imagine.art/?utm_source=github&utm_medium=repo&utm_campaign=minimax-h3-api&utm_content=quickstart), then:

```bash
export IMAGINE_API_KEY=your_key
```

`minimax-h3-frames` is image-to-video: make a start frame (any image model; here `imagineart-2.0`), then animate it.

### curl

```bash
curl -s https://api.imagine.art/v1/video/generate \
  -H "Authorization: Bearer $IMAGINE_API_KEY" -H "Content-Type: application/json" \
  -d '{"model": "minimax-h3-frames", "input": {"image_url": "https://…/start.jpg", "prompt": "the rider leans into the turn as the sun breaks through", "duration": 5, "resolution": "768P"}}'
# -> {"status":"success","data":{"id":"…"}}. Poll GET /v1/generations/<id>/status until data.status is "completed"; the clip is data.videos[0].url
```

Full loop with the start frame and polling: [`examples/curl.sh`](./examples/curl.sh).

### Node.js with [@imagineartofficial/sdk](https://github.com/imagine-art/imagine-js)

```js
import { Imagine } from "@imagineartofficial/sdk"; // npm i @imagineartofficial/sdk

const imagine = new Imagine(); // reads IMAGINE_API_KEY

const frame = await imagine.image.generate({
  model: "imagineart-2.0",
  input: { prompt: "a red motorcycle on a wet coastal road at dawn", aspect_ratio: "16:9" },
});

const clip = await imagine.video.generate({
  model: "minimax-h3-frames",
  input: { image_url: frame.images?.[0]?.url, prompt: "the rider leans into the turn as the sun breaks through", duration: 5, resolution: "768P" },
});

console.log(clip.videos?.[0]?.url);
```

### MiniMax H3 API in Python

[`examples/python.py`](./examples/python.py) uses `requests` only: `pip install requests && python examples/python.py`.

### CLI and Claude Code (sign-in, no API key)

```bash
npx imagineart video "the rider leans into the turn as the sun breaks through" --model minimax-h3 --image ./start.jpg --duration 5

claude mcp add --transport http --scope user ImagineArt https://mcp.imagine.art   # then ask Claude for a MiniMax H3 video
```

## MiniMax H3 parameters

`POST https://api.imagine.art/v1/video/generate` with `{"model": "minimax-h3-frames", "input": {…}}`. Mode: image-to-video.

| Input | Type | Required | Range | Example |
|---|---|---|---|---|
| `image_url` | string (URL) | yes | public image URL, up to 2,048 characters | `"https://…/start.jpg"` |
| `prompt` | string | yes | 1 to 2,000 characters | `"A busker plays acoustic …"` |
| `duration` | integer | no | 5 to 15 seconds | `5` |
| `resolution` | string | no | "480P" or "768P" | `"768P"` |

Output is MP4 with an AAC stereo track. Live list: `GET https://api.imagine.art/v1/models/minimax-h3-frames`.

## MiniMax H3 prompt tips

Formula: Start image: subject + place + light. Video prompt: action + camera move + `Sound:` what you hear.

- Say where sounds sit (`radio static on the left channel, wind building on the right`). H3 renders stereo.
- Move the camera past sound sources (`dolly left to right past the drums, then the bass`) to hear them pan.
- For paintings, screens or windows, say what must stay still (`the frame and the wall stay perfectly still`).
- `duration` is a number here, not a string.

Made a good MiniMax H3 clip? [Share the prompt](https://github.com/imagine-art/minimax-h3-api/issues/new?template=share-a-prompt.yml) and it may be added to the examples with credit.

## FAQ

**What is the MiniMax H3 API price?** 10 credits per second at 480p ($0.03/s) and 11 at 768p ($0.033/s). 1 credit is $0.003. Comparison with other providers: [price table](#minimax-h3-api-price).

**Is there a free tier?** Plans and any free credits are listed on [platform.imagine.art](https://platform.imagine.art/?utm_source=github&utm_medium=repo&utm_campaign=minimax-h3-api&utm_content=faq-free).

**How do I call the MiniMax H3 API from Python?** POST JSON to `/v1/video/generate` and poll `/v1/generations/<id>/status`. [`examples/python.py`](./examples/python.py) does it in about 40 lines with `requests`.

**How long can a MiniMax H3 clip be?** 15 seconds (`duration` 5 to 15).

**Does it generate audio?** Yes. Every example clip came back with an AAC stereo track. Describe the sound in the prompt; send `"generate_audio": false` to turn audio off.

**Can I use the videos commercially?** See ImagineArt's terms on [platform.imagine.art](https://platform.imagine.art/?utm_source=github&utm_medium=repo&utm_campaign=minimax-h3-api&utm_content=faq-terms).

**MiniMax H3 vs Kling 4: which should I use?** MiniMax H3: 5 to 15 s, 480p or 768p, stereo sound placement. Kling 4: 3 to 30 s, 720p or 1080p. Both made the same tea clip [above](#same-prompt-4-models); see [Kling 4 API](https://github.com/imagine-art/kling-4-api) for its examples.

**Is text-to-video available?** Yes: send a `prompt` and no `image_url` to `minimax-h3`. To animate an image, use `minimax-h3-frames`, as in the quickstart.

## Related projects

- [Magi 2 API](https://github.com/imagine-art/magi-2-api): long single takes with sound, 4 to 30 s.
- [Kling 4 API](https://github.com/imagine-art/kling-4-api): up to 30 s of motion with sound, 720p or 1080p.
- [Seedance 2.5 API](https://github.com/imagine-art/seedance-2.5-api): multi-shot scenes with sound in one call.
- [ImagineArt JavaScript SDK](https://github.com/imagine-art/imagine-js): `@imagineartofficial/sdk`, typed client with polling and retries.
- [ImagineArt CLI](https://github.com/imagine-art/cli): generate from your terminal and connect the ImagineArt MCP server with `npx imagineart`.
- [ImagineArt Skills](https://github.com/imagine-art/skills): skills for Claude Code, Codex and Cursor that make images, video, music and voice.

If this page saved you time, a ⭐ helps other developers find it. Code is [MIT](./LICENSE); the example clips and frames were made with ImagineArt.
