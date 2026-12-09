file = File.readlines('input.txt', chomp: true).to_a
input = file[0].split(': ').last
start = file[1].split(': ').last.to_i + 100000000000000
length = file[2].split(': ').last.to_i

def find_index(input, n)
  while n >= input.length
    m = n - input.length
    k = (1 + Integer.sqrt(1 + 8 * m)) / 2
    n = 2 * k - 2 - m + k * (k- 1) / 2
  end

  n
end

password = ''

((start - 1).. (start + length - 2)).each do |i|
  password << input[find_index(input, i)]
end

puts password
