local ls = require("luasnip")
local snippet_collection = require("luasnip.session.snippet_collection")

-- local snippet = ls.s
-- local snippet_from_nodes = ls.sn

local s = ls.s
local i = ls.insert_node
local t = ls.text_node
-- local d = ls.dynamic_node
local c = ls.choice_node
-- local f = ls.function_node
local fmt = require("luasnip.extras.fmt").fmt

local shared = R("config.snips")
local same = shared.same

ls.add_snippets("maple", {

	-- while
	s(
		{ trig = "wh", desc = "while loop" },
		fmt(
			[[
{} := {}:
{} := {}:

while {} <= {} do
    {}
    {} := {} + {};
end do:
{}
]],
			{
				i(1, "i"),
				i(2, "1"),
				i(3, "n"),
				i(4, "80"),
				same(1),
				same(3),
				i(5, "# código"),
				same(1),
				same(1),
				i(6, "1"),
				i(0),
			},
			{ delimiters = "{}" }
		)
	),

	-- for
	s(
		{ trig = "for", desc = "for from by to" },
		fmt(
			[[
for {} from {} by {} to {} do
    {}
end do;
{}
]],
			{
				i(1, "i"),
				i(2, "6"),
				i(3, "2"),
				i(4, "10"),
				i(5, "print(i)"), -- corpo é livre; se quiser, troque por print({same(1)}) manualmente
				i(0),
			},
			{ delimiters = "{}" }
		)
	),

	-- forw (for ... while)
	s(
		{ trig = "forw", desc = "for ... while" },
		fmt(
			[[
{} := {}:
for {} from {} by {} while {} < {} do
    {} := {} + {};
end do:
{};
{}
]],
			{
				i(1, "tot"),
				i(2, "0"),
				i(3, "i"),
				i(4, "11"),
				i(5, "2"),
				same(3),
				i(6, "100"),
				same(1),
				same(1),
				same(3),
				same(1),
				i(0),
			},
			{ delimiters = "{}" }
		)
	),

	-- forin
	s(
		{ trig = "forin", desc = "for ... in list" },
		fmt(
			[[
{} := {}:
for {} in {} do
    {} := {} * {};
end do:
{};
{}
]],
			{
				i(1, "tot"),
				i(2, "1"),
				i(3, "z"),
				i(4, "1, x, y, q^2, 3"),
				same(1),
				same(1),
				same(3),
				same(1),
				i(0),
			},
			{ delimiters = "{}" }
		)
	),

	-- autolist
	s(
		{ trig = "autolist", desc = "auto list while" },
		fmt(
			[[
{} := {}:
[({} := {}), (while ({} := {}+1) < {} do {} end do)];
{}
]],
			{
				i(1, "N"),
				i(2, "30"),
				i(3, "i"),
				i(4, "8"),
				same(3),
				same(3),
				same(1),
				same(3),
				i(0),
			},
			{ delimiters = "{}" }
		)
	),

	-- Linear algebra
	s(
		{ trig = "linear", desc = "with(LinearAlgebra)" },
		fmt(
			[[
with(LinearAlgebra):
{}
]],
			{
				i(0),
			},
			{ delimiters = "{}" }
		)
	),

	-- cross product
	s(
		{ trig = "cross", desc = "VectorCalculus[CrossProduct]" },
		fmt(
			[[
VectorCalculus[CrossProduct]({}, {});
{}
]],
			{
				i(1, "u"),
				i(2, "v"),
				i(0),
			},
			{ delimiters = "{}" }
		)
	),

	-- dot product
	s(
		{ trig = "dot", desc = "VectorCalculus[DotProduct]" },
		fmt(
			[[
VectorCalculus[DotProduct]({}, {});
{}
]],
			{
				i(1, "u"),
				i(2, "v"),
				i(0),
			},
			{ delimiters = "{}" }
		)
	),
	-- vetor 2D
	s(
		{ trig = "v2", desc = "vetor := <x, y> (2D)" },
		fmt(
			[[
{} := <{}, {}>;
{}
]],
			{
				i(1, "vetor"),
				i(2, "x"),
				i(3, "y"),
				i(0),
			},
			{ delimiters = "{}" }
		)
	),

	-- vetor 3D
	s(
		{ trig = "v3", desc = "vetor := <x, y, z> (3D)" },
		fmt(
			[[
{} := <{}, {}, {}>;
{}
]],
			{
				i(1, "vetor"),
				i(2, "x"),
				i(3, "y"),
				i(4, "z"),
				i(0),
			},
			{ delimiters = "{}" }
		)
	),

	-- ponto 2D
	s(
		{ trig = "p2", desc = "point := [x, y]" },
		fmt(
			[[
{} := [{}, {}];
{}
]],
			{
				i(1, "point"),
				i(2, "x"),
				i(3, "y"),
				i(0),
			},
			{ delimiters = "{}" }
		)
	),

	-- ponto 3D
	s(
		{ trig = "p3", desc = "point := [x, y, z]" },
		fmt(
			[[
{} := [{}, {}, {}];
{}
]],
			{
				i(1, "point"),
				i(2, "x"),
				i(3, "y"),
				i(4, "z"),
				i(0),
			},
			{ delimiters = "{}" }
		)
	),

	-- matriz 2x2
	s(
		{ trig = "m2x2", desc = "matrix := <a11, a12; ...>" },
		fmt(
			[[
{} := <
{}, {};
{}, {}
>;
{}
]],
			{
				i(1, "matrix"),
				i(2, "a11"),
				i(3, "a12"),
				i(4, "a21"),
				i(5, "a22"),
				i(0),
			},
			{ delimiters = "{}" }
		)
	),

	-- matriz 3x3
	s(
		{ trig = "m3x3", desc = "matrix := <a11, a12, a13; ...>" },
		fmt(
			[[
{} := <
{}, {}, {};
{}, {}, {};
{}, {}, {}
>;
{}
]],
			{
				i(1, "matrix"),
				i(2, "a11"),
				i(3, "a12"),
				i(4, "a13"),
				i(5, "a21"),
				i(6, "a22"),
				i(7, "a23"),
				i(8, "a31"),
				i(9, "a32"),
				i(10, "a33"),
				i(0),
			},
			{ delimiters = "{}" }
		)
	),
	-- Vector row
	s(
		{ trig = "vrow", desc = "Vector[row]([ ... ])" },
		fmt(
			[[
{} := Vector[row]([{}, {}, {}, {}]);
{}
]],
			{
				i(1, "v"),
				i(2, "1"),
				i(3, "2"),
				i(4, "3"),
				i(5, "4"),
				i(0),
			},
			{ delimiters = "{}" }
		)
	),

	-- Vector column
	s(
		{ trig = "vcol", desc = "Vector[column]([ ... ])" },
		fmt(
			[[
{} := Vector[column]([{}, {}, {}, {}]);
{}
]],
			{
				i(1, "v"),
				i(2, "1"),
				i(3, "2"),
				i(4, "3"),
				i(5, "4"),
				i(0),
			},
			{ delimiters = "{}" }
		)
	),

	-- Identity Matrix
	s(
		{ trig = "MI", desc = "Identity Matrix" },
		fmt(
			[[
{} := LinearAlgebra:-IdentityMatrix({});
{}
]],
			{
				i(1, "M"),
				i(2, "3"),
				i(0),
			},
			{ delimiters = "{}" }
		)
	),

	-- Matrix with rule M(i,j) -> ...
	s(
		{ trig = "Mij", desc = "Matrix( , , (i,j)-> )" },
		fmt(
			[[
{} := Matrix({}, {}, (i, j) -> {});
{}
]],
			{
				i(1, "M"),
				i(2, "3"),
				i(3, "3"),
				i(4, "3*i + j - 3"),
				i(0),
			},
			{ delimiters = "{}" }
		)
	),

	-- Function definition
	s(
		{ trig = "fun", desc = "f := x -> x^2; f(x);" },
		fmt(
			[[
{} := {} -> {};
{}({});
{}
]],
			{
				i(1, "f"),
				i(2, "x"),
				i(3, "x^2"),
				same(1),
				same(2),
				i(0),
			},
			{ delimiters = "{}" }
		)
	),
	-- Determinant
	s(
		{ trig = "det", desc = "determinant(Matrix)" },
		fmt(
			[[
{} := Determinant({});
{}
]],
			{
				i(1, "value"),
				i(2, "Matrix"),
				i(0),
			},
			{ delimiters = "{}" }
		)
	),
	-- MatrixInverse
	s(
		{ trig = "inv", desc = "MatrixInverse(Matrix)" },
		fmt(
			[[
{} := MatrixInverse({});
{}
]],
			{
				i(1, "invMatrix"),
				i(2, "Matrix"),
				i(0),
			},
			{ delimiters = "{}" }
		)
	),
	-- MatrixInverse
	s(
		{ trig = "invab", desc = "inv(A).B" },
		fmt(
			[[
with(LinearAlgebra);
{} := (MatrixInverse({})) . {};
{}
]],
			{
				i(1, "s"),
				i(2, "A"),
				i(3, "B"),
				i(0),
			},
			{ delimiters = "{}" }
		)
	),
	-- cofactor (produto vetorial usando cofator)
	s(
		{ trig = "cof", desc = "Produto vetorial usando cofator" },
		fmt(
			[[
with(LinearAlgebra):
  Determinant(SubMatrix({},[2,3], [2,3])) * {}(1,1)
- Determinant(SubMatrix({},[2,3], [1,3])) * {}(1,2)
+ Determinant(SubMatrix({},[2,3], [1,2])) * {}(1,3);
{}
]],
			{
				i(1, "M"),
				same(1),
				same(1),
				same(1),
				same(1),
				same(1),
				i(0),
			},
			{ delimiters = "{}" }
		)
	),
	-- if / elif / else (bloco simples)
	s(
		{ trig = "if", desc = "if/elif/else" },
		fmt(
			[[
if {} then
    {}
elif {} then
    {}
else
    {}
end if;
{}
]],
			{ i(1, "cond1"), i(2, "# bloco 1"), i(3, "cond2"), i(4, "# bloco 2"), i(5, "# bloco else"), i(0) },
			{ delimiters = "{}" }
		)
	),

	-- proc básico
	s(
		{ trig = "proc", desc = "procedure básica" },
		fmt(
			[[
{} := proc({})
    local {};
    {}
end proc;
{}
]],
			{ i(1, "f"), i(2, "x"), i(3, "tmp"), i(4, "# corpo"), i(0) },
			{ delimiters = "{}" }
		)
	),

	-- proc com remember (memoization)
	s(
		{ trig = "procr", desc = "procedure com option remember" },
		fmt(
			[[
{} := proc({})
    option remember;
    local {};
    {}
end proc;
{}
]],
			{ i(1, "f"), i(2, "n"), i(3, "t"), i(4, "# corpo"), i(0) },
			{ delimiters = "{}" }
		)
	),

	-- assume
	s(
		{ trig = "assume", desc = "assume variáveis" },
		fmt(
			[[
assume({}::{}):
{}
]],
			{ i(1, "x"), i(2, "real"), i(0) },
			{ delimiters = "{}" }
		)
	),

	-- diff / int / sum / seq
	s(
		{ trig = "diff", desc = "derivada" },
		fmt(
			[[
{} := diff({}, {});
{}
]],
			{ i(1, "df"), i(2, "f(x)"), i(3, "x"), i(0) },
			{ delimiters = "{}" }
		)
	),

	s(
		{ trig = "int", desc = "integral" },
		fmt(
			[[
{} := int({}, {});
{}
]],
			{ i(1, "I"), i(2, "f(x)"), i(3, "x"), i(0) },
			{ delimiters = "{}" }
		)
	),

	s(
		{ trig = "sum", desc = "somatório" },
		fmt(
			[[
{} := sum({}, {}={}..{});
{}
]],
			{ i(1, "S"), i(2, "a_k"), i(3, "k"), i(4, "1"), i(5, "n"), i(0) },
			{ delimiters = "{}" }
		)
	),

	s(
		{ trig = "seq", desc = "sequência" },
		fmt(
			[[
{} := [seq({}, {}={}..{})];
{}
]],
			{ i(1, "L"), i(2, "expr(k)"), i(3, "k"), i(4, "1"), i(5, "n"), i(0) },
			{ delimiters = "{}" }
		)
	),

	-- solve / fsolve
	s(
		{ trig = "solve", desc = "solve simbólico" },
		fmt(
			[[
{} := solve({}, {});
{}
]],
			{ i(1, "sol"), i(2, "eq"), i(3, "x"), i(0) },
			{ delimiters = "{}" }
		)
	),

	s(
		{ trig = "fsolve", desc = "solve numérico" },
		fmt(
			[[
{} := fsolve({}, {});
{}
]],
			{ i(1, "x0"), i(2, "eq"), i(3, "x"), i(0) },
			{ delimiters = "{}" }
		)
	),
	-- LinearAlgebra extra
	s(
		{ trig = "trans", desc = "Transpose" },
		fmt(
			[[
{} := Transpose({});
{}
]],
			{ i(1, "T"), i(2, "A"), i(0) },
			{ delimiters = "{}" }
		)
	), -- Eigenvalues / Eigenvectors
	s(
		{ trig = "eigs", desc = "Eigenvalues/Eigenvectors" },
		fmt(
			[[
with(LinearAlgebra):
{} := Eigenvalues({});
{} := Eigenvectors({});
{}
]],
			{
				i(1, "vals"), -- nome da variável para os autovalores
				i(2, "A"), -- nome da matriz
				i(3, "vecs"), -- nome da variável para autovetores
				same(2), -- garante que Eigenvectors use a MESMA matriz
				i(0),
			},
			{ delimiters = "{}" }
		)
	),
	s(
		{ trig = "reta2d", desc = "equação da reta 2D" },
		fmt(
			[[
#
#               .X     AB = B - A = u
#              /       BX = X - B = v
#   A         /        (uxv) = 0           % u rotacional v
#   .--------. B
#
#

A := [{}, {}]:
B := [{}, {}]:
X := [x, y]:

AB := B - A;
BX := X - B;

u := [op(AB), 1];
v := [op(BX), 1];

with(LinearAlgebra):
s := CrossProduct(u, v);
isolate(s[3] = 0, y);
{}
]],
			{
				i(1, "0"), -- Ax
				i(2, "36"), -- Ay
				i(3, "5"), -- Bx
				i(4, "-4"), -- By
				i(0),
			},
			{ delimiters = "{}" }
		)
	),
	s(
		{ trig = "reta3d", desc = "equação da reta 3D" },
		fmt(
			[[
#
#               .X    AB = B - A = u
#              /      BX = X - B = v
#   A         /       (uxv) = 0           % u rotacional v
#   .--------. B
#
#

A := [{}, {}, {}]:
B := [{}, {}, {}]:
X := [x, y]:

AB := B - A;
BX := X - B;

u := AB;
v := BX;

with(LinearAlgebra):
s := CrossProduct(u, v);
isolate(s[3] = 0, y);
{}
]],
			{
				i(1, "0"), -- Ax
				i(2, "36"), -- Ay
				i(3, "3"), -- Az
				i(4, "5"), -- Bx
				i(5, "-4"), -- By
				i(6, "5"), -- Bz
				i(0),
			},
			{ delimiters = "{}" }
		)
	),
})
