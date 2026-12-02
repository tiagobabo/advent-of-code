program = File.readlines('input.txt', chomp: true).first.split('')
sorted_program = []
priority = %w[r o y g b v]

while program.size > 0
  match = priority.find { |waypoint| program.include?(waypoint) }
  program.delete_at(program.index(match))
  sorted_program << match

  case match
  when 'r'
    priority = %w[r v b g y o]
  when 'o'
    priority = %w[o r v b g y]
  when 'y'
    priority = %w[y o r v b g]
  when 'g'
    priority = %w[g y o r v b]
  when 'b'
    priority = %w[b g y o r v]
  when 'v'
    priority = %w[v b g y o r]
  end
end

waypoints = %w[r o y g b v].cycle
distance = sorted_program.first == 'r' ? 6 : 0

sorted_program.each do |waypoint|
  while waypoints.next != waypoint
    distance += 1
  end

  distance += 1
end

p distance - 1
