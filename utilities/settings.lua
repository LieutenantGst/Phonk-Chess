local Logger = require(script.Parent.Logger)

local Settings = {}

-- Load configuration from module
function Settings.load()
    Settings.Config = require(script.Parent.Config)
    Logger.log("Configuration loaded.")
    return Settings.Config
end

-- Save configuration (placeholder, can be extended)
function Settings.save()
    Logger.log("Configuration saved.")
end

return Settings