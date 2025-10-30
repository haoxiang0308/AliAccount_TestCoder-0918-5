# Ansible Playbook: Variables to Random File

This project demonstrates how to define variables in an Ansible playbook and save them to a file with a random name.

## Files

- `playbook.yml`: The main Ansible playbook that defines variables and saves them to a randomly named file
- `inventory`: Inventory file defining localhost as the target
- `README.md`: This documentation file

## Variables Defined

The playbook defines the following variables:

- `my_variable1`: "Hello World"
- `my_variable2`: 42
- `my_variable3`: A list containing "item1", "item2", "item3"
- `my_variable4`: A dictionary with key-value pairs

## How It Works

1. The playbook generates a random filename using Ansible's `random` filter
2. It defines several variables of different types (string, integer, list, dictionary)
3. It saves these variables to a file with the random name in `/tmp/`
4. The filename pattern is `/tmp/ansible_vars_[random_number].txt`

## Running the Playbook

```bash
ansible-playbook -i inventory playbook.yml
```

## Result

The playbook creates a file in `/tmp/` with a random number in the name (e.g., `/tmp/ansible_vars_8432.txt`) containing the defined variables.