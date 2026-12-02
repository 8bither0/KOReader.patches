
local logger = require("logger")
local Device = require("device")

if not (Device:isKindle() and Device.model == "KindleVoyage") then
    return
end

local ok, lipc = pcall(require, "liblipclua")
if not ok or not lipc then return end

local handle = lipc.init("com.github.koreader.voyagepagekeys")
if not handle then return end

handle:set_int_property("com.lab126.deviced", "fsrkeypadEnable", 1)
handle:set_int_property("com.lab126.deviced", "fsrkeypadPrevEnable", 1)
handle:set_int_property("com.lab126.deviced", "fsrkeypadNextEnable", 1)

logger.info("voyage-pagekeys: re-enabled FSR keypad", Device.model)