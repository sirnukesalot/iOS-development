func isPalindrome(_ text: String) -> Bool {
    let allowed = "abcdefghijklmnopqrstuvwxyz0123456789"
    
    let cleaned = text.lowercased().filter { char in
        allowed.contains(char)
    }
    
    return cleaned == String(cleaned.reversed())
}

print(isPalindrome("Racecar"))  