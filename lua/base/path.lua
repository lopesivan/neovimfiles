-- lua/base/path.lua
return {
    "pysan3/pathlib.nvim",
    dependencies = {
        { "nvim-neotest/nvim-nio" },
    },
}


--[[ BEGIN: Intuitive and Useful Methods

```lua
local Path = require("pathlib")
local dir = Path("~/Documents") -- Same as `Path.home() / "Documents"`
local foo = dir / "foo.txt"

print(foo:basename(), foo:stem(), foo:suffix()) -- foo.txt, foo, .txt
print(foo:parent()) -- "/home/user/Documents"
```

END: Intuitive and Useful Methods
]]


--[[ BEGIN: Git Integration

```lua
local git_root = Path("/path/to/git/workdir")
assert(git_root:child(".git"):exists(), string.format("%s is not a git repo.", git_root))

require("pathlib.git").fill_git_state({ file_a, file_b, ... })

file_a.git_state.ignored  -- is git ignored
file_a.git_state.status   -- git status (modified, added, staged, ...)
file_a.git_state.git_root -- root directory of the repo
```

END: Git Integration
]]

--[[ BEGIN: Sync / Async Operations

```lua
local foo = Path("~/Documents/foo.txt")
local content = "File Content\n"

-- # sync
local sync_bytes = foo:fs_write(content)
assert(sync_bytes == content:len(), foo.error_msg)

-- # async
require("nio").run(function()
  local async_bytes = foo:fs_write(content)
  assert(async_bytes == content:len(), foo.error_msg)
end)
```

END: Sync / Async Operations
]]

---

-- BEGIN: Create Path Object

-- ```lua
-- local Path = require("pathlib")
-- local cwd     = Path.cwd()
-- vim.print(string.format([[cwd: %s]], cwd))

-- Use __div to chain file tree!
-- local folder  = Path(".") / "folder"
-- local foo     =              folder / "foo.txt"
-- assert(tostring(foo)          == "folder/foo.txt") -- $PWD/folder/foo.txt
-- assert(tostring(foo:parent()) == "folder")

-- Path object is comparable
-- assert(foo                    == Path("./folder/foo.txt")) -- Path object can be created with arguments
-- assert(foo                    == Path(folder, "foo.txt"))  -- Unpack any of them if you want!

-- Calculate relativily
-- assert(foo:is_relative_to(Path("folder")))
-- assert(not foo:is_relative_to(Path("./different folder")))
-- assert(foo:relative_to(folder) == Path("foo.txt"))
-- ```

-- END: Create Path Object


---

--[[ BEGIN: Vim Functions Integration

```lua
path:modify(":p:t:r")                -- vim.fn.fnamemodify

-- Define child directory of stdpaths
Path.stdpath("data", "mason", "bin") -- vim.fn.stdpath("data") .. "/mason/bin"
```

END: Vim Functions Integration
]]


--[[ BEGIN: File and Directory Manipulation

```lua
local luv = vim.loop
local Path = require("pathlib")

-- Create new folder
local new_file = Path.new("./new/folder/foo.txt")
new_file:parent_assert():mkdir(Path.permission("rwxr-xr-x"), true) -- (permission, recursive)

-- Create new file and write to it
local fd = new_file:fs_open("w", Path.permission("rw-r--r--"), true)
assert(fd ~= nil, "File creation failed. " .. new_file.error_msg)
luv.fs_write(fd, "File Content\n")
luv.fs_close(fd)
-- HINT: new_file:fs_write(...) does this all at once.

-- SHORTHAND: read file content with `io.read`
local content = new_file:io_read()
assert(content == "File Content\n")

-- SHORTHAND: write to file
new_file:io_write("File Content\n")

new_file:copy(new_file:with_basename("bar.txt")) -- copy `foo.txt` to `bar.txt`
new_file:symlink_to(new_file:with_basename("baz.txt")) -- create symlink of `foo.txt` named `baz.txt`
```

END: File and Directory Manipulation
]]

---

--[[ BEGIN: Directory Scanning

```lua
-- Continue from above
for path in new_file:parent_assert():fs_iterdir() do
  -- loop: [Path("./new/folder/foo.txt"), Path("./new/folder/bar.txt"), Path("./new/folder/baz.txt")]
end
```

END: Directory Scanning
]]

---

--[[ BEGIN: Async Execution

```lua
local nio = require("nio")
local path = Path("foo.txt")
nio.run(function() -- async run (does not block the main thread)
  vim.print(path:fs_stat())       -- coroutine (async)
  path:fs_write("File Content\n") -- coroutine (async)
  vim.print(path:fs_read())       -- coroutine (async)
  vim.print("async done")         -- prints last
end)

vim.print("sync here") -- prints first (maybe not if above functions end very fast)
```

END: Async Execution
]]

--[[ BEGIN: Async Error Handling

```lua
nio.run(function ()
  local path = Path("./does/not/exist.txt")
  local fd = path:fs_open("r")
  assert(fd, "ERROR: " .. path.error_msg)
  -- fd will be nil when `:fs_open` fails. Check `self.error_msg` for the error message.
end)
```

END: Async Error Handling
]]
