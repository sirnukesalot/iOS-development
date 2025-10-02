let input = "Swift is great, use Swift for fun"

func cleanSentence(_ text: String) -> String {
    let allowed = "abcdefghijklmnopqrstuvwxyz "
    return text.lowercased().filter { char in allowed.contains(char) }
}


let cleaned = cleanSentence(input)

let words = cleaned.split(separator: " ").map { wordPart in String(wordPart)}


var frequency: [String: Int] = [:]


for word in words {
    frequency[word, default: 0] += 1
}


print("Sentence: \(input)")
print("\nWord Frequencies:")
for (word, count) in frequency {
    print("\(word): \(count)")
}