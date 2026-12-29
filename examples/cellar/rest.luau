local M = {}

function M.propose(ctx)
	if ctx.me.energy < 0.3 then
		return { action = "sleep", priority = 0.75, log = "tired" }
	end
	return nil
end

return M
