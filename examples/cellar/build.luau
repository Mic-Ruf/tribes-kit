-- Digs four steps down and one room behind them. Then it leaves a berry there and goes up again.
local M = {}

-- The plan runs eastwards from the start: how far, how deep, and how to dig it.
-- After four steps there is enough ground above for a ceiling.
local PLAN = {
	{ 1, -1, "down" }, { 2, -2, "down" }, { 3, -3, "down" }, { 4, -4, "down" },
	{ 5, -4, "level" }, { 6, -4, "level" },
}

function M.propose(ctx)
	local me, mem = ctx.me, ctx.memory
	if mem.done or me.hunger > 0.5 or me.thirst > 0.5 or me.energy < 0.3 then
		return nil
	end

	if not mem.start then
		for _, cell in ctx.around do
			-- Not where water would come in.
			if not cell.free or cell.height ~= 0 or cell.water_below then
				return nil
			end
		end
		mem.start = { x = me.x, y = me.y, z = me.z }
		mem.step = 1
		return { memory = mem, log = "a cellar here" }
	end

	local east, south = offset(mem.start) -- never compare remembered coordinates directly
	local x, y, z = me.x + east, me.y + south, mem.start.z
	local step = PLAN[mem.step]
	local before = PLAN[mem.step - 1] or { 0, 0 }

	-- Every cell is dug from the one before it.
	if me.x ~= x + before[1] or me.y ~= y or me.z ~= z + before[2] then
		return { action = "walk", x = x + before[1], y = y, z = z + before[2], priority = 0.4 }
	end
	if not step then
		mem.done = true
		-- With empty hands `drop` just does nothing.
		return { action = "drop", priority = 0.4, memory = mem, log = "the cellar is finished" }
	end
	if me.last == "too_hard" or me.last == "too_wet" then
		mem.done = true
		return { memory = mem, log = `stopped at step {mem.step}: {me.last}` }
	end
	for _, cell in ctx.around do
		if cell.x == x + step[1] and cell.y == y then
			if cell.water then
				mem.done = true
				return { memory = mem, log = "water came in" }
			elseif cell.z == z + step[2] then
				mem.step += 1
				return { memory = mem }
			elseif cell["safe_" .. step[3]] == false then
				mem.done = true
				return { memory = mem, log = "the ceiling would come down" }
			end
			return { action = "dig", x = cell.x, y = cell.y, way = step[3], priority = 0.4 }
		end
	end
	return nil
end

return M
