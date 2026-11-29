#include "main.cpp"

#include <gtest/gtest.h>

#include <string>
#include <vector>

TEST(ValidParentheses, test_1) {
  Solution solution;
  EXPECT_EQ(solution.isValid("()"), true);
}
TEST(ValidParentheses, test_2) {
  Solution solution;
  EXPECT_EQ(solution.isValid("()[]{}"), true);
}
TEST(ValidParentheses, test_3) {
  Solution solution;
  EXPECT_EQ(solution.isValid("([])"), true);
}
TEST(ValidParentheses, test_4) {
  Solution solution;
  EXPECT_EQ(solution.isValid("([)]"), false);
}