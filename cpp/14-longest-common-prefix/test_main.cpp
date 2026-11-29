#include "main.cpp"

#include <gtest/gtest.h>

#include <string>
#include <vector>

TEST(LongestCommonPrefix, CommonPrefix) {
    Solution solution;
    std::vector<std::string> strs{"flower", "flow", "flight"};
    EXPECT_EQ(solution.longestCommonPrefix(strs), "fl");
}

TEST(LongestCommonPrefix, NoCommonPrefix) {
    Solution solution;
    std::vector<std::string> strs{"dog", "racecar", "car"};
    EXPECT_EQ(solution.longestCommonPrefix(strs), "");
}
