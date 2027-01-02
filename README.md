# Kalaw Open World
## Run
    npm install
    npm run dev     # open the Network URL on a phone on the same Wi-Fi
    npm run build   # dist/index.html, one self-contained file
## Structure
    index.html         page and touch controls
    src/main.js        renderer, player, camera, input, time and graphics presets
    src/world.js       terrain, buildings, vegetation, sky, mist, collisions
    src/character.js   GLB character and animation retargeting
    src/models/        assets
## Assets
- Michelle.glb (body) and Soldier.glb (animations): Three.js sample models. Check their licence before release.
- Everything else is generated in code. No photos are used.
## Done in this round
Run button, 4 lighting presets, 3 graphics presets with automatic downgrade, camera wall avoidance,
saved position, vegetable farm, viewpoint hill and deck, wind on pines and grass.
## Test results (headless Chromium, 412x800, software rendering)
Passed: GLB loads, joystick moves the player, station wall stops the player, camera drag, jump, no console errors.
Seen in screenshots: station, farm, viewpoint deck.
Frame rate 3-16 fps without a GPU, so it says nothing about phone speed. Memory not measured.
Not tested: a real phone, multi-touch, the Run button, other building walls.
## Remaining
NPCs, birds, sound, shops and market, guesthouses, gardens and fences, streams, GLB buildings,
ferns and bushes, terrain LOD, chunk streaming, compressed textures and meshes, ambient occlusion.
Not photorealistic, and layout is not surveyed from real Kalaw geography.

## Phase 1 terrain
Ridged hills, two peaks, western valley, lake, patchwork fields, 150 town houses, denser pines.
Headless test: walking and climbing work, no console errors. Lake and peak silhouette not visually checked. Real phone not tested.

## Phase 2 forest
src/forest.js: five pine variants with drawn needle and bark textures, near/far LOD (36 m), bushes, rocks, needle litter, grass tufts.
Trees are generated at runtime, not GLB files. Headless test passed with no errors; frame rate was lower than after Phase 1. Real phone not tested.

## Phase 3 architecture
src/buildings.js: station, platform canopy, track and carriage, market stalls, gabled hotel, timbered houses, weathered timber house, shophouses, Shan stilt houses.
Headless test: station wall stops the player, no console errors. The 150 hillside houses are still simple. Real phone not tested.

## Phase 5 atmosphere
src/atmosphere.js: distance haze and valley mist, cloud sky with sun, mist between ridges, drifting mist banks; ACES grading, soft shadows, wind gusts. Glare is a screen overlay, not true volumetric light.
Headless test passed with no errors. Sun disc, cloud motion, wind and other time presets not visually checked. Real phone not tested.

## Phase 7 villagers
src/npcs.js: 47 rigged villagers built in code (not GLB): town walkers, nuns, vendors, customers, chat groups, villagers, farmers, station passengers. Waypoint walking with wall collision, watch the player, farmers stop in Misty evening.
Headless test: walkers move, none inside walls, no errors. Talking, sitting, boarding and evening behaviour not closely checked. Real phone not tested.

## Phase 8 railway
src/railway.js: four-car train, timetable (edit TIMETABLE), station stop, boarding passengers, tunnel portals, three level crossings, information board. 1 real second = 1 game minute; a train every 2 game hours. No road vehicles exist.
Headless test: train arrives, stops and leaves; player is held at a closed crossing and beside the train, and can cross when clear; no errors. Boarding animation not closely checked. Real phone not tested.
