# One click film

A one-page photo editor that runs entirely in the browser. Photos are never uploaded.

- 23 looks in the style of Fujifilm, Leica, Sony and Hasselblad cameras, plus classic film, instant print, black and white, and an unfiltered Original
- Flash: a direct on-camera flash effect aimed at the faces in the photo
- Makeup colour palettes: 大地色 earth tones, 奶茶色 milk tea, 豆沙色 rose bean, 蜜桃色 peach and more
- Film grain, frames, warmth and brightness
- English and Mandarin (中文) interface, with a phone layout: pinned preview, tabs, large sliders
- Face touch-ups with separate settings for each face: makeup styles for women and men, contour, skin smoothing, face and eye brightening, slim face / big eyes / nose / chin
- Auto body reshape (waist, chest, hips, arms, legs, shoulders) + manual liquify brush; works better on non-frontal poses with the full Pose Landmarker

The looks are original approximations, not official profiles, and this project is not connected to those companies.

## Run it

Serve this folder with any static web server and open `index.html`:

    python -m http.server 8770

Face detection needs an internet connection the first time, to load one script from jsDelivr.

## Check it

`selfcheck.html` opens the page in a frame and runs twelve checks on it: the picture draws, a face is found, Include body skin and Contour behave, Save gives a JPEG, every label has a Mandarin entry, and there are no script errors. It never moves a reshape dial. With the server above running, open:

    http://localhost:8770/selfcheck.html
    http://localhost:8770/selfcheck.html?page=deploy/site/index.html

The second address checks the built copy. The tab title ends as `PASS` or `FAIL (n)` after about a minute. The test photo is a MediaPipe sample portrait fetched from the internet; "Use another photo" takes one from disk instead. The check keeps its settings in memory, so your own saved settings are not touched, and the build does not copy this file to the server.

## Deploy

`python deploy/build.py` writes a static copy to `deploy/site/` with a strict content security policy and an nginx snippet. `deploy/install.sh` installs that copy on an nginx server. Run the check on the built copy before installing: a shader that does not compile passes every other check here and leaves the page blank.

## Third-party files

`face_landmarker.task`, `pose_landmarker_full.task`, `selfie_multiclass_256x256.tflite` (body skin), `vision_wasm_internal.js` and `vision_wasm_internal.wasm` are from Google's MediaPipe (Apache License 2.0).

The full Pose Landmarker is used (instead of the lite model) for better accuracy on ¾ and side views. Auto body reshape strength is automatically reduced when a strong side profile is detected.
