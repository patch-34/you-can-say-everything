# You can say everything

**The voice recorder that listens to you.**

[Download JSFX 1.2.0](https://github.com/patch-34/you-can-say-everything/raw/main/downloads/You_can_say_everything_1.2.0.zip) · [ReaPack](#reapack) · [Browser recorder](#browser-recorder) · [Русский](README_RU.md)

[![A man in headphones stands behind a plant. The rest of the room is empty.](media/preview.jpg)](media/demo.mp4)

Recording a podcast by yourself? Put on headphones and press Record. Every now and then, the man behind the plant will say “uh-huh,” “mm-hmm,” or “yeah.” He has no objections.

REAPER records your microphone. This JSFX listens for a gap and plays one of six short responses on the track output. Pause or stop recording and he stops too.

## Record a take

1. Put **You can say everything (Patch34)** last in the microphone track’s regular **FX** chain.
2. Choose **Record: input (audio or MIDI)**, select the microphone, arm the track and enable **Monitor Input**.
3. Wear headphones. Set **Average interval** to 4 seconds for a quick test. Record for 15 seconds and play it back.

**Keep it out of Input FX.** With input recording your take stays clean. Post-FX sends, recordings of the processed output and loopback mixes can include the responses. Anyone listening to the processed track can hear them. The effect follows the project's Record button, even when a different track is armed.

| Control | Range | Default |
| --- | --- | --- |
| Average interval | 4–45 s | 12 s |
| Reply level | −36 to −6 dB | −18 dB |

The interval varies. When a response is due, the listener waits up to 3.5 seconds for a brief gap in speech.

## Installation

Choose one method. **The plug-in works without any scripts.** Once installed, search for `Patch34` in the FX browser and add **You can say everything** to your track.

### ReaPack

In **Extensions → ReaPack → Import repositories**, add the following URL once.

```text
https://raw.githubusercontent.com/patch-34/patch34-reapack/main/index.xml
```

If you already use Patch34 Scripts, synchronize packages. In **Browse packages**, search for **You can say everything**, install the effect and click **Apply**. Restart REAPER.

### Manual installation

Unzip the [download](https://github.com/patch-34/you-can-say-everything/raw/main/downloads/You_can_say_everything_1.2.0.zip). In **Options → Show REAPER resource path**, open **Effects** and copy in the **Patch34** folder. If it exists, add just **YouCanSayEverything** inside it. Keep the PNG and six WAV files beside the JSFX. Restart REAPER.

<details>
<summary>Optional · Group effects under Developers → Patch34</summary>

If you want all your Patch34 effects in one folder, run the script once. It only changes how effects appear in the FX browser. Recording and replies work exactly the same without it.

1. Open **Actions → Show action list**.
2. If you used ReaPack, search for `Patch34_Register_JSFX.lua`. For a manual installation, choose **New action → Load ReaScript** and open that file from **Extras**.
3. Click **Run**, review the list, confirm and restart REAPER.

Open **Developers → Patch34** in the FX browser. You can run the script again after installing new effects. It backs up the existing `reaper-fxtags.ini` before making changes.

</details>

<details>
<summary>Upgrading from an early version</summary>

Keep older files for projects that use them. To migrate, note your two settings and replace the old track effect. Bypass the old Monitor companion if present.

</details>

## Browser recorder

[Download the standalone HTML](https://github.com/patch-34/you-can-say-everything/raw/main/web/index.html) or serve the `web/` directory over HTTPS. Allow microphone access. Listen to each take and save it as a mono 16-bit WAV before closing or refreshing the tab. Recordings stay in the browser. Use headphones to prevent acoustic bleed.

[Eight-second demo](media/demo.mp4) · [Patch34](https://github.com/patch-34)

An unofficial parody inspired by *The Rehearsal*. The responses are synthetic. Nathan Fielder did not record them. No affiliation or endorsement is implied. The portrait in the collage belongs to its respective rights holder.
