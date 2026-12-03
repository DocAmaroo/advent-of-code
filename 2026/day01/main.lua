local counts, sorted = {}, {}

for line in io.lines("input") do
  local n = tonumber(line)
  counts[n] = (counts[n] or 0) + 1
end

for n, count in pairs(counts) do
  sorted[#sorted + 1] = { n, count }
end

table.sort(sorted, function(a, b)
  return a[2] > b[2]
end)

local most, least = 1, 1

for i = 1, 3 do
  most = most * sorted[i][1]
  least = least * sorted[#sorted - i + 1][1]
end

print("part1: ", most)
print("part2: ", least)
