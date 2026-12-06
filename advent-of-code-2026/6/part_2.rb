@connections = {}

File.readlines('input.txt', chomp: true).each do |line|
  light, connected_lights = line.split('-')
  @connections[light] ||= Set.new
  connected_lights.split(',').each do |connected_light|
    @connections[light].add(connected_light)
    @connections[connected_light] ||= Set.new
    @connections[connected_light].add(light)
  end
end

@cache = {}

def distances_from(light)
  return @cache[light] if @cache[light]

  distances = { light => 0 }
  queue = [light]

  while queue.any?
    current_light = queue.shift

    @connections[current_light].each do |connected_light|
      next if distances.key?(connected_light)

      distances[connected_light] = distances[current_light] + 1
      queue << connected_light
    end
  end

  @cache[light] = distances
end

light_1 = [47, 30]
light_2 = [29, 59]
light_3 = [56, 35]

def manhattan_distance(a, b)
  a.zip(b).sum { |x, y| (x - y).abs }
end

distance_from_1_to_2026 = distances_from('1')['2026']
distance_from_2_to_2026 = distances_from('2')['2026']
distance_from_3_to_2026 = distances_from('3')['2026']

known_coordinates = {}

@connections.keys.each do |light|
  solutions = Set.new

  (0..100).each do |y|
    (0..100).each do |x|
      if distances_from(light)['1'] == manhattan_distance([y, x], light_1) &&
          distances_from(light)['2'] == manhattan_distance([y, x], light_2) &&
          distances_from(light)['3'] == manhattan_distance([y, x], light_3)
        solutions.add([y, x])
      end
    end
  end

  known_coordinates[light] = solutions.first if solutions.size == 1
end

solutions = Set.new

(0..100).each do |y|
    (0..100).each do |x|
      if manhattan_distance([y, x], light_1) == distance_from_1_to_2026 &&
          manhattan_distance([y, x], light_2) == distance_from_2_to_2026 &&
          manhattan_distance([y, x], light_3) == distance_from_3_to_2026 &&
          known_coordinates.all? { |light, coordinates| distances_from(light)['2026'] == manhattan_distance(coordinates, [y, x]) }
        solutions.add([y, x])
      end
    end
  end

puts solutions.first.join(',') if solutions.size == 1
