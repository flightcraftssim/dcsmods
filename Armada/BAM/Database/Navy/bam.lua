-- Meteoro class Buque de Accion Maritima (BAM), Spanish Navy
-- Animation arguments used by bam.edm:
--   1 propellers, 2 main radar, 3 navigation radar, 69 night lights, 150 flight deck railings (0 raised, 1 folded)
--   13/14/117   76 mm gun: train, elevation, recoil
--   19/20/120   port 25 mm mount        21/22/121   starboard 25 mm mount
--   23/24       port 12.7 mm mount      25/26       starboard 12.7 mm mount

GT = {}
dofile(current_mod_path .. "/Database/scripts/BAM_RunwaysAndRoutes.lua")
GT_t.ws = 0

set_recursive_metatable(GT, GT_t.generic_ship)

GT.visual = {}
GT.visual.shape = "bam"
GT.visual.shape_dstr = ""

-- Hull and handling
GT.life             = 1800
GT.mass             = 2670000    -- kg, full load
GT.max_velocity     = 10.55      -- m/s, 20.5 kn
GT.race_velocity    = 10.55
GT.economy_velocity = 7.72       -- m/s, 15 kn
GT.economy_distance = 16112000   -- m, 8,700 nmi as published
GT.race_distance    = 3241000    -- m, estimate
GT.shipLength       = 93.9
GT.Length           = 93.9
GT.Width            = 14.2
GT.Height           = 28.5
GT.draft            = 4.2
GT.DeckLevel        = 5.57
GT.X_nose           = 40.5       -- bow wave
GT.X_tail           = -46.5      -- wake
GT.Tail_Width       = 11
GT.Gamma_max        = 0.35
GT.Om               = 0.05
GT.speedup          = 0.12
GT.R_min            = 250
GT.distFindObstacles = 325

GT.RCS               = 4000
GT.IR_emission_coeff = 0.4

GT.TACAN = false
GT.ICLS  = false

-- Helicopter
GT.numParking      = 1
GT.Plane_Num_      = 0
GT.Helicopter_Num_ = 1
GT.Landing_Point   = {-24.9, 5.57, 0}

-- Exhausts on the two hangar roof trunks
GT.exhaust =
{
	{size = 0.2, pos = {-5.4, 14.1, -4.6}},
	{size = 0.2, pos = {-5.4, 14.1,  4.6}},
}

GT.animation_arguments =
{
	flight_deck_fences = 150,   -- railings fold outboard for helicopter operations
	nav_lights      = 69,   -- all night lights, including the flight deck
	water_propeller = 1,
	radar1_rotation = 2,
	radar2_rotation = 3,
}
GT.radar1_period = 3
GT.radar2_period = 2.5

-- Damage model: area_name is the name of the matching collision mesh
GT.DM =
{
	{area_name = "BAM_HULL_FWD",       area_arg = 70, area_life = 160, area_fire = {pos = { 36.0, 5.8, 0}, size = 0.5}},
	{area_name = "BAM_HULL_MID",       area_arg = 71, area_life = 200, area_fire = {pos = {  2.0, 5.0, 0}, size = 0.6}},
	{area_name = "BAM_HULL_AFT",       area_arg = 72, area_life = 160, area_fire = {pos = {-42.0, 3.6, 0}, size = 0.5}},
	{area_name = "BAM_FLIGHT_DECK",    area_arg = 73, area_life = 160, area_fire = {pos = {-24.9, 5.7, 0}, size = 0.6}},
	{area_name = "BAM_SUPERSTRUCTURE", area_arg = 74, area_life = 160, area_fire = {pos = {  2.0,11.4, 0}, size = 0.8}},
	{area_name = "BAM_BRIDGE",         area_arg = 75, area_life = 80,  area_fire = {pos = { 19.0,13.9, 0}, size = 0.4}},
	{area_name = "BAM_DECKHOUSE",      area_arg = 76, area_life = 80,  area_fire = {pos = { 10.0,16.6, 0}, size = 0.4}},
	{area_name = "BAM_HANGAR",         area_arg = 77, area_life = 100, area_fire = {pos = { -7.0,14.0, 0}, size = 0.6}},
	{area_name = "BAM_MAST",           area_arg = 78, area_life = 40},
	{area_name = "BAM_GUN",            area_arg = 79, area_life = 50,  area_fire = {pos = { 29.7, 8.5, 0}, size = 0.3}},
}

GT.airWeaponDist = 5000
GT.airFindDist   = 60000

