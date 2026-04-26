local set = vim.opt_local
set.commentstring = "// %s"
set.tabstop = 4
set.softtabstop = 4
set.shiftwidth = 4
set.textwidth = 78

set.expandtab = true
set.wrap = false
set.smartcase = true
set.infercase = true

-- vim.opt_local.equalprg="astyle --pad-first-paren-out --style=linux -A1 --indent=spaces=4 --convert-tabs"
-- vim.opt_local.path={".", "/usr/include/", "/usr/local/bin/"}

-- vim.b['surround_'..vim.fn.char2nr('1')]='<CMD>\r<CR>'
-- vim.b['surround_'..vim.fn.char2nr('2')]='<CMD>lua \r<CR>'
-- vim.b['surround_'..vim.fn.char2nr('3')]='print(vim.inspect(\r))'
-- vim.b['surround_'..vim.fn.char2nr('q')]='"\r"'
-- vim.b['surround_'..vim.fn.char2nr('d')]='printf("DEBUG: %s = %\1formatação:\1","\r",kkk);'
-- vim.b["surround_" .. vim.fn.char2nr("c")] = "\\\1command: \1{\r}"
-- vim.b["surround_" .. vim.fn.char2nr("e")] =
--   "\\begin{\1environment: \1}\n\t\r\n\\end{\1\1}"

vim.b["surround_" .. vim.fn.char2nr("p")] = 'println ("\r")'

vim.g.projectionist_heuristics = {
  ["*.kt"] = {
    ["*.kt"] = {
      -- task: start/make/run/clean    local ...
      ["start"] = "kotlinc-jvm",
      ["make"] = "kotlinc {file} -include-runtime -d {}.jar",
      ["run"] = "lua require('config.neovim_dev').app('java',{'-jar','{}.jar'})",
      ["clean"] = "!rm {project}/{}.jar",

      -- valores usados no script yabs
      ["kotlinc"] = "kotlinc {}.kt -include-runtime -d {}.jar",
      ["java"] = "java -jar {}.jar",
      ["yabs_build"] = "build",

      --[[ _________________________________________________________ code:548
      -- para que funcione, tenho que descomentar o código
      -- code:548  que se encontra em yabs.lua
      ["gradlew_run"] = "./gradlew run",
      ["gradlew_jar"] = "./gradlew jar",
      ["gradlew_clean"] = "./gradlew clean",
      ["gradlew_build"] = "./gradlew build",
      ]]

      -- task: make                    exite Makefile
      ["yabs_make_run"] = "make_run",
      ["yabs_make"] = "make",
      ["yabs_clean"] = "clean",
      ["yabs_install"] = "install",
      ["yabs_uninstall"] = "uninstall",

      ["yabs_gradlew_run"] = "gradlew_run",
      ["yabs_gradlew_jar"] = "gradlew_jar",
      ["yabs_gradlew_clean"] = "gradlew_clean",
      ["yabs_gradlew_build"] = "gradlew_build",
      ["yabs_java"] = "java",

      -- maven
      ["yabs_mvn_compile"] = "mvn_compile",
      ["yabs_mvn_run"] = "mvn_run",
      ["yabs_mvn_clean"] = "mvn_clean",
      ["yabs_mvn_jar"] = "mvn_jar",

      ["type"] = "kotlin",
    },
  },
}

local nmap = require("config.dispatch").nmap

-- jshell         s ENTER
-- execute        r ENTER
-- make           m ENTER  *****
-- build          SPACE SPACE  b
-- clean          CTRL l
--
nmap({ "s<CR>", "start", "kotlinc-jvm" })
nmap({ "r<CR>", "run", "Run" })
nmap({ "<space><space>b", "yabs_build", "build", "javac/java" })
nmap({ "<c-l>", "clean", "Remove" })

