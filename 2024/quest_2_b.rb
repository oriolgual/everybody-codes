require 'byebug'
WORDS = 'THE,OWE,MES,ROD,HER,QAQ'.split(',')

SENTENCES = "AWAKEN THE POWE ADORNED WITH THE FLAMES BRIGHT IRE
THE FLAME SHIELDED THE HEART OF THE KINGS
POWE PO WER P OWE R
THERE IS THE END
QAQAQ".split("\n")

total_runes = 0
SENTENCES.each do |sentence|
  found_positions = sentence.length.times.inject({}) { |all, letter| all.update(letter => false) }

  WORDS.each do |word|
    last_position = 0

    loop do
      index = sentence.index(word, last_position)
      break if index.nil?

      found_chars = (0..word.length - 1).to_a.map { |e| e + index }
      found_chars.each { |c| found_positions.update(c => true) }

      last_position = index + 1
    end

    last_position = 0

    reversed = sentence.reverse

    loop do
      index = reversed.index(word, last_position)
      break if index.nil?

      found_chars = (0..word.length - 1).to_a.map { |e| sentence.length - (e + index + 1) }
      found_chars.each { |c| found_positions.update(c => true) }

      last_position = index + 1
    end
  end
  found_runes = found_positions.select { |_k, v| v == true }
  total_runes += found_runes.keys.length
end

p total_runes
