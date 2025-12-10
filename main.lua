require("table_extensions")
print(table.max({ 1, 3, 2 }))
print(table.max({}))
print(table.max({ -1, -3, -2 }))

print(table.min({ 1, 3, 2 }))
print(table.min({}))
print(table.min({ -1, -3, -2 }))

print(table.sum({ 1, 3, 2 }))
print(table.sum({}))
print(table.sum({ -1, -3, -2 }))

for i, v in ipairs(table.filter({ 1, 5, 6, 2 }, function(e)
    return e > 5
end)) do
    print(v) -- 6
end


for i, v in ipairs(table.change({
    { name = "Erik", age = 9 },
    { name = "Mark", age = 9 },
    { name = "Papa", age = 42 },
    { name = "Mama", age = 40 } }, function(e)
    return e.age
end)) do
    print(v) -- 9,9,42,40
end
