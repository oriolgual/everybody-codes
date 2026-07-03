creatures = ARGV[0]
monsters = {
  'A' => 0,
  'B' => 1,
  'C' => 3,
  'D' => 5,
  'x' => 0
}

number_of_potions = creatures.scan(/../).map do |pair|
  first, second = pair.split('')
  puts "frst: #{first}, second: #{second}"
  amount = 0

  if first == 'x'
    amount = monsters[second]
  elsif second == 'x'
    amount = monsters[first]
  else
    amount += monsters[first]
    amount += monsters[second]
    amount += 2
  end

  amount
end.tap { |amounts| p amounts }.sum

p number_of_potions
