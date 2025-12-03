def remove_duplicates(text):
    unique = ""
    for ch in text:
        if ch not in unique:
            unique += ch
    return unique


# Test examples
print(remove_duplicates("aabbccdd"))       # abcd
print(remove_duplicates("hello world"))    # helo wrd
print(remove_duplicates("aabcdeffgha"))    # abcdefgh
