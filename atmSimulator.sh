#!/bin/bash

DB_USER="postgres"
DB_HOST="localhost"
DB_NAME="atm_db"

function run_query() {
    query="$1"
    psql -h "$DB_HOST" -U "$DB_USER" -d "$DB_NAME" -t -c "$query"
}

function create_account() {
    echo "---- Create Account ----"

    read -p "Enter Name: " name
    read -p "Enter Age: " age
    read -p "Enter Gender: " gender
    read -p "Enter Address: " address
    read -p "Enter Initial Deposit: " amount

    # Generate account number automatically
    acc_num=$(date +%s)

    run_query "INSERT INTO atm(name, age, gender, address, amt, num)
               VALUES ('$name', $age, '$gender', '$address', $amount, '$acc_num');"

    echo "✅ Account created successfully!"
    echo "Your Account Number: $acc_num"
}

function check_balance() {
    echo "---- Check Balance ----"

    read -p "Enter Account Number: " acc

    balance=$(run_query "SELECT amt FROM atm WHERE num='$acc';")

    if [[ -z "$balance" ]]; then
        echo "❌ Account not found!"
    else
        echo "💰 Your Balance: ₹$balance"
    fi
}

function deposit_money() {
    echo "---- Deposit Money ----"

    read -p "Enter Account Number: " acc
    read -p "Enter Amount: " amount

    run_query "UPDATE atm SET amt = amt + $amount WHERE num='$acc';"

    echo "✅ ₹$amount deposited successfully."
}

function withdraw_money() {
    echo "---- Withdraw Money ----"

    read -p "Enter Account Number: " acc
    read -p "Enter Amount: " amount

    balance=$(run_query "SELECT amt FROM atm WHERE num='$acc';")

    if [[ $balance -lt $amount ]]; then
        echo "❌ Insufficient balance!"
    else
        run_query "UPDATE atm SET amt = amt - $amount WHERE num='$acc';"
        echo "✅ ₹$amount withdrawn successfully."
    fi
}

function menu() {
    while true; do
        echo "============================"
        echo "        ATM SYSTEM"
        echo "============================"
        echo "1. Create Account"
        echo "2. Check Balance"
        echo "3. Deposit"
        echo "4. Withdraw"
        echo "5. Exit"
        echo "============================"

        read -p "Choose option: " choice

        case $choice in
            1) create_account ;;
            2) check_balance ;;
            3) deposit_money ;;
            4) withdraw_money ;;
            5) echo "Exiting..."; exit 0 ;;
            *) echo "❌ Invalid choice" ;;
        esac
    done
}

menu