# Kashta tent · خيمة الكشتة

An interactive 3D Saudi black-hair tent (بيت الشعر) in the desert at night. Everything is built in code with [Three.js](https://threejs.org): no models, no textures, no audio files. One HTML file.

![The camp at night](screenshots/01-camp.jpg)

## What you can do

- **Scroll** for a guided tour: out to the fire, the coffee station, the pantry, into the tent and back out.
- **Drag** to look around. **Walk freely** with W A S D / arrow keys (hold Shift to run), or the on-screen joystick on phones and tablets. `Esc` or the button returns to the tour.
- **Tap the glowing dots** to play with things (labels are in Arabic):
  - pour Arabic coffee from the dallah, add incense (3 taps fill the tent with smoke, the 4th clears it)
  - pour rice from the sack, cook it on the blue gas stove, pour it on the enamel plate, then eat it
  - deal baloot cards, throw a log on the fire, flare the fire
  - sit inside the tent or by the fire, startle the jerboa, switch on the pickup's headlights
- Wind, crickets, fire crackle and a sound per action are synthesised with the Web Audio API. Use the 🔊 button to mute.
- Walk all the way out to the lantern figure that wanders the dunes behind the camp, if you dare. There is no way back except a refresh.

| | |
|---|---|
| ![Fire and coffee](screenshots/02-fire-and-coffee.jpg) | ![Inside the tent](screenshots/03-inside-tent.jpg) |
| ![Stove and plate](screenshots/04-stove-and-plate.jpg) | ![Pickup truck](screenshots/05-truck.jpg) |

Works on phones too:

<img src="screenshots/06-mobile.jpg" width="240" alt="Mobile view with joystick">

## Run it

It is a static page. Browsers block ES modules over `file://`, so serve the folder:

```bash
python3 -m http.server 8000
# open http://localhost:8000
```

Three.js is loaded from the jsDelivr CDN through an import map, so you need a connection the first time.

## Publish with GitHub Pages

1. Push this folder to a repository (the `references/` folder is git-ignored).
2. In **Settings → Pages**, set the source to **Deploy from a branch**, branch `main`, folder `/ (root)`.
3. Your site appears at `https://<user>.github.io/<repo>/`.

Optional: for a link preview on social networks, change the `og:image` meta tag in `index.html` to the full URL of `og-image.jpg` once you know your address.

## Files

| File | Purpose |
|---|---|
| `index.html` | the whole experience (scene, tour, controls, sound) |
| `favicon.svg`, `og-image.jpg` | tab icon and share preview |
| `screenshots/` | images used in this README |

## Notes

- Needs WebGL. Tested in Chromium. Phones: the shadow map is the heaviest part; the pixel ratio is capped at 1.5 on touch screens.
- Honours `prefers-reduced-motion` (the tour follows scroll directly, with no easing).
- The pickup truck is deliberately generic (no brand marks).

## License

[MIT](LICENSE)
