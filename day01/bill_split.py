bill = float(input("Total bill: "))
people = int(input("total person: "))
tip_percent = float(input("Tip percent: "))

tip = bill * tip_percent / 100
total = bill + tip
per_person = total / people

print("Total with tip:", total)
print("Har ek ka hissa:", per_person)