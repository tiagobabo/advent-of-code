points = []

File.readlines('input.txt', chomp: true).each_with_index do |row, y|
  row.each_char.with_index { |char, x| points << [x.to_f, y.to_f ] if char == '#' }
end

points_set = points.to_set
squares = Set.new

points.combination(2) do |(x1, y1), (x2, y2)|
  mx = (x1 + x2) / 2.0
  my = (y1 + y2) / 2.0
  dx = (x1 - x2) / 2.0
  dy = (y1 - y2) / 2.0

  p3 = [mx - dy, my + dx]
  p4 = [mx + dy, my - dx]

  next unless points_set.include?(p3) && points_set.include?(p4)

  squares << [[x1, y1], [x2, y2], p3, p4].sort
end

p squares.size
