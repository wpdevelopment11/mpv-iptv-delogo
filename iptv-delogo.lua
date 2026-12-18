local utils = require("mp.utils")
local msg = require("mp.msg")

local confdir = mp.command_native({"expand-path", "~~state/"})

if confdir == "" then
    msg.warn("--no-config is passed, filters will not be applied")
    return
end
local conf_path = utils.join_path(confdir, "iptv_delogo.json")
local f, err = io.open(conf_path, "r")
if not f then
    msg.error("Failed to open for reading: " .. tostring(err))
    return
end
local config, err = utils.parse_json(f:read("*a"))
f:close()
if not config then
    msg.error("Failed to parse the config: " .. tostring(err))
    return
end

local function apply_filters()
    local path = mp.get_property("path")
    if not path then
        msg.error("Failed to get the path of the currently playing file")
        return
    end

    local filters = config[path]
    if not filters then
        msg.info("Filters are not found for the file: " .. path)
    else
        msg.info("Applying the following filters: " .. utils.format_json(filters))
        mp.set_property_native("file-local-options/vf", filters)
    end
end
mp.add_hook("on_load", 50, apply_filters)
