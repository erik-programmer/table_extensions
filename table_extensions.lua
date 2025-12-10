function table.max(list)
    local max = nil
    for index, number in ipairs(list) do
        if max == nil or max < number then
            max = number
        end
    end
    return max
end

function table.min(list)
    local min = nil
    for index, number in ipairs(list) do
        if min == nil or min > number then
            min = number
        end
    end
    return min
end

function table.sum(list)
    local sum = 0
    for index, number in ipairs(list) do
        sum = sum + number
    end
    return sum
end

function table.filter(list, fn)
    local r = {}
    for index, el in ipairs(list) do
        if fn(el) then
            table.insert(r, el)
        end
    end
    return r
end

function table.change(list, fn)
    local r = {}
    for index, el in ipairs(list) do
        table.insert(r, fn(el))
    end
    return r
end
