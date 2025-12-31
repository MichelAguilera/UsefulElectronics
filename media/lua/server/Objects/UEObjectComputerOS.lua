local Os = {}
Os.__index = Os

function Os:init()
    self.istream = {}
    self.ostream = {}
end

function Os.new()
    local self = setmetatable({}, Os)
    self:init()
    return self
end

function Os:process()
    for i, line in self.istream do
        self.runCommand(line)
    end
end

function Os:runCommand(istreamString)
    -- do the command routing here
end

return Os
