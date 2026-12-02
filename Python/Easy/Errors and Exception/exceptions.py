# exceptions
# https://www.hackerrank.com/challenges/exceptions/problem?isFullScreen=true

# Enter your code here. Read input from STDIN. Printssdf output to STDOUT

for _ in range(int(input())):
    #a, b = tuple(map(int,input().split())) #map is calling problem
    a,b=input().split()
    try:
        z = int(a)//int(b)
    except ZeroDivisionError:
        print('Error Code: integer division or modulo by zero')
    except ValueError as e:
        print('Error Code:', e)
    else:
        print(z)  


'''


'''