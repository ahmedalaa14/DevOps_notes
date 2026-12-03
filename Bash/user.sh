#!/usr/bin/ env /bash
read -p " Enter your name: " user_name

# check if the user_name variable is empty
if [ -z "$user_name" ]; then
    echo "No name entered. Exiting."
    exit 1
fi

echo "Hello, $user_name! Welcome to the system."