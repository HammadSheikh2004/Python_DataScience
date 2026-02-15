# a = {"name":"Hammad", "age":21}
# print(a["name"])

# for key, val in a.items():
#     print(key, '', val)

# Frequency Count
# num = [1,2,3,3,3,4,5,2,5,6]
# s = {}
# for i in num:
#     if i in s:
#         s[i] += 1
#     else:
#         s[i] = 1      
# print(s)    

# Merge Two Dictionary:
# d1 = {10:100, 20:200, 30:300}
# d2 = {40:400, 50:500, 60:600}
# for i in d2:
#     d1[i] = d2[i]
# print(d1)    

# Sum of Dictionary Values:
# a = {10:100, 20:200, 30:300}
# sum = 0
# for i in a:
#     sum += a[i]
# print(sum)   

# a = [1,1,1,2,2,2,3,3,3,4,4,4,5,6,7]
# d = {}
# for i in a:
#     if i in d.keys():
#         d[i] += 1
#     else:
#         d[i] = 1
# print(d)    

# d1 = {10:100, 20:200, 40:300}
# d2 = {40:400, 50:500, 60:600} 

# for i in d2:
#     if i in d1.keys():
#         d1[i] += d2[i]   
#     else:
#         d1[i] = d2[i]
# print(d1)                

# text = "data science is fun and data science is powerful"
# d = {}
# for i in text:
#     if i in d.keys():
#         d[i] += 1
#     else:
#         d[i] = 1
# print(d)        
            
# word = text.split()
# word_count = {}
# for i in word:
#     word_count[i] = word_count.get(i,0) + 1
# print(word_count) 

# products = ["Shoes", "Shirt", "Shoes", "Watch", "Shirt", "Watch", "Watch"]
# d = {}
# for i in products:
#     if i in d.keys():
#         d[i] += 1
#     else:
#         d[i] = 1
# print(d)

# sales = [
#     {"product": "Laptop", "category": "Electronics", "sales": 1200},
#     {"product": "TV", "category": "Electronics", "sales": 800},
#     {"product": "Shirt", "category": "Clothing", "sales": 300},
#     {"product": "Jeans", "category": "Clothing", "sales": 500},
# ]
# d = {}
# for i in sales:
#     category = i["category"]
#     d[category] = d.get(category,0) + i["sales"]
# print(d)         
        
# marks = [
#     {"name": "Ali", "subject": "Math", "marks": 88},
#     {"name": "Sara", "subject": "Math", "marks": 92},
#     {"name": "Ali", "subject": "Science", "marks": 75},
#     {"name": "Sara", "subject": "Science", "marks": 85},
# ]
# d = {}
# for i in marks:
#     subject = i["subject"]
#     d[subject] = d.get(subject, 0) + i["marks"] 
# print(d)            
            
# data = {"age": 25, "salary": None, "city": "Karachi", "bonus": None}
# # data["salary"] = "Unknown"

# for i in data:
#     if data[i] is None:
#         data[i] = "Unknown"           
# print(data)     

text = "Data science helps make decisions. Data is everywhere and science is the future."
stopwords = ["is", "the", "and"]

word = text.lower().replace('.', "").split()
word_count = {}

for i in word:
    if i not in stopwords:
        word_count[i] = word_count.get(i, 0) + 1
print(word_count)               












   
            
            