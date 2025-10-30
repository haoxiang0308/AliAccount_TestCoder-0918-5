-- Lua table with methods and metatable
local myTable = {}
myTable.data = {}

-- Define methods for the table
function myTable:new(value)
    local obj = {}
    setmetatable(obj, self)
    self.__index = self
    obj.data = value or {}
    return obj
end

function myTable:add(value)
    table.insert(self.data, value)
end

function myTable:remove(index)
    table.remove(self.data, index)
end

function myTable:get(index)
    return self.data[index]
end

function myTable:size()
    return #self.data
end

function myTable:print()
    for i, v in ipairs(self.data) do
        print(i, v)
    end
end

-- Define metamethods
function myTable.__tostring(self)
    local str = "{ "
    for i, v in ipairs(self.data) do
        str = str .. tostring(v)
        if i < #self.data then
            str = str .. ", "
        end
    end
    str = str .. " }"
    return str
end

function myTable.__add(self, other)
    local result = myTable:new()
    for _, v in ipairs(self.data) do
        table.insert(result.data, v)
    end
    for _, v in ipairs(other.data) do
        table.insert(result.data, v)
    end
    return result
end

function myTable.__len(self)
    return self:size()
end

-- Create an instance
local instance1 = myTable:new({1, 2, 3})
local instance2 = myTable:new({4, 5, 6})

-- Test the methods
instance1:add(10)
print("Instance1: " .. tostring(instance1))
print("Size of instance1: " .. instance1:size())

instance2:remove(1)
print("Instance2 after removing first element: " .. tostring(instance2))

local combined = instance1 + instance2
print("Combined instance: " .. tostring(combined))
print("Length of combined: " .. #combined)

return myTable