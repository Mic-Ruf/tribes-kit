local M = {}

function M.propose(ctx)
	return { action = "rest", priority = 0.1 }
end

return M
