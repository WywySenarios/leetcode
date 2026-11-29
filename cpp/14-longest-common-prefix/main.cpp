#include <string>
#include <vector>

using std::string;
using std::vector;
class Solution {
public:
    string longestCommonPrefix(vector<string>& strs) {
        // edge case guard (against next_char causing out of bounds error)
        if (strs.size() == 0) return "";

        string output = "";

        // Strategy: we grow the proposed longest common prefix to its longest possible size.
        // define cur_index to be the index of the character that is currently being proposed to be added to the common prefix.
        // define next_char to be strs[0][cur_index] (the character related to cur_index)
        size_t cur_index = 0;
        while (true) {
            // update next_char
            // sometimes this character falls outside of first word.
            if (cur_index >= strs[0].size()) goto end;
            char next_char = strs[0][cur_index];

            // validate if this character is shared between all words
            // note that we can skip index 0 because we already pulled the proposed next character that index.
            for (size_t i = 1; i < strs.size(); i++) {
                // sometimes our proposed next character falls outside of the length of the word
                // (e.g. if we had ["1234", "123"] and our proposed next character is "4", we might run into issues accessing memory in "123")
                if (cur_index >= strs[i].size()) goto end;

                if (next_char != strs[i][cur_index]) goto end;
            }

            // iterate
            cur_index++;
            output += next_char; // we successfully grew the proposed longest common prefix
        }

        end:

        return output;
    }
};