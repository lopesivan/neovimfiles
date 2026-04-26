local lua_path_str =
"/home/ivan/.luarock/share/lua/5.4/?.lua;/home/linuxbrew/.linuxbrew/share/lua/5.4/?.lua;/home/linuxbrew/.linuxbrew/share/lua/5.4/?/init.lua;/home/linuxbrew/.linuxbrew/lib/lua/5.4/?.lua;/home/linuxbrew/.linuxbrew/lib/lua/5.4/?/init.lua;./?.lua;./?/init.lua;/home/ivan/.luarocks/share/lua/5.4/?.lua;/home/ivan/.luarocks/share/lua/5.4/?/init.lua;/home/ivan/.luarock/share/lua/5.4/?/init.lua"
local lua_cpath_str =
"/home/linuxbrew/.linuxbrew/lib/lua/5.4/?.so;/home/linuxbrew/.linuxbrew/lib/lua/5.4/loadall.so;./?.so;/home/ivan/.luarocks/lib/lua/5.4/?.so;/home/ivan/.luarock/lib/lua/5.4/?.so"

local function merge_paths(paths)
    local result = {}
    for path in paths:gmatch("[^;]+") do
        table.insert(result, path)
    end
    return result
end

local function append_paths(neovim_paths, luarocks_paths)
    for _, path in ipairs(luarocks_paths) do
        table.insert(neovim_paths, path)
    end
end

local lua_path = merge_paths(package.path)
local lua_cpath = merge_paths(package.cpath)

append_paths(lua_path, merge_paths(lua_path_str))
append_paths(lua_cpath, merge_paths(lua_cpath_str))

package.path = table.concat(lua_path, ";")
package.cpath = table.concat(lua_cpath, ";")
