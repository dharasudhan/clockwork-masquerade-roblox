-- v1.6.5 HUD/lighting review (Hark): the left HUD column clears Roblox's chat window on every
-- landscape test viewport, the lantern bar leaves room for the key badges, studs read as metres,
-- the night/day presets are toned down, and the billiard room floor is no longer green felt.
return function(t)
	local describe, it, expect = t.describe, t.it, t.expect
	local HudLayout = t.load("Logic/HudLayout")

	describe("v1.6.5 left HUD column vs the chat window", function()
		for _, vp in HudLayout.TestViewports do
			it(vp.name .. ": column below the chat window, no problems", function()
				local chat = HudLayout.chatEstimate(vp.w, vp.h, vp.touch, vp.console)
				local L = HudLayout.compute(vp.w, vp.h, vp.touch, vp.console, chat)
				local problems = HudLayout.validate(L, vp.w, vp.h)
				if #problems > 0 then
					error(table.concat(problems, "; "))
				end
				if chat then
					local cb = chat.y + chat.h
					for _, n in { "RoleChip", "SettingsMini", "FloorBadge", "Inventory", "InfoButton", "Guide", "MenuShop", "MenuClass", "MenuQuests", "MenuSettings" } do
						expect(L.el[n].y >= cb).to.equal(true)
					end
				end
			end)
		end
		it("validate flags an element under the chat window", function()
			local L = HudLayout.compute(1366, 768, false, false)
			L.chat = { x = 0, y = 0, w = 380, h = 230 }
			local found = false
			for _, p in HudLayout.validate(L, 1366, 768) do
				if string.find(p, "under the chat window", 1, true) then
					found = true
				end
			end
			expect(found).to.equal(true)
		end)
		it("lantern bar sits above the button glyph badges", function()
			for _, vp in HudLayout.TestViewports do
				local L = HudLayout.compute(vp.w, vp.h, vp.touch, vp.console, HudLayout.chatEstimate(vp.w, vp.h, vp.touch, vp.console))
				local topBtn = math.min(L.el.Button1.y, L.el.Button2.y, L.el.Button3.y)
				local badgeTop = topBtn - L.button * 0.06
				expect(L.el.Battery.y + L.el.Battery.h <= badgeTop - 6).to.equal(true)
			end
		end)
	end)

	describe("v1.6.5 lighting + rooms", function()
		it("day/lobby are not over-exposed, night is less saturated", function()
			local P = t.load("Config/Lighting").Presets
			expect(P.Day.ExposureCompensation <= -0.2).to.equal(true)
			expect(P.Day.Brightness <= 1.2).to.equal(true)
			expect(P.Day.room.brightness <= 1.3).to.equal(true)
			expect(P.Lobby.ExposureCompensation <= 0).to.equal(true)
			expect(P.Night.room.brightness <= 0.8).to.equal(true)
			expect(P.Night.Ambient[3] > P.Night.Ambient[1]).to.equal(true) -- still violet
		end)
		it("billiard room has a wood floor (not the felt green)", function()
			local D = t.load("Config/Decor")
			local th = (D.Themes or D).billiard
			expect(th.floor ~= "Forest" and th.floor ~= "Felt").to.equal(true)
			expect(th.floorMat).to.equal("WoodPlanks")
		end)
		it("version label", function()
			expect(t.load("Config/Match").Version).to.equal("v1.6.5")
		end)
	end)
end
