grid = File.readlines('input.txt', chomp: true).map(&:chars)
max_y = grid.length - 1
max_x = grid.first.length - 1
count = 0

grid.each_with_index do |row, y|
  row.each_with_index do |char, x|
    next unless char == '#'

    ((x + 1)..max_x).each do |x2|
      next unless grid[y][x2] == '#'

      ((y + 1)..max_y).each do |y2|
        next unless grid[y2][x] == '#'

        if grid[y2][x2] == '#'
          if (x2 - x) == (y2 - y)
            count += 1
          end
        end
      end
    end
  end
end

p count
