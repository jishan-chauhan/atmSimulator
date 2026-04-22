toilet -f smblock --filter border:metal CREATE ACCOUNT 

echo "1 :create account"
echo "2 :check balance"
echo "3 :deposite"
echo "4 :credit"
echo "5 :exit"

read -p "choose any number :- " n
if [[ ${n} -eq 1 ]]
then 
echo "create account"
read -p "Enter your name :-" name
read -p "Enter your age :-" age 
read -p "Enter your gender :-" gen 
read -p "Enter your address :-" add 
read -p "Enter your first deposite :-" amt 
echo "Your first amount deposit sucessfully ....."
read -p "your Account number is :- " num
psql -h localhost -U postgres -c "insert into atm values ('$name', '$age', '$gen', '$add', '$amt', '$num');"
fi

if [[ ${n} -eq 2 ]]
then
echo "check balance"
read -p "Enter your account number :- " acc 
echo "your balance is: "
total=$(psql -h localhost -U postgres -c "select SUM(amt) from atm where num = '$acc';")
echo "Total balance :- $total"
fi

if [[ ${n} -eq 3 ]]
then
read -p "Enter you account number :- " acc
read -p "Enter your deposite amount :- " amt
psql -h localhost -U postgres -c "update atm set amt = amt + '$amt' where num = '$acc';"
echo "your Amount ${amt} Deposit Successfully."
fi

if [[ ${n} -eq 4 ]]
then
read -p "Enter you account number :- " acc
read -p "Enter your credit amount :- " amt
psql -h localhost -U postgres -c "update atm set amt = amt - '$amt' where num = '$acc';"
echo "your Amount ${amt} credit Successfully."
fi

if [[ ${n} -eq 5 ]]
then
echo "exiting...."
exit
fi
