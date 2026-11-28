require "minitest/autorun"
require_relative "main"

class MainTest < Minitest::Test
  def test_1
    a = ListNode.new(2, ListNode.new(4, ListNode.new(3)))
    b = ListNode.new(5, ListNode.new(6, ListNode.new(4)))
    expected = ListNode.new(7, ListNode.new(0, ListNode.new(8)))

    assert_equal expected, add_two_numbers(a, b)
  end

  def test_2
    a = ListNode.new(0)
    b = ListNode.new(0)
    expected = ListNode.new(0)
    assert_equal expected, add_two_numbers(a, b)
  end

  def test_3
    a = ListNode.new(9, ListNode.new(9, ListNode.new(
      9, ListNode.new(9, ListNode.new(9, ListNode.new(9, ListNode.new(9))))
    )))
    b = ListNode.new(9, ListNode.new(9, ListNode.new(9, ListNode.new(9))))
    expected = ListNode.new(8, ListNode.new(9, ListNode.new(9, ListNode.new(9, ListNode.new(0, ListNode.new(0, ListNode.new(0, ListNode.new(1))))))))
    assert_equal expected, add_two_numbers(a, b)
  end
end