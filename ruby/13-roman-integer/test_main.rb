require "minitest/autorun"
require_relative "main"

class MainTest < Minitest::Test
  def test_1
    assert_equal 3, roman_to_int("III")
  end

  def test_2
    assert_equal 58, roman_to_int("LVIII")
  end

  def test_3
    assert_equal 1994, roman_to_int("MCMXCIV")
  end
end