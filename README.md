# Typo Fixer

Fixes your typing mistakes in any app. Type like you normally do, then click the little floating button (or press **⌥F**, Option + F). Claude fixes the spelling, typos, grammar and punctuation and puts the corrected text back where you were typing.

- **Nothing selected:** it fixes everything in the box you're typing in.
- **Some text selected:** it fixes only that part.
- Your words, tone and slang stay the same. It only fixes mistakes and doesn't rewrite anything.
- Don't like the result? Press **⌘Z** to undo it.

## Install

1. Download **Typo-Fixer.zip** from the [latest release](../../releases/latest) and unzip it.
2. Drag **Typo Fixer** into your **Applications** folder.
3. Open it. The first time, macOS will say it can't verify the developer (the app isn't notarized by Apple): go to **System Settings → Privacy & Security**, scroll down, click **Open Anyway** next to Typo Fixer, then open it again.

Works on macOS 13 (Ventura) or newer, on Apple Silicon and Intel Macs.

Or build it yourself (needs the Xcode Command Line Tools, `xcode-select --install`):

```bash
./build.sh install   # build, copy to /Applications, launch
./build.sh zip       # build Typo-Fixer.zip for sharing
```

The first time it opens:

1. **Paste your Claude API key.** Create one at [console.anthropic.com](https://console.anthropic.com) → API Keys. The key is saved only on this Mac.
2. **Allow Accessibility.** macOS asks for this. Go to System Settings → Privacy & Security → Accessibility and turn on **Typo Fixer**. The app needs it to copy and paste in other apps.

Optional: right-click the button and tick **Open at Login**.

> After you rebuild the app, macOS may stop trusting it. If the button stops working, go back to the Accessibility list, remove Typo Fixer with the − button, then add it again.

## The button

| Icon | Meaning |
|---|---|
| ✎✓ | Ready |
| … | Fixing |
| ✓ | Fixed |
| 👍 | No mistakes found |
| ⚠ | Something went wrong (a message explains what) |

Drag the button to move it. Right-click it, or click the menu bar icon, to hide it, change your API key or quit.

## How it works

1. It copies what you're typing (⌘C, or ⌘A then ⌘C).
2. It sends that text to Claude (`claude-opus-5-5`, effort set to low for speed).
3. It pastes the fixed text over the original (⌘V), then puts your clipboard back the way it was.

To use a different model, change `Claude.model` in `main.swift` and run `./build.sh install` again.
