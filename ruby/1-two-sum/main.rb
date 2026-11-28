# @param {Integer[]} nums
# @param {Integer} target
# @return {Integer[]}
def two_sum(nums, target)
  # We define a + b = target.
  # We define a hash table such that for value a,
  # We insert key `b` with value `<index of a>`
  # If we encounter future value `b` then we return `<index of a>`, `<index of b>`
  data = Hash.new(nil)
  nums.each_with_index do | value, index |
    return [data[value], index] if data.include?(value)
    data[target - value] = index
  end
end

# @param {Integer[]} nums
# @param {Integer} target
# @return {Integer[]}
def two_sum_back(nums, target)
  nums.each_with_index do | v_1, i |
    nums.each_with_index do | v_2, j |
      if i != j && target == v_1 + v_2
        return [i, j]
      end
    end
  end
end