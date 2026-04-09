def remove_duplicates(input_string):
    """
    Remove duplicate characters from a string while preserving the order.
    Example: "hello" -> "helo"
    """
    result = ""
    for char in input_string:
        if char not in result:
            result += char
    return result

# Example usage
if __name__ == "__main__":
    # Test cases
    print(remove_duplicates("hello"))      # Output: helo
    print(remove_duplicates("programming")) # Output: progamin
    print(remove_duplicates("aabbcc"))     # Output: abc
    print(remove_duplicates(""))           # Output: (empty string)