numbers = File.readlines(ARGV[0], chomp: true)
numbers = numbers.map(&:to_i)
p numbers
p numbers.length

def calculate_strikes(numbers)
  min = numbers.min
  return numbers.sum if min == 0

  candidates = numbers.reject { |n| n == min }

  candidates.sum - (min * candidates.count)
end

strikes = calculate_strikes(numbers)
p strikes
