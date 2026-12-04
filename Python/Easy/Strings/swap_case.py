# swap-case
# https://www.hackerrank.com/challenges/swap-case/problem?isFullScreen=true

def swap_case(s):
    out=''
    for ch in s:
        if ch.isalpha():
            if ch.islower():
                out=out+ch.upper()
            else:
                out=out+ch.lower()
        else:
            out=out+ch
    return out
    # return s.swapcase()

if __name__ == '__main__':
    s = input()
    result = swap_case(s)
    print(result)


'''


'''



'''


'''