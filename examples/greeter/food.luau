-- Walks in a random direction for a while and uses what it bumps into.
local M = {}

function M.propose(ctx)
	local me, mem = ctx.me, ctx.memory

	for _, thing in ctx.seen do
		local near = math.abs(thing.x - me.x) <= 1 and math.abs(thing.y - me.y) <= 1
		if near and thing.kind == "water" and me.thirst > 0.3 then
			return { action = "drink", priority = 0.8 }
		elseif near and thing.kind == "bush" and thing.food > 0 and me.hunger > 0.2 then
			return { action = "eat", priority = 0.7 }
		end
	end

	-- One slot for the current direction. Choose a new one after hitting an obstacle.
	if not mem.goal or me.last == "blocked" or math.random() < 0.05 then
		mem.goal = { x = me.x + math.random(-20, 20), y = me.y + math.random(-20, 20) }
	end
	return { action = "walk", x = mem.goal.x, y = mem.goal.y, priority = 0.3, memory = mem }
end

return M
