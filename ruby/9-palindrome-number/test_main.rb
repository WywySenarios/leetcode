require "minitest/autorun"
require_relative "main"

class MainTest < Minitest::Test
  def test_1
    assert is_palindrome(121)
  end

  def test_2
    assert !is_palindrome(-10)
  end

  def test_3
    assert !is_palindrome(10)
  end
end