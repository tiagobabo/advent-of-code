waypoints = %w[r o y g b v].cycle
distance = 0

File.readlines('input.txt', chomp: true).first.split('').each do |waypoint|
  while waypoints.next != waypoint
    distance += 1
  end

  distance += 1
end

p distance - 1
