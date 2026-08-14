require 'byebug'

contents = File.readlines(ARGV[0], chomp: true)

mine_map = contents.map {|l| l.gsub('.', '0').gsub('#', '1').scan(/./).map(&:to_i)}

found_candidate = true

while found_candidate do
	found_candidate = false
  mine_map.each_with_index do |line, line_index|
		next if line_index == 0 || line_index == mine_map.length - 1
		
		line.each_with_index do |position, index|
			next if index == 0 || index == line.length - 1 || position == 0

			if line[index - 1] >= position && line[index + 1] >= position && 
			mine_map[line_index - 1][index] >= position && mine_map[line_index - 1][index - 1] >= position && mine_map[line_index - 1][index + 1] >= position && 
			mine_map[line_index + 1][index] >= position && mine_map[line_index + 1][index - 1] >= position && mine_map[line_index + 1][index + 1] >= position
				mine_map[line_index][index] += 1
				found_candidate = true
			end
		end
	end
end

puts mine_map.map {|l| l.join}

p mine_map.flatten.sum
