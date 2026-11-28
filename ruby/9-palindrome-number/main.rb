# @param {Integer} x
# @return {Boolean}
def is_palindrome(x)
  # yes, this still covers the negative case.
  x_s = x.to_s
  0.upto(x_s.length / 2).each do | i |
    return false unless x_s[i] == x_s[-i - 1]
  end
  true
end