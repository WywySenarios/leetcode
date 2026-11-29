struct ListNode {
  int val;
  ListNode *next;
  ListNode() : val(0), next(nullptr) {}
  ListNode(int x) : val(x), next(nullptr) {}
  ListNode(int x, ListNode *next) : val(x), next(next) {}
};

class Solution {
public:
  ListNode* mergeTwoLists(ListNode* list1, ListNode* list2) {
    // start merged with our first guy
    ListNode* merged;
    if (list1 == nullptr) {
      // edge case: both inputs are NULL (probably shouldn't happen?)
      if (list2 == nullptr) return nullptr;

      merged = list2;
      list2 = list2->next;
    } else if (list2 == nullptr) {
      merged = list1;
      list1 = list1->next;
    } else {
      if (list1->val < list2->val) {
        merged = list1;
        list1 = list1->next;
      } else {
        merged = list2;
        list2 = list2->next;
      }
    }

    // define next_node_1 to be the next node we look at in list1. It may be NULL.
    // define next_node_2 to be the next node we look at in list2. It may be NULL.
    // walk up list1 & list2, pushing the smallest of next_node_1 and next_node_2 as the next node of our final list.
    // This will definitionally construct a list where smaller nodes are first (i.e. ascending order)
    ListNode* next_node_1 = list1;
    ListNode* next_node_2 = list2;
    ListNode* merged_cur = merged;
    while (next_node_1 != nullptr || next_node_2 != nullptr) {
      // if next_node_2 is the only candidate left,
      if (next_node_1 == nullptr) {
        merged_cur->next = next_node_2;
        merged_cur = merged_cur->next;
        next_node_2 = next_node_2->next;
      }
      // if next_node_1 is the only candidate left,
      else if (next_node_2 == nullptr) {
        merged_cur->next = next_node_1;
        merged_cur = merged_cur->next;
        next_node_1 = next_node_1->next;
      }
      // if next_node_1 & 2 are in contention for the next spot,
      else {
        if (next_node_1->val < next_node_2->val) {
          merged_cur->next = next_node_1;
          merged_cur = merged_cur->next;
          next_node_1 = next_node_1->next;
        } else {
          merged_cur->next = next_node_2;
          merged_cur = merged_cur->next;
          next_node_2 = next_node_2->next;
        }
      }
    }

    return merged;
  }
};