local function merge_tables(...)
    local result = {}

    for _, tbl in ipairs({ ... }) do
        for key, value in pairs(tbl) do
            result[key] = value
        end
    end

    return result
end

return merge_tables(
    require("config.yabs.tasks.autogen"),
    require("config.yabs.tasks.make"),
    require("config.yabs.tasks.gradle"),
    require("config.yabs.tasks.maven"),
    require("config.yabs.tasks.android"),
    require("config.yabs.tasks.dotenv")
)

