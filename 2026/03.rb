input = STDIN.readlines.map(&:strip).map(&:chars)

w = input.first.length
h = input.length

def tree?(input, x, y)
  return false if x < 0 || y < 0
  return false if x >= input.first.length
  return false if y >= input.length

  input[y][x] == '#'
end

def square?(input, corner, edge)
  corner => [cx, cy]
  edge => [ex, ey]

  tree?(input, cx, cy) &&
    tree?(input, cx + ex, cy + ey) &&
    tree?(input, cx + ex - ey, cy + ey + ex) &&
    tree?(input, cx - ey, cy + ex)
end

squares = 0

for x in 0...(w - 1)
  for y in 0...(h - 1)
    for edge in (1...[w - x, w - y].min)
      squares += 1 if square?(input, [x, y], [edge, 0])
    end
  end
end

puts "Part 1: #{squares}"

squares = 0

for x in 0...(w - 1)
  for y in 0...(h - 1)
    for ex in 1...(w - x)
      for ey in 0...(h - y)
        squares += 1 if square?(input, [x, y], [ex, ey])
      end
    end
  end
end

puts "Part 2: #{squares}"
