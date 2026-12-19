local utils = require("mp.utils")
local msg = require("mp.msg")

local statedir = mp.command_native({"expand-path", "~~state/"})

if statedir == "" then
    msg.warn("--no-config is passed, filters will not be applied")
    return
end
local conf_path = utils.join_path(statedir, "iptv_delogo.json")

local function apply_filters()
    local path = mp.get_property("path")
    if not path then
        msg.error("Failed to get the path of the currently playing file")
        return
    end

    local f, err = io.open(conf_path, "r")
    if not f then
        msg.error("Failed to open for reading: " .. tostring(err))
        return
    end
    local delogo_by_path, err = utils.parse_json(f:read("*a"))
    f:close()
    if not delogo_by_path then
        msg.error("Failed to parse the config: " .. tostring(err))
        return
    end

    local filters = delogo_by_path[path]
    if not filters then
        msg.info("Delogo filters are not found for the file: " .. path)
        return
    end

    local vf_table = mp.get_property_native("vf")
    for _, v in ipairs(filters) do
        table.insert(vf_table, v)
        msg.info("Applying the following filter: " .. utils.format_json(v))
    end
    mp.set_property_native("file-local-options/vf", vf_table)
end
mp.add_hook("on_load", 50, apply_filters)
