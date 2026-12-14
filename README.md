# HotRing Lead Capture — Google Tag Manager template

A community tag template that puts the HotRing lead-capture snippet on a site from Google Tag Manager, so a
HotRing site key can be added and changed without editing the theme.

## What it does

1. Writes the site key into `window.HotRingConfig`.
2. Injects `https://hotring.uservox.ai/s.js`, the HotRing capture script.
3. The snippet then watches forms marked with `data-hotring` (or the selector you configure) and sends each
   submission to HotRing, which calls the lead within seconds.

The tag needs a HotRing account and a site key from the HotRing dashboard (Setup tab).

## Install

1. In Google Tag Manager open **Templates → Tag Templates → New**.
2. In the template editor, paste the contents of `template.tpl` into the code view, or import the file.
3. Save. Create a tag from the template, enter the site key, and trigger it on **All Pages**.
4. Preview, then submit the container version.

The tag carries no lead data itself. Capture, consent, bot checks and the call are handled by the snippet and by
HotRing.

## Permissions

* `access_globals` — writes `HotRingConfig` so the snippet can read its configuration (GTM cannot set attributes
  on an injected script).
* `inject_script` — loads `https://hotring.uservox.ai/s.js`.
* `logging` — console output only when "Log to the browser console" is ticked.

## Links

* Product: https://uservox.ai/hotring
* Setup: https://uservox.ai/hotring/install
* Privacy: https://uservox.ai/privacy
* Terms: https://uservox.ai/terms

## Licence

Apache License 2.0 — see `LICENSE`.
