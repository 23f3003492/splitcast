# Changelog

## 0.5.1

- **Fixed Tab getting stuck in Settings.** Every setting can now be reached by keyboard and is spoken by screen readers.
- Ready for the Microsoft Store: opening at sign-in and checking for updates follow the Store's way when installed from
  there.

## 0.5.0

- **Speaks to screen readers.** Narrator, NVDA and others say each control, its setting, and when sharing starts or
  stops. Needs Windows 10 version 1709 or later. Please tell us how it works for you.
- **Better by keyboard.** Page Up, Page Down, Home, End and the up and down arrows now move sliders, and holding Enter no
  longer flicks a switch back and forth.
- A ninth device now says that all 8 places are taken, instead of "Trying again..." for ever.
- New [troubleshooting guide](https://github.com/23f3003492/splitcast/blob/main/docs/troubleshooting.md), and the README
  in Hindi, Spanish and Chinese.

## 0.4.2

- The volume in Splitcast now moves with your volume keys as you press them.
- Adding headphones is one simple row instead of a list of steps.

## 0.4.1

- The app icon is stored in the standard Windows format, so browsers and other apps can show it.

## 0.4.0

- **Fixed a card whose controls did nothing.** If an audio enhancer such as FxSound plays into your headphones, they
  now take the place of "This PC", with a volume and switch that work.
- **Simpler settings.** Three short groups in plain words, with a link to report a problem.
- Works with more sound drivers, including ones that can't signal when sound arrives.
- Clearer messages when nobody else is listening yet.

## 0.3.0

- **See who is listening.** Everyone hearing the sound right now gets a glowing card, moving bars and
  "Listening now". Everyone else says so too.
- **Clearer choosing.** Before you share, tick who to include. Once sound is playing, the ticks become live
  switches.
- **Settings.** Pick a light or dark theme, open at sign-in, share as soon as it opens, keep playing when you
  close the window, and choose what happens with new headphones.
- **Microphone warning.** Tells you when an app is using your Bluetooth headset's microphone, which drops it to
  phone-call quality.

## 0.2.1

- **Fixed noisy, doubled sound with audio enhancers.** If an app such as FxSound already plays into your
  headphones, Splitcast now leaves them alone instead of playing a second copy on top.
- **Closing the window now really closes Splitcast.** It used to keep playing from the tray. The minimise
  button still sends it there while you are sharing.

## 0.2.0

**New look**

- See your sound flow from this PC and split to each listener.
- Opens in the middle of the screen and remembers where you put it.
- Cards open and close smoothly, and long lists fade at the edges.

**Any audio device**

- USB headsets are recognised as headphones, and Bluetooth speakers as speakers.
- Older mono Bluetooth headsets now appear.
- Two of the same headphones are numbered so you can tell them apart.

**More reliable**

- Keeps trying when a device won't connect, for example while a phone is using it.
- Devices that drop out stay on the list and rejoin by themselves.
- Notices a device that freezes without disconnecting, and reconnects it.

## 0.1.1

- Fixed uninstalling and updating with the install script while Splitcast is running.

## 0.1.0

The first release.

- Play one PC's sound on up to eight Bluetooth, USB, HDMI and wired outputs at once.
- Works with ordinary Bluetooth headphones. No LE Audio hardware, driver or restart needed.
- Separate volume and delay for each listener.
- Keeps every listener in time by correcting for each device's own clock.
- Listeners who drop out rejoin when Windows reconnects them.
- Runs from the tray, remembers each device, and follows the Windows light or dark theme.
- Lets headphones rest when nothing is playing.
- One 213 KB file.
