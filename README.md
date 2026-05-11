# Pwncollege Automation Scripts

These are scripts I use to help me work through pwncollege challenges.
Made this in anticipation for Program Security: the class. (CSE466)

## Setup

1) ssh-keygen an id-ed255whatever key into .ssh/key
2) Add .ssh/key.pub to pwn.college under your account
3) Success!

## Tools I use

- Reverse Engineering: ghidra
- Binary Exploitation:
    - splitmind
    - gdb

more to come...

## Using the scripts

I designed the scripts to handle different amounts of arguments
and to be run from the root directory

example:
```bash
# push file to the server
./scripts/push_to_server.bash file.py
```

## Support or contribute?

I would greatly appreciate if starred the repository OR if you posted any issues you found.
Thank you for visiting!
