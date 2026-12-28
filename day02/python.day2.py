# cleaning text
name = "  rAHul   kumar "
print(" ".join(name.strip()).title())

#separating text
cities =  "Delhi,Mumbai,Pune"
print('\n'.join(cities.split(',')))

#formating number
amount = 1234567.234
print(f'{amount:,.2f}')

#km to miles converstion
Distance = int(input("Enter the Distance in Km:"))
d = Distance * 0.621371
print("Distane in miles:", d)

#percentage
Marks = float(input("Enter your marks:"))
perct = (Marks/500)*100
print("Percentage:", perct , '%')

#type conversion
a= 3
b= "2"
c= a+int(b)
print(c)
