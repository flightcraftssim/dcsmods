BAM for DCS World, version 1.0.0
Spanish Navy Buque de Accion Maritima, P-41 Meteoro to P-46 Furor. AI ship.

INSTALL
1. Close DCS and delete any older BAM or BAM_Meteoro folder from Mods\tech.
2. Copy the folder BAM into:
     %USERPROFILE%\Saved Games\DCS\Mods\tech\
   (create Mods and tech if they do not exist; some installs use "DCS.openbeta")
3. Start DCS. The ship is in the Mission Editor under Ship, country Spain,
   as "BAM". Choose P-41 to P-46 in the paint scheme list.

If something looks wrong, the reason is usually in
Saved Games\DCS\Logs\dcs.log (search for "BAM").

FEATURES
- Six liveries with the hull numbers P-41 to P-46.
- 76 mm gun, two 25 mm mounts and two 12.7 mm machine guns set up to aim and fire.
- Flight deck for one helicopter, with railings that fold outboard. DCS moves them.
- Navigation, deck and landing lights that DCS switches on at night.
- See-through bridge windows with a simple interior (drawn within 1,200 m).

KNOWN LIMITS
- No damage or wreck model. The hangar door does not move.
- No glide slope indicator for night landings.
- The underwater hull, propellers, whip antennas, hit points, radar and infrared
  signature, turning and acceleration values are estimates.
- The deck edge, landing circle, centreline and drop line lights are estimates.
- The search radar is DCS's Perry radar; the guns use DCS's own Mk 75, M242 and M2.

The model files were made with Eagle Dynamics' Blender EDM exporter.

CHANGES IN 1.0.0
First release. Same ship as 0.7.0, with this readme rewritten.

CHANGES IN 0.2.0
New textures: two 4096 sheets with relief maps, uneven hull plating, corrected
greys, softer hull numbers, worn decks with tie-down points, light weathering.
When updating, delete the old mod folder first.

CHANGES IN 0.3.0
Six liveries, P-41 to P-46. Only the hull number differs; the ship name on the
stern was removed. Each livery now carries its own number texture, which fixes
the livery lookup in 0.1.0 and 0.2.0. Speed, range and crew follow the ship files.

CHANGES IN 0.3.1
Renamed from BAM_Meteoro to BAM (folder, unit name and livery folder). Delete the
old BAM_Meteoro folder. Missions that used the old unit need the ship placed again.

CHANGES IN 0.3.2
Hull plating is almost smooth, with much less relief, dirt and shine. The dark
area behind the hangar vents now follows the real openings.

CHANGES IN 0.4.0
Night lights, all switched together by DCS (animation argument 69):
- two white masthead lights, red and green side lights, white stern light
- green lights around the flight deck and yellow lights on the landing circle
- two floodlights on the hangar pointing down at the flight deck
There is no glide slope indicator. The light layout is an estimate.

CHANGES IN 0.5.0
- folding railings with nets around the flight deck (animation argument 150,
  switched by DCS through flight_deck_fences: 0 raised, 1 folded outboard)
- flight deck markings, hangar door bands, life rafts and quarterdeck crane
  redone from photographs of the real ships
- more detailed 25 mm and 12.7 mm guns; the 25 mm mounts turn on their own centre
- deck floodlights moved to the top corners of the hangar door

CHANGES IN 0.6.0
Night lights rebuilt from a night photograph of the real ship:
- white floodlights on the hangar wall lighting the hangar and the flight deck,
  green light strips on both hangar edges
- red lights on the forecastle, quarterdeck and masthead, green light on the mast
- brighter deck edge (green) and landing circle (yellow) lights, new white lights
  along the deck centreline and red drop line under the aft edge of the deck
- lamp glasses now glow by themselves
The deck edge, circle, centreline and drop line lights are not in the photograph.

CHANGES IN 0.7.0
- see-through bridge windows with a simple bridge interior: front consoles with
  screens, overhead panels, centre console, two watch chairs, chart table
- faint red light in the bridge at night; forecastle red light made weaker
The interior is only drawn within 1,200 m; beyond that the windows are dark.
