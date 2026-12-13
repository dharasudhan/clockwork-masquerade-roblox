-- Lighting presets (pure data). Day = warm chandeliers; Night = deep violet emergency grid.
-- v1.6.5: Lobby/Day toned down (washed-out yellow walls on phones: lower Brightness, negative
-- exposure, dimmer + shorter-range chandeliers, less haze); Night lights less saturated/dimmer
-- (flat magenta wash on the 1st floor). Presets are global, so every floor gets them.
return {
	Presets = {
		Lobby = {
			ClockTime = 17.2, Brightness = 1.8, Ambient = { 62, 54, 48 }, OutdoorAmbient = { 104, 92, 80 },
			FogColor = { 200, 160, 120 }, FogEnd = 1200, ExposureCompensation = -0.15,
			Atmosphere = { density = 0.25, color = { 230, 190, 140 }, decay = { 140, 90, 60 }, haze = 1.2 },
			room = { color = { 255, 196, 128 }, brightness = 1.3, range = 26, roomColors = true },
		},
		Day = {
			ClockTime = 15, Brightness = 1.1, Ambient = { 52, 46, 40 }, OutdoorAmbient = { 78, 70, 62 },
			FogColor = { 180, 140, 100 }, FogEnd = 900, ExposureCompensation = -0.3,
			Atmosphere = { density = 0.28, color = { 210, 180, 150 }, decay = { 140, 90, 60 }, haze = 1.0 },
			room = { color = { 255, 196, 128 }, brightness = 1.2, range = 26, roomColors = true },
		},
		Night = {
			ClockTime = 0.5, Brightness = 0.3, Ambient = { 22, 16, 36 }, OutdoorAmbient = { 26, 20, 42 },
			FogColor = { 34, 14, 60 }, FogEnd = 260, ExposureCompensation = -0.2,
			Atmosphere = { density = 0.42, color = { 90, 40, 160 }, decay = { 40, 10, 80 }, haze = 2.2 },
			room = { color = { 140, 96, 230 }, brightness = 0.75, range = 22 },
		},
		Overdrive = {
			ClockTime = 5.6, Brightness = 0.8, Ambient = { 60, 26, 30 }, OutdoorAmbient = { 90, 50, 60 },
			FogColor = { 120, 50, 60 }, FogEnd = 320, ExposureCompensation = 0,
			Atmosphere = { density = 0.38, color = { 200, 90, 80 }, decay = { 120, 40, 60 }, haze = 1.8 },
			room = { color = { 255, 120, 70 }, brightness = 1.1, range = 24 },
		},
	},
}
