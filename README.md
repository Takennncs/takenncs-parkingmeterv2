# takenncs-parkingmeterv2

FiveM QBCore script for managing parking meters. Players can pay for parking, and police can check parking payments. The script features a realistic emote animation during payment/check and a NUI interface.

---

## Features

- Players can pay for parking at meters.
- Police can check payment status.
- NUI interface with glass-style effect and status/progress display.
- Animation/emote during payment and check (`ATM` animation).
- Configurable payment amount and emote duration.
- Disables movement and combat during payment/check if configured.

---

## File Structure

```
takenncs-parkingmeterv2/
│
├─ client/
│ └─ main.lua # Client-side logic and animations
├─ server/
│ └─ main.lua # Server-side payment checks and data handling
├─ html/
│ ├─ index.html # NUI HTML
│ ├─ style.css # NUI CSS
│ └─ script.js # NUI JavaScript
├─ config.lua # Configuration settings
├─ fxmanifest.lua # Resource manifest
└─ README.md # Documentation
```

Usage

1. Add the resource to your server.cfg:

   ensure takenncs-parkingmeterv2

2. Players approach a parking meter and use the configured target option.

3. The NUI interface opens:
   - Pay Parking – triggers payment with ATM emote animation.
   - Check Payment (Police) – allows police to check payment status.

4. During payment/check, progress is displayed and the emote plays.

NUI

- Glass-style UI design
- Displays progress and status messages
- Three buttons: Pay, Check (Police), Cancel
- Transparent background, no fullscreen black overlay

Notes

- Emote works only if the animation exists on the server (anim@amb@business@atm@male@enter).
- ProgressBars settings block movement and combat during payment/check if enabled.
- Compatible with QBCore v2 and v3.

Author

- takenncs
- Script version: 2.0.0

