local ffi = require("ffi")

-- Carrega biblioteca dinâmica do tree-sitter
ffi.cdef([[
typedef struct TSLanguage TSLanguage;
typedef struct TSNode {
  const void *tree;
  uint32_t id;
  uint32_t context[4];
} TSNode;
typedef struct TSTree TSTree;
typedef struct TSParser TSParser;

TSParser *ts_parser_new(void);
void ts_parser_delete(TSParser *);
void ts_parser_set_language(TSParser *, const TSLanguage *);
TSTree *ts_parser_parse_string(
  TSParser *, const TSTree *old_tree,
  const char *string, uint32_t length
);
TSNode ts_tree_root_node(const TSTree *);
const char *ts_node_type(TSNode);
uint32_t ts_node_child_count(TSNode);
TSNode ts_node_child(TSNode, uint32_t);
]])

-- Carrega a linguagem C (muda para tree-sitter-c)
local lib = ffi.load("tree-sitter-c") -- ou "tree-sitter-java", "tree-sitter-cpp", etc.

local function read_file(path)
	local f = io.open(path, "r")
	if not f then
		return nil
	end
	local text = f:read("*a")
	f:close()
	return text
end

local function print_tree(node, indent)
	indent = indent or 0
	print(string.rep("  ", indent) .. ffi.string(ffi.C.ts_node_type(node)))
	local count = ffi.C.ts_node_child_count(node)
	for i = 0, count - 1 do
		print_tree(ffi.C.ts_node_child(node, i), indent + 1)
	end
end

local function parse_and_print(file)
	local code = read_file(file)
	if not code then
		print("Cannot open file:", file)
		return
	end

	local parser = ffi.C.ts_parser_new()
	ffi.C.ts_parser_set_language(parser, lib.tree_sitter_c())

	local tree = ffi.C.ts_parser_parse_string(parser, nil, code, #code)
	local root = ffi.C.ts_tree_root_node(tree)

	print_tree(root, 0)
end

-- Entrada por argumento:
local file = arg[1]
if not file then
	print("Usage: lua ts_print.lua <arquivo.c>")
	os.exit(1)
end

parse_and_print(file)
