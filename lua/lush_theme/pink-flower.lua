-- Built with,
--
--        ,gggg,
--       d8" "8I                         ,dPYb,
--       88  ,dP                         IP'`Yb
--    8888888P"                          I8  8I
--       88                              I8  8'
--       88        gg      gg    ,g,     I8 dPgg,
--  ,aa,_88        I8      8I   ,8'8,    I8dP" "8I
-- dP" "88P        I8,    ,8I  ,8'  Yb   I8P    I8
-- Yb,_,d88b,,_   ,d8b,  ,d8b,,8'_   8) ,d8     I8,
--  "Y8P"  "Y888888P'"Y88P"`Y8P' "YY8P8P88P     `Y8
--

local lush = require("lush")
local hsl = lush.hsl

local p = {
	bg = hsl(345, 80, 92),
	bg_dark = hsl(345, 70, 85),
	fg = hsl(350, 30, 35),
	fg_light = hsl(350, 20, 60),

	pink = hsl(335, 75, 65),
	purple = hsl(280, 55, 65),
	peach = hsl(15, 75, 65),
	rose = hsl(350, 65, 55),

	error = hsl(0, 60, 60),
	warn = hsl(35, 70, 60),
	info = hsl(200, 60, 60),
	hint = hsl(150, 40, 50),
}

---@diagnostic disable: undefined-global
local theme = lush(function(injected_functions)
	local sym = injected_functions.sym
	return {
		-- UI Chrome
		Normal({ bg = p.bg, fg = p.fg }),
		NormalFloat({ bg = p.bg_dark, fg = p.fg }),
		ColorColumn({ bg = p.bg_dark }),
		Cursor({ bg = p.rose, fg = p.bg }),
		CursorLine({ bg = p.bg.darken(3) }),
		CursorColumn({ bg = p.bg.darken(3) }),
		Directory({ fg = p.pink, gui = "bold" }),
		VertSplit({ fg = p.bg_dark.darken(10), bg = p.bg }),
		Winseparator({ fg = p.bg_dark.darken(10), bg = p.bg }),
		LineNr({ fg = p.fg_light.lighten(15) }),
		CursorLineNr({ fg = p.rose, gui = "bold" }),
		MatchParen({ fg = p.pink, bg = p.bg_dark, gui = "bold" }),
		NonText({ fg = p.fg_light.lighten(20) }),
		EndOfBuffer({ fg = p.bg }),
		Visual({ bg = p.pink.lighten(20) }),
		Search({ bg = p.peach.lighten(15), fg = p.fg }),
		IncSearch({ bg = p.peach, fg = p.bg }),

		-- Popup Menu
		Pmenu({ bg = p.bg_dark, fg = p.fg }),
		PmenuSel({ bg = p.pink, fg = p.bg, gui = "bold" }),
		PmenuSbar({ bg = p.bg_dark.darken(5) }),
		PmenuThumb({ bg = p.rose }),

		-- Messages & Status
		ErrorMsg({ fg = p.error, gui = "bold" }),
		WarningMsg({ fg = p.warn, gui = "bold" }),
		MoreMsg({ fg = p.info, gui = "bold" }),
		Question({ fg = p.hint, gui = "bold" }),
		StatusLine({ bg = p.bg_dark, fg = p.fg }),
		StatusLineNC({ bg = p.bg, fg = p.fg_light }),
		TabLine({ bg = p.bg_dark, fg = p.fg_light }),
		TabLineSel({ bg = p.bg, fg = p.rose, gui = "bold" }),
		TabLineFill({ bg = p.bg_dark }),

		-- Core Syntax
		Comment({ fg = p.fg_light, gui = "italic" }),
		Constant({ fg = p.peach }),
		String({ fg = p.peach.darken(10) }),
		Character({ fg = p.peach }),
		Number({ fg = p.purple }),
		Boolean({ fg = p.purple, gui = "bold" }),
		Float({ fg = p.purple }),

		Identifier({ fg = p.fg }),
		Function({ fg = p.pink, gui = "bold" }),

		Statement({ fg = p.rose }),
		Conditional({ fg = p.rose, gui = "italic" }),
		Repeat({ fg = p.rose }),
		Label({ fg = p.rose }),
		Operator({ fg = p.fg_light.darken(10) }),
		Keyword({ fg = p.rose, gui = "bold" }),
		Exception({ fg = p.error }),

		PreProc({ fg = p.purple.darken(10) }),
		Include({ fg = p.rose }),
		Define({ fg = p.purple }),
		Macro({ fg = p.pink }),
		PreCondit({ fg = p.purple }),

		Type({ fg = p.purple }),
		StorageClass({ fg = p.rose }),
		Structure({ fg = p.purple }),
		Typedef({ fg = p.purple }),

		Special({ fg = p.pink.darken(15) }),
		SpecialChar({ fg = p.pink }),
		Tag({ fg = p.rose }),
		Delimiter({ fg = p.fg_light }),
		Debug({ fg = p.warn }),

		Underlined({ gui = "underline" }),
		Error({ fg = p.error, bg = p.error.lighten(30), gui = "bold" }),
		Todo({ fg = p.bg, bg = p.warn, gui = "bold" }),

		-- LSP Diagnostics
		DiagnosticError({ fg = p.error }),
		DiagnosticWarn({ fg = p.warn }),
		DiagnosticInfo({ fg = p.info }),
		DiagnosticHint({ fg = p.hint }),
		DiagnosticUnderlineError({ sp = p.error, gui = "undercurl" }),
		DiagnosticUnderlineWarn({ sp = p.warn, gui = "undercurl" }),
		DiagnosticUnderlineInfo({ sp = p.info, gui = "undercurl" }),
		DiagnosticUnderlineHint({ sp = p.hint, gui = "undercurl" }),

		-- Tree-Sitter
		sym("@text.literal")({ fg = p.peach }),
		sym("@text.reference")({ fg = p.pink }),
		sym("@text.title")({ fg = p.rose, gui = "bold" }),
		sym("@text.uri")({ fg = p.info, gui = "underline" }),
		sym("@text.todo")({ Todo }),
		sym("@comment")({ Comment }),
		sym("@punctuation")({ Delimiter }),
		sym("@constant")({ Constant }),
		sym("@constant.builtin")({ fg = p.peach, gui = "bold" }),
		sym("@constant.macro")({ Define }),
		sym("@define")({ Define }),
		sym("@macro")({ Macro }),
		sym("@string")({ String }),
		sym("@string.escape")({ SpecialChar }),
		sym("@character")({ Character }),
		sym("@number")({ Number }),
		sym("@boolean")({ Boolean }),
		sym("@float")({ Float }),
		sym("@function")({ Function }),
		sym("@function.builtin")({ fg = p.pink, gui = "italic" }),
		sym("@function.macro")({ Macro }),
		sym("@parameter")({ fg = p.fg.lighten(10) }),
		sym("@method")({ Function }),
		sym("@field")({ fg = p.fg }),
		sym("@property")({ fg = p.fg.lighten(10) }),
		sym("@constructor")({ fg = p.purple, gui = "bold" }),
		sym("@conditional")({ Conditional }),
		sym("@repeat")({ Repeat }),
		sym("@label")({ Label }),
		sym("@operator")({ Operator }),
		sym("@keyword")({ Keyword }),
		sym("@exception")({ Exception }),
		sym("@variable")({ Identifier }),
		sym("@type")({ Type }),
		sym("@type.definition")({ Typedef }),
		sym("@storageclass")({ StorageClass }),
		sym("@structure")({ Structure }),
		sym("@namespace")({ fg = p.purple }),
		sym("@include")({ Include }),
		sym("@preproc")({ PreProc }),
		sym("@debug")({ Debug }),
		sym("@tag")({ Tag }),
	}
end)

return theme
