-- Digs stairs down until water comes in. Every step goes one cell ahead and one level down.
local M = {}

local DIRS = { { 1, 0 }, { 0, 1 }, { -1, 0 }, { 0, -1 } } -- east, south, west, north

function M.propose(ctx)
	local me, mem = ctx.me, ctx.memory
	if mem.done or me.hunger > 0.5 or me.thirst > 0.5 or me.energy < 0.3 then
		return nil
	end

	if not mem.start then
		-- Flat ground, and water not far below.
		for _, cell in ctx.around do
			if not cell.free or cell.height ~= 0 or not cell.water_below then
				return nil
			end
		end
		mem.start = { x = me.x, y = me.y, z = me.z }
		mem.dir = math.random(4)
		return { memory = mem, log = "a well here" }
	end

	-- Where should I stand? As far ahead of the start as I am below it.
	local east, south = offset(mem.start) -- never compare remembered coordinates directly
	local dir = DIRS[mem.dir]
	local deep = math.max(mem.start.z - me.z, 0)
	local x, y = me.x + east + dir[1] * deep, me.y + south + dir[2] * deep
	if x ~= me.x or y ~= me.y then
		return { action = "walk", x = x, y = y, z = mem.start.z - deep, priority = 0.4 }
	end

	if me.last == "too_hard" then
		mem.done = true
		return { memory = mem, log = "stone, and no tool" }
	end
	for _, cell in ctx.around do
		if cell.x == me.x + dir[1] and cell.y == me.y + dir[2] then
			if cell.water then
				mem.done = true
				return { memory = mem, log = `water after {deep + 1} levels` }
			elseif cell.height == -1 then
				return { action = "walk", x = cell.x, y = cell.y, z = cell.z, priority = 0.4 }
			end
			return { action = "dig", x = cell.x, y = cell.y, way = "down", priority = 0.4 }
		end
	end
	return nil
end

return M
