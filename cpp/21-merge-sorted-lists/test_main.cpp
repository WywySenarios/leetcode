#include "main.cpp"

#include <gtest/gtest.h>

#include <initializer_list>
#include <vector>

namespace {

ListNode* makeList(std::initializer_list<int> values) {
    ListNode dummy;
    ListNode* tail = &dummy;
    for (int value : values) {
        tail->next = new ListNode(value);
        tail = tail->next;
    }
    return dummy.next;
}

std::vector<int> toVector(ListNode* head) {
    std::vector<int> values;
    for (ListNode* node = head; node != nullptr; node = node->next) {
        values.push_back(node->val);
    }
    return values;
}

void freeList(ListNode* head) {
    while (head != nullptr) {
        ListNode* next = head->next;
        delete head;
        head = next;
    }
}

}  // namespace

TEST(MergeSortedLists, MergesInterleavedLists) {
    Solution solution;
    ListNode* list1 = makeList({1, 2, 4});
    ListNode* list2 = makeList({1, 3, 4});

    ListNode* merged = solution.mergeTwoLists(list1, list2);

    EXPECT_EQ(toVector(merged), (std::vector<int>{1, 1, 2, 3, 4, 4}));
    freeList(merged);
}

TEST(MergeSortedLists, BothEmpty) {
    Solution solution;

    ListNode* merged = solution.mergeTwoLists(nullptr, nullptr);

    EXPECT_EQ(toVector(merged), std::vector<int>{});
    freeList(merged);
}

TEST(MergeSortedLists, FirstEmpty) {
    Solution solution;
    ListNode* list2 = makeList({0});

    ListNode* merged = solution.mergeTwoLists(nullptr, list2);

    EXPECT_EQ(toVector(merged), std::vector<int>{0});
    freeList(merged);
}
