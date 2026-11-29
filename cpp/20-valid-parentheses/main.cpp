#include <string>
#include <vector>
#include <iostream>

using std::string;
using std::vector;

class Solution {
public:
    bool isValid(string s) {
      // Aside: This is a basic application of a stack!
      // Policy: innocent (valid) until proven guilty (invalid)
      // We walk through the string, keeping track of what parentheses we saw earlier. (most recent seen in last index)
      vector<char> seen_parentheses = {};
      for (size_t next_parenthesis_index = 0; next_parenthesis_index < s.size(); next_parenthesis_index++) {
        switch (s[next_parenthesis_index]) {
          case ')':
          case ']':
          case '}': // if we see closing parenthesis
            // sometimes we don't remember seeing any unclosed parenthesis before.
            if (seen_parentheses.size() == 0) {
              std::cout << "empty memory" << std::endl;
              return false;}
            // If we see that the next closing parentheses does not match the last unclosed parenthesis we saw, we reject the string (rule 2, opening brackets must be closed in correct order)
            switch(seen_parentheses[seen_parentheses.size() - 1]) {
              case '(':
                if (s[next_parenthesis_index] != ')') return false;
                break;
              case '[':
                if (s[next_parenthesis_index] != ']') return false;
                break;
              case '{':
                if (s[next_parenthesis_index] != '}') return false;
                break;
            }

            // As we walk and see closing parentheses, we drop the corresponding open ones from our memory (because they have been correctly closed!)
            seen_parentheses.pop_back();
            break;
          default: // if we seeing open parenthesis
            // (We walk through the string, keeping track of what parentheses we saw earlier.)
            seen_parentheses.push_back(s[next_parenthesis_index]);
            break;
        }
      }

      // If we reach the end of the string and see that we still have some open parentheses, we reject the string (rule 1, open brackets must be closed by the same type of brackets.)
      if (seen_parentheses.size() > 0) return false;

      // valid since not proven invalid
      return true;
    }
};