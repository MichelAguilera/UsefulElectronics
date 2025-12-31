local persistance = require("PersistanceUtils")

local UEElectronicsHandler = {}
UEElectronicsHandler.__index = UEElectronicsHandler

function UEElectronicsHandler:init()
    self.objectPool = persistance.loadObjectsFromSave() -- Loads objects, or creates empty if new
end

function UEElectronicsHandler.new()
    local self = setmetatable({}, UEElectronicsHandler)
    self:init()
    return self
end

function UEElectronicsHandler:process()
    for _, obj in self.objectPool do
        obj:process()
    end
end
