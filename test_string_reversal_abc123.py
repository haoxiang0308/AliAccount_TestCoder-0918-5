import pytest

def reverse_string(s):
    """Helper function to reverse a string."""
    return s[::-1]

def test_string_reversal():
    """Test function to verify string reversal works correctly."""
    # Test basic string reversal
    assert reverse_string("hello") == "olleh"
    assert reverse_string("world") == "dlrow"
    
    # Test edge cases
    assert reverse_string("") == ""
    assert reverse_string("a") == "a"
    assert reverse_string("ab") == "ba"
    
    # Test with special characters and numbers
    assert reverse_string("12345") == "54321"
    assert reverse_string("!@#$%") == "%$#@!"
    assert reverse_string("hello123!") == "!321olleh"
    
    # Test palindrome
    assert reverse_string("racecar") == "racecar"
    
    print("All string reversal tests passed!")

if __name__ == "__main__":
    test_string_reversal()