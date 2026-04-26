local M   = {}

local ffi = require("ffi")
local lib = nil

ffi.cdef [[
  const char* nvim_screenshot(const char* window_title);
]]

---@param cfg ScreenshotConfig
function M.load(cfg)
    if lib then return lib end

    local candidates = {
        cfg.lib_path, -- usuário definiu explicitamente
        vim.fn.expand("~/.local/lib/nvim_screenshot.so"),
        "/usr/local/lib/nvim_screenshot.so",
    }

    for _, path in ipairs(candidates) do
        if path and vim.fn.filereadable(path) == 1 then
            local ok, result = pcall(ffi.load, path)
            if ok then
                lib = result
                return lib
            end
        end
    end

    error(
        "nvim-screenshot: biblioteca não encontrada.\n" ..
        "Execute :ScreenshotBuild ou rode 'make' dentro do diretório do plugin."
    )
end

return M
