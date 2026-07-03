creatures = ARGV[0]
monsters = {
  'A' => 0,
  'B' => 1,
  'C' => 3,
  'D' => 5,
  'x' => 0
}

def monsters_in_group?(group)
  group.gsub('x', '').length
end

def potions_for_thing(thing)
  monsters[thing]
end

extra_potions = {
  1 => 0,
  2 => 2,
  3 => 6
}

number_of_potions = creatures.scan(/.../).map do |trio|
  next 0 if trio == 'xxx'

  monsters_count = monsters_in_group?(trio)
  amount = extra_potions[monsters_count]

  amount + trio.split('').map { |thing| monsters[thing] }.sum
end.sum

p number_of_potions