-- make ->   make       SPACE SPACE m
--           clean      SPACE SPACE c
--           install    SPACE SPACE i
--           uninstall  SPACE SPACE u
--           uninstall  SPACE SPACE r
--
nmap({ "<space><space>m", "yabs_make", "make", "make" })
nmap({ "<space><space>c", "yabs_clean", "clean", "clean" })
nmap({ "<space><space>i", "yabs_install", "install", "install" })
nmap({ "<space><space>u", "yabs_uninstall", "uninstall", "uninstall" })
nmap({ "<space><space>r", "yabs_make_run", "make_run", "make run" })

-- gradle -> mvn_run        SPACE SPACE g r
--           mvn_jar        SPACE SPACE g j
--           mvn_clean      SPACE SPACE g C
--           java           SPACE SPACE g J
--
nmap({
  "<space><space>gr",
  "yabs_gradlew_run",
  "run",
  "./gradlew run",
})
nmap({
  "<space><space>gj",
  "yabs_gradlew_jar",
  "jar",
  "./gradlew jar",
})
nmap({
  "<space><space>gC",
  "yabs_gradlew_clean",
  "clean",
  "./gradlew clean",
})
nmap({
  "<space><space>gb",
  "yabs_gradlew_build",
  "build",
  "./gradlew build",
})
nmap({
  "<space><space>gJ",
  "yabs_java",
  "java",
  "java",
})

vim.cmd([[
nmenu Debuger.HelpDispatch  :exe " normal m?"
nmenu Debuger.Start  :Start
nmenu Debuger.Start!  :Start!
nmenu Debuger.Dispatch  :Dispatch
nmenu Debuger.Dispatch!  :Dispatch!
nmenu Debuger.Spawn  :Spawn
nmenu Debuger.FocusDispatch :FocusDispatch
nmenu Debuger.clean   :exe " !rm ".projectionist#query('bin')[0][1]
]])

vim.api.nvim_set_keymap("n", "<F12>", "<Cmd>call Menu2Quick('Debuger', 'n')<CR>", { noremap = true, silent = true })

vim.g.easy_align_delimiters = {
  -- aperto f
  ["f"] = {
    ["pattern"] = " \\ze\\S\\+\\s*[;=]",
    ["left_margin"] = 0,
    ["right_margin"] = 0,
  },

  -- aperto ]
  ["]"] = {
    ["pattern"] = "]",
    ["left_margin"] = 0,
    ["right_margin"] = 0,
    ["stick_to_left"] = 0,
  },

  -- aperto )
  [")"] = {
    ["pattern"] = ")",
    ["left_margin"] = 0,
    ["right_margin"] = 0,
    ["stick_to_left"] = 0,
  },

  -- aperto (
  ["("] = {
    ["pattern"] = "(",
    ["left_margin"] = 0,
    ["right_margin"] = 0,
    ["stick_to_left"] = 0,
  },

  -- aperto w
  ["w"] = {
    ["pattern"] = "\\w",
    ["left_margin"] = 0,
    ["right_margin"] = 0,
    ["stick_to_left"] = 0,
  },

  -- aperto ,
  [","] = {
    ["pattern"] = "\\w\\+,",
    ["delimiter_align"] = "l",
    ["left_margin"] = 0,
    ["right_margin"] = 0,
    ["stick_to_left"] = 0,
  },

  -- aperto ;
  [";"] = {
    ["pattern"] = "\\w\\+;",
    ["delimiter_align"] = "l",
    ["left_margin"] = 1,
    ["right_margin"] = 0,
    ["stick_to_left"] = 0,
  },
}

local null_ls = require("null-ls")

null_ls.setup({
  sources = {
    null_ls.builtins.formatting.ktlint,
  },
})

-- vim.fn["edit_alternate#rule#add"]("kotlin", function(filename)
--   if filename:find ".kt" then
-- 	return (filename:gsub("%.kt", "quico_%.kt"))
--   else
-- 	return (filename:gsub("quico_%.kt", ".kt"))
--   end
-- end)
-- print("This is getting sourced automatically")
