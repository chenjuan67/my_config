require("bookmarks"):setup({
	persist = "all",
	-- 保存"当前目录"而不是"光标下的文件/目录"，这样跳转是 cd 进去
	file_pick_mode = "parent",
	desc_format = "full",
	notify = { enable = true, timeout = 1 },
})
