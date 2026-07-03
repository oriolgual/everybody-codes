creatures = ARGV[0]

monsters = {
  'A' => 0,
  'B' => 1,
  'C' => 3
}

number_of_potions = creatures.split('').map { |creature| monsters[creature] }.sum
puts "We need #{number_of_potions} potions"