-- Weapon systems
GT.WS = {}
GT.WS.maxTargetDetectionRange = 80000
GT.WS.radar_type = 102
GT.WS.searchRadarMaxElevation = math.rad(50)
GT.WS.searchRadarFrequencies = {{2.9e9, 3.1e9}, {9.3e9, 9.5e9}}

local ws
local __LN

-- 1. Oto Melara 76/62 on the forecastle
ws = GT_t.inc_ws()
GT.WS[ws] = {}
set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_MK75)
GT.WS[ws].area   = "BAM_GUN"
GT.WS[ws].center = "CENTER_GUN76"
GT.WS[ws].drawArgument1 = 13
GT.WS[ws].drawArgument2 = 14
GT.WS[ws].angles = {{math.rad(140), math.rad(-140), math.rad(-5), math.rad(80)}}
GT.WS[ws].reference_angle_Y = 0
GT.WS[ws].reference_angle_Z = 0
GT.WS[ws].LN[1].reactionTime = 5
GT.WS[ws].LN[1].BR = {{connector_name = "POINT_GUN76", recoilArgument = 117, recoilTime = 0.4}}

-- 2 and 3. Mk 38 Mod 2 25 mm mounts, port and starboard
-- 4 and 5. 12.7 mm M2 machine guns, port and starboard
-- Train angles are positive to port. The bridge wings block fire close to the bow.
local function side_mount(name, launcher, area, side, arg, near, far, rest, max_elev, recoil)
	ws = GT_t.inc_ws()
	GT.WS[ws] = {}
	GT.WS[ws].area   = area
	GT.WS[ws].center = "CENTER_" .. name
	GT.WS[ws].drawArgument1 = arg
	GT.WS[ws].drawArgument2 = arg + 1
	GT.WS[ws].omegaY = math.rad(60)
	GT.WS[ws].omegaZ = math.rad(60)
	if side > 0 then
		GT.WS[ws].angles = {{math.rad(far), math.rad(near), math.rad(-15), math.rad(max_elev)}}
	else
		GT.WS[ws].angles = {{math.rad(-near), math.rad(-far), math.rad(-15), math.rad(max_elev)}}
	end
	GT.WS[ws].reference_angle_Y = math.rad(side * rest)
	GT.WS[ws].reference_angle_Z = 0

	__LN = add_launcher(GT.WS[ws], launcher)
	__LN.BR = {{connector_name = "POINT_" .. name, recoilArgument = recoil, recoilTime = recoil and 0.15 or nil}}
end

side_mount("MK38_P", GT_t.LN_t.automatic_gun_25mm,   "BAM_SUPERSTRUCTURE",  1, 19, 15, 170, 15, 40, 120)
side_mount("MK38_S", GT_t.LN_t.automatic_gun_25mm,   "BAM_SUPERSTRUCTURE", -1, 21, 15, 170, 15, 40, 121)
side_mount("M2_P",   GT_t.LN_t.machinegun_12_7_M2,   "BAM_SUPERSTRUCTURE",  1, 23, 50, 160, 90, 60)
side_mount("M2_S",   GT_t.LN_t.machinegun_12_7_M2,   "BAM_SUPERSTRUCTURE", -1, 25, 50, 160, 90, 60)

-- Identity
GT.Name             = "BAM"      -- also the livery folder name
GT.DisplayName      = _("BAM")
GT.DisplayNameShort = _("BAM")
GT.Rate             = 1500

-- Sensors: the closest radar already in DCS stands in for the real sets
GT.Sensors =
{
	OPTIC = {"long-range naval optics", "long-range naval LLTV", "long-range naval FLIR"},
	RADAR = {"perry search radar"},
}
GT.sensor = {}
set_recursive_metatable(GT.sensor, GT_t.SN_visual)
GT.sensor.height = 20.0
GT.sensor.max_range_finding_target = 60000

GT.DetectionRange = GT.airFindDist
GT.ThreatRange    = 16000
GT.Singleton      = "no"
GT.mapclasskey    = "P0091000069"
GT.attribute =
{
	wsType_Navy, wsType_Ship, wsType_ArmedShip, wsType_GenericLightArmoredShip,
	"Corvettes",
	"RADAR_BAND1_FOR_ARM",
	"RADAR_BAND2_FOR_ARM",
	"DetectionByAWACS",
	"Straight_in_approach_type",
}
GT.Categories =
{
	{name = "Armed Ship"},
	{name = "HelicopterCarrier"},
}
GT.tags      = {"Corvette and Patrol"}
GT.Countries = {"Spain"}
