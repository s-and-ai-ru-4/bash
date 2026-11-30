# Introduction

There are several idiomatic ways to solve `matching-brackets` in Bash.

## General Guidance

Verify that every opening bracket (`(`, `[`, `{`) is closed by the corresponding closing bracket (`)`, `]`, `}`) in the correct nested order, while ignoring all other characters.

## Approach: Using an indexed array as a stack

Iterate through each character, pushing expected closing brackets onto a Bash indexed array and popping when a closing bracket appears.

## Approach: Repeated pair removal with parameter expansion

Strip non-bracket characters and repeatedly remove adjacent matching pairs (`()`, `[]`, `{}`) using Bash parameter expansion (`${var//pattern}`).
