grid = {}

File.readlines('input.txt', chomp: true).each_with_index do |line, y|
  grid[y] = {}

  line.split('').each_with_index do |n, x|
    grid[y][x] = n
  end
end

TOTAL_TRACES = grid.map { |_, row| row.count { |_, l| l != '#' } }.sum

def count_damaged_traces(grid)
  grid.map { |_, row| row.count { |_, l| l == '.' } }.sum
end

def find_l(grid, y, x)
  (grid[y] && grid[y][x]) || '#'
end

def options(grid, y, x)
  top, right, bottom, left = find_l(grid, y - 1, x), find_l(grid, y, x + 1), find_l(grid, y + 1, x), find_l(grid, y, x - 1)
  blocked_top = ['#', 'L', 'J', '-'].include?(top)
  blocked_right = ['#', 'F', 'L', '|'].include?(right)
  blocked_bottom = ['#', 'F', '7', '-'].include?(bottom)
  blocked_left = ['#', '7', 'J', '|'].include?(left)
  options = 4
  options -= 1 if blocked_top
  options -= 1 if blocked_right
  options -= 1 if blocked_bottom
  options -= 1 if blocked_left

  options
end

previous = count_damaged_traces(grid)

while true
  grid.each do |y, row|
    row.each do |x, l|
      next unless l == '.'

      top, right, bottom, left = find_l(grid, y - 1, x), find_l(grid, y, x + 1), find_l(grid, y + 1, x), find_l(grid, y, x - 1)
      options = options(grid, y, x)

      top_forced = ['F', '7', '|'].include?(top)
      right_forced = ['J', '7', '-'].include?(right)
      bottom_forced = ['J', 'L', '|'].include?(bottom)
      left_forced = ['L', 'F', '-'].include?(left)

      top_open = top_forced || top == '.'
      right_open = right_forced || right == '.'
      bottom_open = bottom_forced || bottom == '.'
      left_open = left_forced || left == '.'

      if options == 2
        if right_open && bottom_open
          grid[y][x] = 'F'
        elsif right_open && top_open
          grid[y][x] = 'L'
        elsif left_open && bottom_open
          grid[y][x] = '7'
        elsif left_open && top_open
          grid[y][x] = 'J'
        elsif top_open && bottom_open
          grid[y][x] = '|'
        elsif right_open && left_open
          grid[y][x] = '-'
        end
      end

      if left_forced && right_forced
        grid[y][x] = '-'
      elsif top_forced && bottom_forced
        grid[y][x] = '|'
      elsif left_forced && bottom_forced
        grid[y][x] = '7'
      elsif right_forced && bottom_forced
        grid[y][x] = 'F'
      elsif left_forced && top_forced
        grid[y][x] = 'J'
      elsif right_forced && top_forced
        grid[y][x] = 'L'
      end
    end
  end

  break if previous == count_damaged_traces(grid)

  previous = count_damaged_traces(grid)
end

NEXT = {
  ['|', :top] => :bottom, ['|', :bottom] => :top,
  ['-', :left] => :right, ['-', :right] => :left,
  ['F', :right] => :bottom, ['F', :bottom] => :right,
  ['7', :left] => :bottom, ['7', :bottom] => :left,
  ['L', :top] => :right, ['L', :right] => :top,
  ['J', :top] => :left, ['J', :left] => :top
}
STEP = { top: [-1, 0, :bottom], right: [0, 1, :left], bottom: [1, 0, :top], left: [0, -1, :right] }

def small_loop?(grid, y, x)
  start_y, start_x = y, x
  came_from = NEXT.keys.find { |shape, _| shape == grid[y][x] }.last
  length = 0

  while true
    going = NEXT[[grid[y][x], came_from]]

    return false unless going

    dy, dx, came_from = STEP[going]
    y += dy
    x += dx
    length += 1

    return length < TOTAL_TRACES if y == start_y && x == start_x
  end
end

def possible_shapes(grid, y, x)
  top, right, bottom, left = find_l(grid, y - 1, x), find_l(grid, y, x + 1), find_l(grid, y + 1, x), find_l(grid, y, x - 1)

  top_forced = ['F', '7', '|'].include?(top)
  right_forced = ['J', '7', '-'].include?(right)
  bottom_forced = ['J', 'L', '|'].include?(bottom)
  left_forced = ['L', 'F', '-'].include?(left)

  top_open = top_forced || top == '.'
  right_open = right_forced || right == '.'
  bottom_open = bottom_forced || bottom == '.'
  left_open = left_forced || left == '.'

  shapes = []
  shapes << 'F' if right_open && bottom_open && !top_forced && !left_forced
  shapes << 'L' if right_open && top_open && !bottom_forced && !left_forced
  shapes << '7' if left_open && bottom_open && !top_forced && !right_forced
  shapes << 'J' if left_open && top_open && !bottom_forced && !right_forced
  shapes << '|' if top_open && bottom_open && !left_forced && !right_forced
  shapes << '-' if left_open && right_open && !top_forced && !bottom_forced

  shapes.reject do |shape|
    grid[y][x] = shape
    small = small_loop?(grid, y, x)
    grid[y][x] = '.'
    small
  end
end

def stuck_neighbour?(grid, y, x)
  [[y - 1, x], [y, x + 1], [y + 1, x], [y, x - 1]].any? do |ny, nx|
    find_l(grid, ny, nx) == '.' && possible_shapes(grid, ny, nx).empty?
  end
end

while count_damaged_traces(grid) != 0
  previous = count_damaged_traces(grid)

  grid.each do |y, row|
    row.each do |x, l|
      next unless l == '.'

      good = possible_shapes(grid, y, x).reject do |shape|
        grid[y][x] = shape
        bad = stuck_neighbour?(grid, y, x)
        grid[y][x] = '.'
        bad
      end

      grid[y][x] = good.first if good.size == 1
    end
  end

  break if previous == count_damaged_traces(grid)
end

times = { '|' => 2, '-' => 3, 'F' => 5, '7' => 7, 'L' => 11, 'J' => 13 }
p grid.sum { |y, row| row.sum { |x, c| times.fetch(c, 0) * (1 + y + 1000 * x) } }
