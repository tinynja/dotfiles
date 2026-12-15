--- @since 25.5.31
--- @sync entry
-- Enter a hovered folder, otherwise open files as Enter normally does.
-- Same idea as the official yazi-rs/plugins smart-enter, minus its options.

return {
	entry = function()
		local h = cx.active.current.hovered
		ya.emit(h and h.cha.is_dir and "enter" or "open", {})
	end,
}
