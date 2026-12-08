# validating-phone-number
# https://www.hackerrank.com/challenges/validating-the-phone-number/



# Enter your code here. Read input from STDIN. Print output to STDOUT

import re
n=int(input())
phlist=[]
for i in range(n):
    phlist.append((input()))

pattern=r'^[789]\d{9}$'
for ph in phlist:
    if re.search(pattern,ph):
        print('YES')
    else:
        print('NO')