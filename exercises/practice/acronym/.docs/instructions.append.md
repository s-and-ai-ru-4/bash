# Dummy header

## Bash-specific hints

### 1. Always double-quote variable expansions

When a phrase contains globbing characters such as `*` or `?` (for example,
`"Two * Words"`), an unquoted expansion triggers pathname expansion and
replaces `*` with filenames in the current directory. Always wrap variable
expansions in double quotes (`"$phrase"`):

```bash
phrase="Two * Words"
echo "$phrase"    # => Two * Words
```

See the GNU Bash Manual sections on
[Double Quotes](https://www.gnu.org/software/bash/manual/bash.html#Double-Quotes)
and
[Shell Expansions](https://www.gnu.org/software/bash/manual/bash.html#Shell-Expansions).

### 2. Disable filename expansion with `set -f` when iterating over words

If you intentionally rely on unquoted word splitting (for example,
`for word in $phrase`), Bash still performs pathname expansion (`*`, `?`,
`[...]`) afterward. You can disable globbing with `set -f` (or
`set -o noglob`):

```bash
set -f
phrase="Two * Words"
for word in $phrase; do
    printf "[%s] " "$word"
done
# => [Two] [*] [Words]
```

See the GNU Bash Manual sections on
[The Set Builtin](https://www.gnu.org/software/bash/manual/bash.html#The-Set-Builtin)
and
[Filename Expansion](https://www.gnu.org/software/bash/manual/bash.html#Filename-Expansion).

### 3. Split words safely with `IFS` and `read -ra`

To split a quoted string into an array without triggering pathname expansion,
combine a custom `IFS` (Internal Field Separator) with `read -ra`:

```bash
phrase="First In, First-Out"
IFS=" -," read -ra words <<< "$phrase"
printf "count=%d first=%s\n" "${#words[@]}" "${words[0]}"
# => count=4 first=First
```

See the GNU Bash Manual sections on
[Word Splitting](https://www.gnu.org/software/bash/manual/bash.html#Word-Splitting)
and
[Bash Builtins (`read`)](https://www.gnu.org/software/bash/manual/bash.html#Bash-Builtins).

### 4. Normalize punctuation and case with parameter expansion

You can strip non-alphabetic characters (such as apostrophes or underscores)
using pattern substitution (`${var//pattern/replacement}`), and convert
lowercase letters to uppercase with `^^` (Bash 4+) or `tr`:

```bash
word="Halley's_Comet"
clean="${word//[^[:alpha:]]/}"
echo "$clean"    # => HalleysComet
```

See the GNU Bash Manual section on
[Shell Parameter Expansion](https://www.gnu.org/software/bash/manual/bash.html#Shell-Parameter-Expansion).
