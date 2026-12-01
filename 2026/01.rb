lines = STDIN.readlines.tally.to_a.sort_by { |k, v| v }

part1 = lines.last(3).map { |k, v| k.to_i }.reduce(:*)
puts "Part 1: #{part1}"

part2 = lines.first(3).map { |k, v| k.to_i }.reduce(:*)
puts "Part 2: #{part2}"
