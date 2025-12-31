local UEObjects = require("media.lua.server.UEObjectRegistry")

local UEObject = {}
UEObject.__index = UEObject

local UEObjectType = {
    Computer = 0,
    Siren    = 1,
}

function UEObject:init(_UEObjectType)
    local handlers = {
        [UEObjectType.Computer] = function(self)
            return UEObjects.Computer.new()
        end,
        [UEObjectType.Siren] = function(self)
            return UEObjects.Siren.new()
        end,
        [nil] = function()
            print("ERROR: Unknown UE object type")
        end
    }
    self.ObjectWrapper = handlers[_UEObjectType]
end

function UEObject.new(_UEObjectType)
    local self = setmetatable({}, UEObject)
    self:init(_UEObjectType)
    return self
end
