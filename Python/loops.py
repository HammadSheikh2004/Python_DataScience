# num = int(input("Enter the number of table!"))
# a = range(num, num*10+1, num)
# for i in a:
#     print(i)

# for i in range(16,0,-1):
#     print(i)

# for i in range(-5,-15,-1):
#     print(i)

# a = "Hammad"
# for i in range(len(a)):
#     print(i)

# resersed_text = ""
# for i in a:
#     resersed_text = i + resersed_text
    
# print(resersed_text)

# a = 1
# while a <= 10:
#     print(a)
#     a = a+1

# a = 456
# copy = a
# rev = 0
# while a > 0:
#     rev = rev *10 + a % 10
#     a = a // 10

# if(copy == rev):
#     print("This is palindrom number!")
# else:
#     print("Not Palindrom number")    
    
      
import random
num = random.randint(1,10)
tries = 0
while True:
    guess = int(input("Guess the number! \n"))
    if num == guess:
        tries += 1
        print("You Guess the right number!")
        break
    elif num < guess:
        print("Go a little lower.")
        tries += 1
    elif num > guess:
        print("Go a little higher.")
        tries += 1        
    else:
        tries += 1
        print("Not right number Try again.")
            
    