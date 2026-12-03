input = STDIN.read.strip.chars

WAYPOINTS = "roygbv".chars.each_with_index.to_h

pos = dist = 0

def step_len(ch, pos)
  result = WAYPOINTS[ch] - pos
  result += WAYPOINTS.length if result <= 0
  result
end

input.each do |ch|
  step = step_len(ch, pos)

  dist += step
  pos = (pos + step) % WAYPOINTS.length
end

puts "Part 1: #{dist}"

input = input.tally

pos = dist = 0

while (input.values.any? { |i| i > 0 })
  steps = input.filter_map do |ch, count|
    next unless count > 0
    [ch, step_len(ch, pos)]
  end

  steps = steps.sort_by { |ch, len| len }
  ch, step = steps.last

  dist += step
  pos = (pos + step) % WAYPOINTS.length

  input[ch] -= 1
end

puts "Part 2: #{dist}"
