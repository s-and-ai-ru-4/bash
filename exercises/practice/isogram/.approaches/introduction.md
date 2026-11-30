# Introduction

An **isogram** is a word or phrase without a repeating letter, while spaces and hyphens are allowed to appear multiple times.
The check is also case-insensitive, so `"Alphabet"` is not an isogram because `'A'` and `'a'` repeat.

In Bash, there are two classic ways to solve this problem:

## Approach: Lowercase and loop

Use Bash parameter expansion to convert the input to lowercase and strip non-letters, then iterate character-by-character while tracking seen letters.
This runs entirely inside Bash with zero external subshells, making it fast and idiomatic.

## Approach: External tools (`tr`, `sort`, `uniq`)

Pipe the input through standard Unix text-processing utilities (`tr`, `fold`, `sort`, and `uniq -d`) to check if any letter appears more than once.
This is concise and readable, demonstrating how Bash excels at composing small Unix tools.
