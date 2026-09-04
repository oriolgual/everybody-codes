numbers = File.readlines(ARGV[0], chomp: true)
numbers = numbers.map(&:to_i)
p numbers

vague_average = (numbers.sum / numbers.length.to_f)

closest = numbers.sort_by {|number| (number - vague_average).abs}
p "closest first #{closest.first}"
p "closest last #{closest.last}"
p "MID: #{numbers.sort[249]}"
average = numbers.sort[249]
strikes = 0

numbers.each do |num|
  if num > average
		strikes += num - average
	else
		strikes += average - num
	end
end

p strikes