-- v1.6.4 pre-launch specs (Hark): no alcohol in any player-facing config string (room names,
-- decor kits, items, cosmetics, products, badges, events, quests), the cellar is the Pantry
-- Cellar, and the welcome badge carries the castle name.
return function(t)
	local describe, it, expect = t.describe, t.it, t.expect
	local Banned = {
		"wine", "champagne", "beer", "cocktail", "liquor", "whisky", "whiskey", "brandy", "vodka", "booze",
		"alcohol", "bar", "pub", "tavern", "ale", "rum", "gin", "sake", "cider", "mead", "vineyard", "decanter",
	}
	local BannedEmoji = { "🥂", "🍷", "🍺", "🍻", "🍸", "🍹", "🍾", "🥃" }
	local Modules = {
		"Manor", "Decor", "Items", "Gadgets", "Cosmetics", "Monetization", "Progression", "Events", "Quests",
		"Season", "Nights", "Billboards", "Match",
	}

	local function scan(v, path, out, seen)
		if type(v) == "string" then
			local low = string.lower(v)
			for _, w in Banned do
				if string.find(low, "%f[%a]" .. w .. "%f[%A]") then
					table.insert(out, path .. " = " .. v)
				end
			end
			for _, e in BannedEmoji do
				if string.find(v, e, 1, true) then
					table.insert(out, path .. " = " .. v)
				end
			end
		elseif type(v) == "table" and not seen[v] then
			seen[v] = true
			for k, x in v do
				if type(k) == "string" then
					scan(k, path .. "[key]", out, seen)
				end
				scan(x, path .. "." .. tostring(k), out, seen)
			end
		end
	end

	describe("v1.6.4 no alcohol in player-facing config", function()
		for _, name in Modules do
			it("Config/" .. name .. " has no alcohol terms", function()
				local out = {}
				scan(t.load("Config/" .. name), name, out, {})
				if #out > 0 then
					error("alcohol terms: " .. table.concat(out, "; "))
				end
				expect(#out).to.equal(0)
			end)
		end
		it("the B1 cellar is the Pantry Cellar (pantry kit), no Wine Cellar room", function()
			local M = t.load("Config/Manor")
			local D = t.load("Config/Decor")
			local found
			for _, r in M.Rooms do
				expect(string.find(string.lower(r.name), "wine", 1, true)).to.equal(nil)
				if r.id == "pantryCellar" then
					found = r
				end
			end
			expect(found ~= nil).to.equal(true)
			expect(found.name).to.equal("Pantry Cellar")
			expect(found.level).to.equal(-1)
			local theme = (D.Themes or D)[found.theme]
			expect(theme ~= nil).to.equal(true)
			expect(theme.kit).to.equal("pantry")
		end)
	end)

	describe("v1.6.4 welcome badge", function()
		it("is named for Sterling Castle and stays draft (id 0)", function()
			local P = t.load("Config/Progression")
			expect(P.Badges.Welcome.name).to.equal("Welcome to Sterling Castle")
			expect(P.Badges.Welcome.id).to.equal(0)
			for _, b in P.Badges do
				expect(string.find(b.name, "Manor", 1, true)).to.equal(nil)
				expect(b.id).to.equal(0)
			end
		end)
	end)
end
