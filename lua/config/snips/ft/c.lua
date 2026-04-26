local ls = require("luasnip")
local snippet_collection = require("luasnip.session.snippet_collection")

local s = ls.s
local i = ls.insert_node
local t = ls.text_node
local c = ls.choice_node
local fmt = require("luasnip.extras.fmt").fmt

local shared = require("config.snips")
local same = shared.same

snippet_collection.clear_snippets("c")

ls.add_snippets("c", {
	s(
		{ trig = "mal", dscr = "malloc com check e free" },
		fmt(
			[[
{} = ({} *)malloc((size_t)({}) * sizeof({}));

if (!{}) {{
  fprintf(stderr, "{}");
}}

free({});
]],
			{
				i(1, "var"),
				i(2, "int"),
				i(3, "number of var"),
				same(2),
				same(1),
				i(4, "Memory Allocation Failed!"),
				same(1),
			}
		)
	),

	s(
		{ trig = "readfile", dscr = "read file" },
		fmt(
			[[
FILE* {};
char {}[BUFSIZ];
/* opcoes: {{r|r+|a|a+|w|w+}} */
char* mode = {};
char {}[] = "{}";
{} = fopen({}, mode);
if ({} == NULL) {{
    fprintf(stderr, "{}");
    exit(1);
}}
while (fgets({}, BUFSIZ, {}) != NULL)
{{
    printf("%s", {});
}}
fclose({});
]],
			{
				i(1, "fp"),
				i(2, "buffer"),
				c(3, {
					t('"r";  /* open for reading */'),
					t('"r+"; /* open for reading and writing, start at beginning */'),
					t('"a";  /* open for appending (file need not exist) */'),
					t('"a+"; /* open for reading and writing (append if file exists) */'),
					t('"w";  /* open for writing (file need not exist) */'),
					t('"w+"; /* open for reading and writing (overwrite file) */'),
				}),
				i(4, "inputFilename"),
				i(5, "/tmp/myfile.txt"),
				same(1),
				same(4),
				same(1),
				i(6, "Can't open input file!\\n"),
				same(2),
				same(1),
				same(2),
				same(1),
			}
		)
	),

	s(
		{
			trig = "if",
			name = "Conditional",
			desc = "if em C",
			wordTrig = true,
		},
		fmt(
			[[
if ({}) {{
  {}
}}
{}
]],
			{
				i(1, "condition"),
				i(2),
				i(0),
			}
		)
	),
})
