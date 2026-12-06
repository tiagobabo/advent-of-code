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

max_distances = @connections.keys.to_h { |light| [light, distances_from(light).values.max] }
p max_distances.min_by { |_, v| v }.first.to_i
