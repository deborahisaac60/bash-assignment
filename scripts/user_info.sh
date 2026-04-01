#!/bin/bash

mkdir -p logs

echo "=== User Information Tool ==="

read -p "Enter your Name: " name
read -p "Enter your Age: " age
read -p "Enter your Country: " country

# Validate age
if ! [[ "$age" =~ ^[0-9]+$ ]]; then
    echo "Invalid age. Please enter a number." | tee -a logs/user_info.log
    exit 1
fi

# Age category
if [ "$age" -lt 18 ]; then
    category="Minor"
elif [ "$age" -le 65 ]; then
    category="Adult"
else
    category="Senior"
fi

message="Hello $name from $country! You are an $category."

echo "$message" | tee -a logs/user_info.log
