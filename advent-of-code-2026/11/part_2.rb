
equations = File.readlines('input.txt', chomp: true).reverse
ranges = [(2026..2026)]

def apply_equation(equation, ranges)
   _, _, p1, _, p2 = equation.split(' ')
  if p1 == 'acc'
    n = p2.to_i
    ranges.map! { |range| (range.begin - n)..(range.end - n) }
  else
    n = p1.to_i
    ranges.map! { |range| (n - range.end)..(n - range.begin) }
  end
end

def merge(ranges)
  ranges.sort_by(&:begin).each_with_object([]) do |range, merged|
    if merged.any? && range.begin <= merged.last.end + 1
      merged[-1] = merged.last.begin..[merged.last.end, range.end].max
    else
      merged << range
    end
  end
end

equations.each do |line|
  before_if, after_if = line.split(' if ')

  if after_if.nil?
    apply_equation(before_if, ranges)
  else
    _, op, n = after_if.split(' ')
    n = n.to_i

    ranges = ranges.flat_map do |range|
      transformed = apply_equation(before_if, [range]).first

      if op == '>'
        range_1 = range.begin..[range.end, n].min
        range_2 = [transformed.begin, n + 1].max..transformed.end
      else
        range_1 = [range.begin, n].max..range.end
        range_2 = transformed.begin..[transformed.end, n - 1].min
      end

      [range_1, range_2]
    end
  end

  ranges = merge(ranges)
end

p ranges.sum(&:size)
