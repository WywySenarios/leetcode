# @param {String} s
# @return {Integer}
def roman_to_int(s)
  prev_char = ""
  total = 0
  s.each_char do | char |
    case char
    when "I"
      total += 1
    when "V"
      total += 5
      total -= 2 * 1 if prev_char == "I"
    when "X"
      total += 10
      total -= 2 * 1 if prev_char == "I"
    when "L"
      total += 50
      total -= 2 * 10 if prev_char == "X"
    when "C"
      total += 100
      total -= 2 * 10 if prev_char == "X"
    when "D"
      total += 500
      total -= 2 * 100 if prev_char == "C"
    when "M"
      total += 1000
      total -= 2 * 100 if prev_char == "C"
    end

    prev_char = char
  end
  total
end