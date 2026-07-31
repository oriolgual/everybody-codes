require 'byebug'

WORDS = "THE,OWE,MES,ROD,RODEO".split(',')
SENTENCES = 
"HELWORLT
ENIGWDXL
TRODEOAL".split("\n")


total_runes = 0
found_positions = SENTENCES.map {|sentence| sentence.length.times.inject({}) { |all, letter| all.update(letter => false) }}

SENTENCES.each_with_index do |sentence, parent_index|
  WORDS.each do |word|
    last_position = 0

    loop do
      index = sentence.index(word, last_position)
      break if index.nil?

      found_chars = (0..word.length - 1).to_a.map { |e| e + index }
      found_chars.each { |c| found_positions[parent_index].update(c => true) }

      last_position = index + 1
    end

    last_position = 0

    reversed = sentence.reverse

    loop do
      index = reversed.index(word, last_position)
      break if index.nil?

      found_chars = (0..word.length - 1).to_a.map { |e| sentence.length - (e + index + 1) }
      found_chars.each { |c| found_positions[parent_index].update(c => true) }

      last_position = index + 1
    end
  end
end

TRANSP_SENTENCES = SENTENCES.map(&:chars).transpose.map(&:join)

TRANSP_SENTENCES.each_with_index do |sentence, parent_index|
  WORDS.each do |word|
    last_position = 0

    loop do
      index = sentence.index(word, last_position)
      break if index.nil?

      found_chars = (0..word.length - 1).to_a.map { |e| e + index }
      found_chars.each { |c| found_positions[c].update(parent_index => true) }

      last_position = index + 1
    end

    last_position = 0

    reversed = sentence.reverse

    loop do
      index = reversed.index(word, last_position)
      break if index.nil?

      found_chars = (0..word.length - 1).to_a.map { |e| sentence.length - (e + index + 1) }
      found_chars.each { |c| found_positions[c].update(parent_index => true) }

      last_position = index + 1
    end
  end
end

p found_positions
found_runes = found_positions.flat_map do |position|
  position.select { |_k, v| v == true }.keys.length
end.sum
total_runes += found_runes

p total_runes
