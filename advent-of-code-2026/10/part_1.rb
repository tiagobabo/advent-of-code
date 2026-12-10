directions = [[-1, 0], [1, 0], [0, -1], [0, 1]]
grids = []
list_of_robots = []
i = 0
y = 0

File.readlines('input.txt', chomp: true).each do |line|
  if line.empty?
    i += 1
    y = 0
    next
  end

  grids[i] ||= {}
  list_of_robots[i] ||= []

  line.split('').each_with_index do |n, x|
    grids[i][y] ||= []
    grids[i][y][x] = n
    list_of_robots[i] << [y, x] if n == '@'
  end

  y += 1
end

min_distances = 1

grids.each_with_index do |grid, i|
  robots = list_of_robots[i]
  min_distance = 0

  robots.each do |robot|
    visited = Set.new
    queue = [[robot, 0]]

    while true
      position, distance = queue.shift
      y, x = position

      visited.add(position)

      if grid[y][x] == 'S'
        min_distance += distance
        break
      else
        directions.each do |y_dir, x_dir|
          new_y, new_x = [y + y_dir, x + x_dir]

          next if grid[new_y][new_x] == '#'
          next if visited.include?([new_y, new_x])

          queue << [[new_y, new_x], distance + 1]
        end
      end
    end
  end

  min_distances *= min_distance
end

p min_distances
