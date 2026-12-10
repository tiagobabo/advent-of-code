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
  to_exit = {}
  exit_queue = []

  grid.each do |y, row|
    row.each_with_index do |cell, x|
      next unless cell == 'S'

      to_exit[[y, x]] = 0
      exit_queue << [y, x]
    end
  end

  until exit_queue.empty?
    y, x = exit_queue.shift

    directions.each do |y_dir, x_dir|
      new_y, new_x = [y + y_dir, x + x_dir]

      next if grid[new_y][new_x] == '#'
      next if to_exit.key?([new_y, new_x])

      to_exit[[new_y, new_x]] = to_exit[[y, x]] + 1
      exit_queue << [new_y, new_x]
    end
  end

  limit = robots.map { |robot| to_exit[robot] }.max
  min_distance = nil

  until min_distance
    visited = Set[robots]
    queue = [[robots, 0]]

    until queue.empty?
      current_robots, distance = queue.shift

      if current_robots.all? { |y, x| grid[y][x] == 'S' }
        min_distance = distance
        break
      end

      directions.each do |y_dir, x_dir|
        new_robots = current_robots.map do |y, x|
          if grid[y + y_dir] && grid[y + y_dir][x + x_dir] != '#'
            [y + y_dir, x + x_dir]
          else
            [y, x]
          end
        end

        next if new_robots == current_robots
        next if distance + 1 + new_robots.map { |robot| to_exit[robot] }.max > limit
        next unless visited.add?(new_robots)

        queue << [new_robots, distance + 1]
      end
    end

    limit += 1
  end

  min_distances *= min_distance
end

p min_distances
