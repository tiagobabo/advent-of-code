@locations = {}

File.readlines('input.txt', chomp: true).each do |line|
  location, *instructions = line.split(' ')
  @locations[location] = instructions.join(' ')
end

def find_coordinates(location)
  instructions = @locations[location]

  coordinates =
    if instructions.include?('at')
      instructions.split(' ').last.split(',')
    elsif instructions.include?('from')
      _, distance, _, location_2 = instructions.split(' ')

      distance = distance.split(',')
      coordinates_2 = find_coordinates(location_2)

      [coordinates_2.first.to_i + distance.first.to_i, coordinates_2.last.to_i + distance.last.to_i]
    else
      _, _, location_2, _, location_3 = instructions.split(' ')

      coordinates_2 = find_coordinates(location_2)
      coordinates_3 = find_coordinates(location_3)
      x = ((coordinates_2.first.to_i - coordinates_3.first.to_i) / 2) + coordinates_3.first.to_i
      y = ((coordinates_2.last.to_i - coordinates_3.last.to_i) / 2) + coordinates_3.last.to_i
      [x, y]
    end

  coordinates
end

puts find_coordinates('SHOVEL').join(',')
