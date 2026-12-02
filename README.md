# KOReader User Patches

A collection of user patches and customisations for [KOReader](https://github.com/koreader/koreader), including device-specific fixes, enhancements and quality-of-life improvements.

These patches are intended to extend or improve KOReader functionality without requiring changes to its core source code.

---

## Available patches

### Kindle Voyage PagePress Buttons

**File:** `patches/2-kindle-voyage-pagekeys.lua`

The `2-` filename prefix ensures that the patch runs late in KOReader's startup sequence.

Restores the Kindle Voyage's physical PagePress buttons (left and right bezel squeeze buttons) when KOReader is launched while the Kindle framework is still running.

**The problem**

When KOReader is launched while the Kindle framework is still running, the Kindle Voyage's FSR (Force Sensitive Resistor) keypad may remain disabled. This can result in the physical PagePress buttons being unresponsive or only registering one direction.

**The fix**

The patch uses the Kindle's LIPC interface (`liblipclua`) to re-enable the FSR keypad and its previous/next page functions.

It sets the following device properties:

- `fsrkeypadEnable` – Enables the PagePress keypad.
- `fsrkeypadPrevEnable` – Enables the previous-page button.
- `fsrkeypadNextEnable` – Enables the next-page button.

The patch checks that the device is a Kindle Voyage before applying the changes and exits safely if the required LIPC library is unavailable.

**Compatibility**

Tested configuration:

- Device: Kindle Voyage
- Firmware: 5.13.6
- WinterBreak2
- KOReader launched via KPM scriptlet with the Kindle framework running

Other Kindle models, firmware versions and launch configurations have not been tested.

**Limitations**

- Designed specifically for the Kindle Voyage; other devices are not supported.
- Does not change page-turn direction or button mapping.
- Requires the Kindle LIPC interface to be available.

---

## Installation notes

Unless otherwise documented for an individual patch:

1. Connect your Kindle to a computer.
2. Navigate to your KOReader installation directory.
3. Create a folder named `patches` alongside `koreader.sh`, if it doesn't already exist.
4. Copy your chosen patch `.lua` file into the `patches` folder.
5. Safely eject the Kindle.
6. Exit and relaunch KOReader.

The resulting directory structure should look something like this:

```text
koreader/
├── koreader.sh
├── patches/
│   └── 2-kindle-voyage-pagekeys.lua
└── ...
```

Always check the individual patch documentation for device compatibility, requirements and any specific installation instructions.

## Disclaimer

These are unofficially developed patches and are not part of the standard KOReader distribution.

Use them at your own discretion. Always keep a backup of your KOReader configuration before installing or modifying patches.

## Licence

Unless otherwise specified, these patches are distributed under the GNU Affero General Public License v3.0 (AGPL-3.0).