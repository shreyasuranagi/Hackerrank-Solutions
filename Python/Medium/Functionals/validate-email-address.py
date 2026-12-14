
#validate-email-address
# https://www.hackerrank.com/challenges/validate-list-of-email-address-with-filter/



'''

Description:
Valid email addresses must follow these rules:

It must have the username@websitename.extension format type.
The username can only contain letters, digits, dashes and underscores .
The website name can only have letters and digits .
The extension can only contain letters .
The maximum length of the extension is .
'''
import re
def fun(s):
    # return True if s is a valid email, else return False
    pattern = r"[a-zA-Z0-9_-]+@[a-zA-Z0-9]"
    if re.match(pattern, s):
        ext=s.find('.')
        if ext!=-1:
            sub=s[ext+1:]
            if len(sub)>3:
                return False
            pat=r"^[a-zA-Z0-9]{0,3}$"
            if re.match(pat,sub):
                return True
            else:
                return False

    
    
def filter_mail(emails):
    return list(filter(fun, emails))

if __name__ == '__main__':
    n = int(input())
    emails = []
    for _ in range(n):
        emails.append(input())

filtered_emails = filter_mail(emails)
filtered_emails.sort()
print(filtered_emails)


'''


'''