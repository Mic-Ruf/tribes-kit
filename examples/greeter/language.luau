local WORDS = { hello = "lala" }

local M = {}

function M.encode(concept)
	return WORDS[concept]
end

function M.decode(word)
	for concept, known in WORDS do
		if known == word then
			return concept
		end
	end
	return nil
end

return M
