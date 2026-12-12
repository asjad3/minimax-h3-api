// MiniMax H3 through the ImagineArt API with @imagineartofficial/sdk.
// npm i @imagineartofficial/sdk, set IMAGINE_API_KEY, then: node examples/node.mjs
import { Imagine } from "@imagineartofficial/sdk";

const FRAME_PROMPT = "Over-the-shoulder shot of one astronaut in a white suit stepping down from a single rover onto a red desert planet, a huge dust storm rolling in on the horizon, cinematic photo";
const VIDEO_PROMPT = "An astronaut steps out of a rover onto a red desert planet as a huge dust storm rolls in on the horizon, her suit lights flickering on. Camera starts over her shoulder, then swings around to her visor reflecting the storm. Sound: boots crunching on gravel, radio static on the left channel, wind building on the right.";

const imagine = new Imagine(); // reads IMAGINE_API_KEY

const frame = await imagine.image.generate({
  model: "imagineart-2.0",
  input: { prompt: FRAME_PROMPT, aspect_ratio: "16:9" },
});
console.log("start frame:", frame.images?.[0]?.url);

const clip = await imagine.video.generate(
  { model: "minimax-h3", input: { image_url: frame.images?.[0]?.url, prompt: VIDEO_PROMPT, duration: 5, resolution: "768P" } },
  { timeoutMs: 15 * 60_000 },
);
console.log("video:", clip.videos?.[0]?.url);
