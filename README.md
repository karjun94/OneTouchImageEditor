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

## Deploy

`python deploy/build.py` writes a static copy to `deploy/site/` with a strict content security policy and an nginx snippet. `deploy/install.sh` installs that copy on an nginx server.

## Third-party files

`face_landmarker.task`, `pose_landmarker_full.task`, `selfie_multiclass_256x256.tflite` (body skin), `vision_wasm_internal.js` and `vision_wasm_internal.wasm` are from Google's MediaPipe (Apache License 2.0).

The full Pose Landmarker is used (instead of the lite model) for better accuracy on ¾ and side views. Auto body reshape strength is automatically reduced when a strong side profile is detected.
