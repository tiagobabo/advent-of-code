barcode = File.readlines('input.txt', chomp: true).join
queue = [[barcode[0], 0, barcode[1..], true]]
results = []

while queue.any?
  pattern, current_index, remaining_barcode, expanding = queue.shift

  if remaining_barcode.empty?
    results << pattern.size
    next
  end

  char = remaining_barcode[0]

  queue << [pattern + char, 0, remaining_barcode[1..], true] if expanding

  expected = pattern[current_index]

  if expected == char || expected == '?' || char == '?'
    new_pattern = pattern
    new_pattern[current_index] = char if expected == '?'
    queue << [new_pattern, (current_index + 1) % pattern.size, remaining_barcode[1..], false]
  end
end

p results.min
