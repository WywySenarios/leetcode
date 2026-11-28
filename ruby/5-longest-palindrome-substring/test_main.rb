require "minitest/autorun"
require_relative "main"

class MainTest < Minitest::Test
  def test_1
    # "aba" is also correct
    assert_equal "bab", longest_palindrome("babad")
  end

  def test_2
    assert_equal "bb", longest_palindrome("cbbd")
  end

  def test_mistake_1
    assert_equal "a", longest_palindrome("ac")
  end

  def test_mistake_2
    assert_equal "aaaa", longest_palindrome("aaaa")
  end
end