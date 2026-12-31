# Troubleshooting

Find what you see or hear, and start with the first fix. Still stuck?
[Report a problem](https://github.com/23f3003492/splitcast/issues/new/choose).

- [Opening the app](#opening-the-app)
- [Connecting](#connecting)
- [How it sounds](#how-it-sounds)
- [Timing](#timing)
- [Keyboard and screen readers](#keyboard-and-screen-readers)
- [What each message means](#what-each-message-means)
- [Start fresh](#start-fresh)

## Opening the app

### "Windows protected your PC"

Windows shows this for any new program without a paid certificate. Choose **More info**, then **Run anyway**.

To check that your download is the real one, compare its fingerprint with `SHA256SUMS.txt` on the
[release page](https://github.com/23f3003492/splitcast/releases/latest):

```powershell
Get-FileHash .\splitcast.exe
```

### I closed it. Is it still running?

Closing the window quits Splitcast, unless you turned on **Keep playing when I close it** in Settings. Minimising it
while you're sharing keeps it playing too. In both cases its icon stays beside the clock: right-click it and choose
**Quit**.

## Connecting

### My headphones aren't in the list

1. In **Windows Settings → Bluetooth & devices**, check that they say *Connected*, not just *Paired*.
2. If your phone is using them, disconnect them there. Many headphones talk to one device at a time.
3. The headphones Windows already plays to are shown as **This PC**, not as a separate row.

### "In use elsewhere? Still trying..."

Another device or program is holding them. Disconnect them from your phone, and close any music software that takes
full control of a sound device. Splitcast keeps trying, so you don't need to press Share again.

### They keep dropping out

All Bluetooth headphones share one small radio, and some laptops can't feed several at once.

1. Sit closer, with nothing between you and the PC.
2. Share to fewer Bluetooth headphones, or use a cable for one.
3. Add a USB Bluetooth adapter, or move other USB devices away from the one you have.

## How it sounds

### Quiet, muffled or like a phone call

An app is using the headphones' microphone, which drops Bluetooth headphones to phone-call quality. Splitcast shows
**Mic in use: phone-call quality** when this happens.

1. Close the call, or the browser tab that asked for your microphone.
2. In **Windows Settings → System → Sound → Input**, choose your PC's own microphone.

### Static, crackle or an echo in one pair

The same sound may be reaching them twice.

1. Quit other apps that copy sound between devices.
2. If you use a sound enhancer, update Splitcast. Since 0.2.1 it finds the headphones behind the enhancer and doesn't
   send them a second copy.
3. Switch off any row that says **May cause an echo**.

### FxSound and other enhancers

They work together. Leave the enhancer as your Windows output, and Splitcast shows the headphones it plays to as yours.
If those headphones also appear as a separate row, play some sound for a moment so Splitcast can see where it goes.

### No sound at all

1. Play something. Splitcast shares what your PC is playing, so silence stays silent.
2. Check the volume on that person's row, and on the headphones themselves.
3. Some films and streaming apps protect their sound, and Windows won't let any app share it. Try the same thing in a
   browser.

## Timing

### Sound is behind the picture

Make one pair of headphones the Windows output, and share to the others. Video players adjust for the Windows output,
but not for devices added later.

### One person hears it before the other

Press **Sync** on the row that's early, and move the slider until they match. Splitcast remembers it for that device.

## Keyboard and screen readers

Everything works without a mouse.

| Key | What it does |
|---|---|
| Tab, Shift + Tab | Move between controls |
| Enter or Space | Press a button, or flick a switch |
| Arrow keys | Move a slider a little |
| Page Up, Page Down | Move a slider by 10 |
| Home, End | Slider all the way down or up |
| Esc | Leave Settings, or minimise |

From version 0.5.0, Splitcast says each control and what is happening through your screen reader. It needs Windows 10
version 1709 or later. We have checked what it sends, but not yet with people who rely on it every day, so
[please tell us](https://github.com/23f3003492/splitcast/issues/new/choose) what could be better.

## What each message means

| Message | Meaning |
|---|---|
| Listening now | Sound is reaching them |
| Connected, nothing playing | Ready, but your PC is silent |
| Connecting... | Windows is opening the device. Bluetooth can take a few seconds |
| All 8 places are taken | Eight devices is the limit. Switch one off to make room |
| In use elsewhere? Still trying... | It didn't open, often because a phone has it. Splitcast keeps retrying |
| Disconnected. Waiting for it... | It was switched off or went out of range, and will rejoin |
| Mic in use: phone-call quality | An app is using its microphone |
| Off. The others still hear it. | This PC is muted; everyone else keeps listening |
| May cause an echo | Playing here as well could repeat the sound |

## Start fresh

This forgets every device, volume and sync setting. Quit Splitcast first, then run:

```powershell
Remove-Item "$env:APPDATA\Splitcast\settings.txt"
```
