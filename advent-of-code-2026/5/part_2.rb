buttons = File.readlines('input.txt', chomp: true).first.split(' ').map { |button| button[1..-2] }

def apply_button(displayed_value, button)
  if button.include?('bksp')
    displayed_value[0..-2]
  elsif button.include?('oct')
    displayed_value.to_i.to_s(8)
  elsif button.include?('->')
    before, after = button.split('->')
    displayed_value.gsub(before, after)
  elsif button.include?('/')
    (displayed_value.to_i / button[1..-1].to_i).to_s
  elsif button.include?('*')
    (displayed_value.to_i * button[1..-1].to_i).to_s
  else
    displayed_value == '0' ? button : displayed_value + button
  end
end

visited = Set.new
queue = [['0', []]]

while queue.any?
  displayed_value, applied_buttons = queue.shift

  buttons.each do |button|
    next_displayed_value = apply_button(displayed_value, button)

    next if next_displayed_value.size > 4 || visited.include?(next_displayed_value)

    visited.add(next_displayed_value)

    queue << [next_displayed_value, applied_buttons + [button]]
  end
end

p visited.map(&:to_i).sum
