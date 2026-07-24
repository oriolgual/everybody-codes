WORDS = "THE,OWE,MES,ROD,HER,QAQ".split(",")

SENTENCES = "AWAKEN THE POWE ADORNED WITH THE FLAMES BRIGHT IRE
THE FLAME SHIELDED THE HEART OF THE KINGS
POWE PO WER P OWE R
THERE IS THE END
QAQAQ".split("\n")

total_runes = 0
SENTENCES.each do |sentence|
	WORDS.each do |word|
		count = sentence.scan(/(?=#{word})/).count
		total_runes += word.length * count

		count = sentence.reverse.scan(/(?=#{word})/).count
		total_runes += word.length * count
	end
end

p total_runes
