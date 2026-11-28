require "minitest/autorun"
require_relative "main"

class MainTest < Minitest::Test
  def test_1
    assert_equal [0, 1], two_sum([2,7,11,15], 9)
  end

  def test_2
    assert_equal [1, 2], two_sum([3,2,4], 6)
  end

  def test_3
    assert_equal [0, 1], two_sum([3,3], 6)
  end
end