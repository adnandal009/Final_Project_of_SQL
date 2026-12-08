def fact(n):
    if n==1:
        return 1
    return n*fact(n-1)
    


while True:
    print("Choose an Number For Factorial ")
    print("1. Factorial ")
    print("2. Exit")

    ch=int(input("Enter your Choice : "))
    if ch==1:
        a= int(input("enter a number : "))
        print(fact(a))
    elif ch==2:
        print("Exiting Program.......")
        break
    else:
        print("Invalid choice ")

