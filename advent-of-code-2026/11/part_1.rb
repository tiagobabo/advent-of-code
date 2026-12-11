acc = 423

File.readlines('input.txt', chomp: true).each do |line|
  p eval(line)
end

p acc
