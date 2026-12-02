# function
# https://www.hackerrank.com/challenges/python-print/problem?isFullScreen=true

if __name__ == '__main__':
    n = int(input()) 
    out=''
    for i in range(1,n+1):
        out=out+str(i)
    print(out)

'''
# using list comprehension - alternative
 ''.join(map([i for i in range(1,n+1)],str))

# using print end

for i in range(1,n+1):
    print(i,end='')

'''