local M = {}

function M.propose(ctx)
	local me = ctx.me

	-- Did somebody greet? Strangers use other words, so we only understand our own people.
	local greeted
	for _, n in ctx.noticed do
		if n.kind == "say" and decode(n.word) == "hello" then
			greeted = n.who
		end
	end

	for _, thing in ctx.seen do
		if thing.kind == "creature" and thing.id == greeted then
			return {
				action = if thing.in_reach and me.carries > 0 then "give" else "emote",
				id = if thing.in_reach and me.carries > 0 then thing.id else nil,
				poses = if thing.in_reach and me.carries > 0 then nil else { "wave" },
				priority = 0.5,
				attitudes = { { id = thing.id, value = 0.5 } },
				log = `#{thing.id} said hello`,
			}
		end
	end

	-- `encode` is nil-safe to call, but its result may be nil in children who speak another language.
	if encode("hello") and math.random() < (ctx.tunables.talkative or 0) then
		return { action = "say", word = encode("hello"), priority = 0.5 }
	end
	return nil
end

return M
