# @param {String} s
# @return {String}
def longest_palindrome(s)
  # OK so we brute force O(n^2) this guy
  
  best = ""
  cur = ""

  s.each_char.with_index do | char, i |
    # target palindromes where the middle is the current character
    cur = char
    # keep growing until we hit one of these bounds:
    # * not a palindrome
    # * edge of the string
    next_upper_i = i + 1
    next_lower_i = i - 1
    while (next_upper_i < s.length && next_lower_i >= 0 && s[next_upper_i] == s[next_lower_i]) 
      cur.prepend(s[next_lower_i])
      cur << s[next_upper_i]
      next_upper_i += 1
      next_lower_i -= 1
    end
    if cur.length > best.length
      best = cur
    end

    # target palindromes where the middle is this character and the next character (EXCLUDE CHARACTERS OUT OF BOUNDS)
    if i + 1 < s.length && s[i] == s[i + 1]
      cur = s[i] * 2
      # keep growing until we hit one of these bounds:
      # * not a palindrome
      # * edge of the string
      next_upper_i = i + 2
      next_lower_i = i - 1
      while (next_upper_i < s.length && next_lower_i >= 0 && s[next_upper_i] == s[next_lower_i])
        cur.prepend(s[next_lower_i])
        cur << s[next_upper_i]
        next_upper_i += 1
        next_lower_i -= 1
      end
      if cur.length > best.length
        best = cur
      end
    end
  end
  best
end