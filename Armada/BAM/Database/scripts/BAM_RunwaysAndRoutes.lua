-- One helicopter spot, at the centre of the painted landing circle.
-- Positions are {forward, up, starboard} in metres from the ship origin at the waterline.
local spot = {-24.9, 5.57, 0}

GT.RunWays =
{
	-- landing strip definition: start point, azimuth, length, width, ALS argument, glide path angles
	{spot, 90.0, 240.0, 7.0, 0, 2.5, 2.8, 3.0, 3.0, 3.2, 3.5},
	-- take-off and landing spot
	{spot, 0.0, 90.0, 12.0, 0, 2.5, 2.8, 3.0, 3.0, 3.2, 3.5},
}
GT.RunWays.RunwaysNumber = #GT.RunWays

GT.TaxiRoutes = {}
GT.TaxiRoutes.RoutesNumber = #GT.TaxiRoutes

GT.HelicopterSpawnTerminal =
{
	{TerminalIdx = 1, Points = {{spot, 0.0}}},
}
GT.HelicopterSpawnTerminal.TerminalNumber = #GT.HelicopterSpawnTerminal
