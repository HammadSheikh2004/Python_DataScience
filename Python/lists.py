# fruits = ["Apple", "Banana", "Mango"]
# print(fruits[2])

# list = [1,3,4,5]
# list.insert(1,2)
# print(list)

# num = [10,-12,20,-30,-40,50]
# print("Positive numbers are:")
# for i in num:
#     if i >= 0:
#         print(i)
    
# print("Negative numbers are:")    
# for i in num:
#     if i < 0:
#         print(i)    

a = [12,16,13,19,17]
largest = a[0]
sec_largest = a[0]
# index = 0;
# for i in range(len(a)):
#     if a[i] > largest:
#         largest = a[i]
#         index = i
# print(f"The largest number is: {largest} and it's index is: {index}")        

for i in a:
    if i > largest:
        sec_largest = largest
        largest = i
    elif i > sec_largest:
        sec_largest = i    
print(sec_largest, largest)