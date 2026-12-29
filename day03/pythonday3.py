# Write grade(marks). Return "Grade = A" for 75 or more, "Grade = B" for 60 to 74, "Grade = C" for 40 to 59, and "Grade = F" for below 40.

def grade(marks):
    if not isinstance(marks, (int, float)) or marks < 0 or marks > 100:
        return "Invalid"

    if marks >= 75:
        return "Grade = A"
    elif marks >= 60:
        return "Grade = B"
    elif marks >= 40:
        return "Grade = C"
    else:
        return "Grade = F"

print(grade(39))
print(grade(40))
print(grade(41))
print(grade(59), grade(60), grade(61))   
print(grade(74), grade(75), grade(76))  
print(grade(-1), grade(0), grade(100), grade(101))   
print(grade("abc"))                      


#Write fee_ok(fee). Return True if the fee is greater than 0 and at most 50000, otherwise False.

def fee_ok(fee):
    if not isinstance(fee,(int, float)):
        return "Invalid"
    if fee > 0 and fee<=50000:
            return True
    else:
            return False
print(fee_ok(49999))
print(fee_ok(50000))
print(fee_ok(50001))
print(fee_ok(-1), fee_ok(0), fee_ok(1))   
print(fee_ok("abc"))                     



#Write txn_sign_ok(txn_type, amount). A deposit or refund must have a positive amount and a purchase must have a negative amount. Return True if the sign is correct, otherwise False.

def txn_sign_ok(txn_type, amount):
    if not isinstance(amount, (int, float)):
        return "Invalid"

    if txn_type == "deposit" or txn_type == "refund":
        return amount> 0
    elif txn_type == "purchase":
        return amount < 0
    else:
        return False

print(txn_sign_ok("deposit", -1))   
print(txn_sign_ok("deposit", 0))    
print(txn_sign_ok("deposit", 1))    