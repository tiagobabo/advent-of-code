file = File.readlines('input.txt', chomp: true).to_a
input = file[0].split(': ').last
start = file[1].split(': ').last.to_i
length = file[2].split(': ').last.to_i
i = 0

while input.size < start + length
  step = input[i..i + i]
  input << step.reverse
  i+= 1
end

puts input[(start - 1)..(start + length - 2)]
