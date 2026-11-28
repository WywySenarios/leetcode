# @param {String} s
# @return {Integer}
def length_of_longest_substring(s)
  longest_len = 0
  # cur is the index of the start of where we count our substring. INCLUSIVE.
  cur = 0
  # define seen to have key of the character seen and the value of the last index of that character
  seen = Hash.new()
  s.each_char.with_index do |char, i|
    if seen.include?(char)
      # 01234567
      # abcabcbb
      # i = 3
      # cur = 0
      longest_len = i - cur if longest_len < i - cur
      # shift so that our substring just barely gets out of having a duplicate.
      if cur < seen[char] + 1 # only advance the cur. DO NOT MAKE IT GO BACKWARD.
        cur = seen[char] + 1
      end
    end
    seen[char] = i
  end

  longest_len = s.length - cur if longest_len < s.length - cur
  longest_len
end