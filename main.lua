local Config = require(script.Parent.Config)
local Logger = require(script.Parent.Utilities.Logger)
local Settings = require(script.Parent.Utilities.Settings)
local Gui = require(script.Parent.Gui)
local Autoplay = require(script.Parent.Modules.Autoplay)
local ChessEngine = require(script.Parent.Modules.ChessEngine)
local BoardDetection = require(script.Parent.Modules.BoardDetection)
local AutoFarm = require(script.Parent.Modules.AutoFarm)
local AutoRoll = require(script.Parent.Modules.AutoRoll)
local Mobile = require(script.Parent.Optimization.Mobile)
local Performance = require(script.Parent.Optimization.Performance)

-- Initialize settings
local config = Settings.load()

-- Build GUI
Gui.build()

-- Optional: apply mobile scaling
Mobile.optimizeScaling(config.mobile.scale)

-- Optional: apply performance optimizations
Performance.optimizeRender()

Logger.log("Phonk Chess Hub initialized.")