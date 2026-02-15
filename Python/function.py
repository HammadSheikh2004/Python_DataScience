# def greet():
#     print("Hello")
# greet()    
    
# def addTwoNumbers(a, b):
#     c = a + b
#     print(c)    
    
# addTwoNumbers(10,30)

def isPallindrome(str):
    rev = ""
    for i in range(len(str)-1, -1, -1):
        rev = rev + str[i]
    if rev == str:
        print("This is Pallindromic string")
    else:
        print("This is not a Pallindromic string")

# isPallindrome("Hammad")            
isPallindrome("Naman")            