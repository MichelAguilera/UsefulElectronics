local Computer = {}
Computer.__index = Computer

function Computer:init()
    self.istream = {}
    self.ostream = {}

    self.ioInterfaces = {}
end

function Computer.new()
    local self = setmetatable({}, Computer)
    self:init()
    return self
end

function Computer:process()
    for i, line in self.istream do
        -- TODO
    end
end
