# Definition for singly-linked list.
class ListNode
    include Comparable
    attr_accessor :val, :next
    
    def initialize(val = 0, _next = nil)
        @val = val
        @next = _next
    end

    def <=>(other)
      return 1 if other == nil
      @val<=>other.val
    end

    def ==(other)
        return false unless other.is_a?(ListNode)
        val == other.val && self.next == other.next
    end
end
# @param {ListNode} l1
# @param {ListNode} l2
# @return {ListNode}
def add_two_numbers(l1, l2)
    # assume we never have nil inputs
    
    output = ListNode.new()
    prev = nil
    cur = output
    # OK we add the numbers, modulo 10, carry over to next node if need be.
    until (l1 == nil && l2 == nil)
      cur.next = ListNode.new()
      cur.val += (l1 == nil ? 0 : l1.val) + (l2 == nil ? 0 : l2.val)
      # carry
      if cur.val >= 10
        cur.val -= 10
        cur.next.val += 1
      end

      # iteration
      l1 = l1.next if (l1 != nil)
      l2 = l2.next if (l2 != nil)
      prev = cur
      cur = cur.next
    end

    # get rid of leading 0's.
    prev.next = nil if cur.val == 0
    output
end