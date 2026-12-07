@instructions = []

File.readlines('input.txt', chomp: true).each do |line|
  @instructions << line
end

@equations_x = []
@equations_y = []

vars = Set.new

@instructions.each do |instruction|
  if instruction.include?(' is at ')
    location, _, _, coordinates = instruction.split(' ')
    coordinates = coordinates.split(',')

    @equations_x << "#{location} == #{coordinates.first}"
    @equations_y << "#{location} == #{coordinates.last}"
    vars.add(location)
  elsif instruction.include?('from')
    location, _, distance, _, location_2 = instruction.split(' ')
    distance = distance.split(',')

    @equations_x << "#{location} - #{location_2} == #{distance.first.to_i}"
    @equations_y << "#{location} - #{location_2} == #{distance.last.to_i}"
    vars.add(location)
    vars.add(location_2)
  else
    location, _, _, location_2, _, location_3 = instruction.split(' ')

    @equations_x << "2*#{location} - #{location_2} - #{location_3} == 0"
    @equations_y << "2*#{location} - #{location_2} - #{location_3} == 0"
    vars.add(location)
    vars.add(location_2)
    vars.add(location_3)
  end
end

puts "var('#{vars.map(&:downcase).join(',')}')"

all_vars = vars.map(&:downcase).join(',')

# Solve for x:
@equations_x.map(&:downcase).each_with_index do |equation, i|
  puts "eq_x#{i} = #{equation}"
end

puts "sol_x = solve([#{@equations_x.each_index.map { |i| "eq_x#{i}" }.join(',')}], [#{all_vars}], solution_dict=True)"

# Solve for y:
@equations_y.map(&:downcase).each_with_index do |equation, i|
  puts "eq_y#{i} = #{equation}"
end

puts "sol_y = solve([#{@equations_y.each_index.map { |i| "eq_y#{i}" }.join(',')}], [#{all_vars}], solution_dict=True)"

puts "print(f'{sol_x[0][x]},{sol_y[0][x]}')"

# ruby part_2.rb > day7.sage && sage day7.sage
