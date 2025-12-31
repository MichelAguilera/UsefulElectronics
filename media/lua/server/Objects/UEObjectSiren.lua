local pz          = require("ProjectZomboid") -- whatever the module is named

local Siren       = {}
Siren.__index     = Siren

Siren.states      = {
    Off = 0,
    On = 1,
}

Siren.PULSE_TICKS = 120 -- ~2s
Siren.RADIUS      = 80
Siren.VOLUME      = 100

function Siren:init(isoObject)
    self.isoObject = isoObject
    self.queuedState = nil
    self.currentState = Siren.states.Off

    self._pulse = 0
end

function Siren.new()
    local self = setmetatable({}, Siren)
    self:init()
    return self
end

function Siren:process()
    local processState = {
        [Siren.states.On] = function()
            self._pulse = self._pulse + 1
            if self._pulse >= Siren.PULSE_TICKS then
                self._pulse = 0
                local sq = self.isoObject:getSquare()
                pz.getWorldSoundManager():addSound(
                    nil,
                    sq:getX(), sq:getY(), sq:getZ(),
                    Siren.RADIUS,
                    Siren.VOLUME
                )
            end
        end,
        [Siren.states.Off] = function()
            self._pulse = 0
        end,
    }

    if self.queuedState ~= self.currentState and self.queuedState ~= nil then
        if self:canTransferInto(self.queuedState) then
            self.currentState = self.queuedState
            self.queuedState = nil

            processState[self.currentState]()
        end
    end
end

function Siren:tryOn()
    self.queuedState = Siren.states.On
end

function Siren:tryOff()
    self.queuedState = Siren.states.Off
end

function Siren:forceOn()
    self.currentState = Siren.states.On
    self.queuedState = nil
end

function Siren:forceOff()
    self.currentState = Siren.states.Off
    self.queuedState = nil
end
