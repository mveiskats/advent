input = STDIN.readlines.map(&:strip).map(&:chars)

total = 0
for barcode in input
  for cost in 1..barcode.length
    padding = (barcode.length % cost) > 0 ? cost - (barcode.length % cost) : 0
    padded = barcode + (['?'] * padding)

    target_sets = padded.each_slice(cost).to_a.transpose.map { |slice| slice.uniq - ['?'] }
    if target_sets.all? { |set| set.length <= 1 }
      total += cost
      break
    end
  end
end

puts "Part 1: #{total}"

barcode = input.flatten

for cost in 1..barcode.length
  padding = (barcode.length % cost) > 0 ? cost - (barcode.length % cost) : 0
  padded = barcode + (['?'] * padding)

  target_sets = padded.each_slice(cost).to_a.transpose.map { |slice| slice.uniq - ['?'] }
  if target_sets.all? { |set| set.length <= 1 }
    puts "Part 2: #{cost}"
    break
  end
end
