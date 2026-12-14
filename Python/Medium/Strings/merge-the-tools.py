
# merge-the-tools
# https://www.hackerrank.com/challenges/merge-the-tools/

'''
Description:

Example


There are three substrings of length  to consider: 'AAA', 'BCA' and 'DDE'. 
The first substring is all 'A' characters, so . The second substring has all distinct characters, so .
 The third substring has  different characters, so . Note that a subsequence maintains the original order of 
 characters encountered. 
The order of characters in each subsequence shown is important.

nput (stdin)
AABCAAADA
3
Expected Output
AB
CA
AD

'''

def merge_the_tools(string, k):
    # your code goes here
    for i in range(0,len(string), k):
        sub=string[i:k+i]
        nondup=''
        for ch in sub:
            if ch not in nondup:
                nondup=nondup+ch 
                
        print(nondup)
        
if __name__ == '__main__':
    string, k = input(), int(input())
    merge_the_tools(string, k)

'''
Approach:
we cannot use sets as sets change the order.So I used an empty string to add non-repeating characters
to jump k characters i used k as step value and slice always from s[current: current+k]

'''