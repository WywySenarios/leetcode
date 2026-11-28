require "minitest/autorun"
require_relative "main"

class MainTest < Minitest::Test
  def test_1
    assert_equal 3, length_of_longest_substring("abcabcbb")
  end
  def test_2
    assert_equal 1, length_of_longest_substring("bbbbb")
  end
  def test_3
    assert_equal 3, length_of_longest_substring("pwwkew")
  end
  def test_mistake_1
    assert_equal 4, length_of_longest_substring("1R1T7")
  end
end