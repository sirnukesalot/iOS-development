for num in 1...100{
    if(num % 5 == 0 && num % 3 == 0){
    print("FizzBuzz")
    }
    else if(num % 5 == 0){
        print("Buzz")
    }
    else if(num % 3 == 0){
        print("Fizz")
    }
    else{
        print(num)
    }
}

func isPrime(num: Int) -> Bool{
    if(num==1 || num == 0){
        return false
    }
    for i in  2..<num{
        if(num % i == 0){
            return false
        }
    }
    return true

}

for i in 1...100{
    if(isPrime(num: i)){
        print(i)
    }
}

func temp(num: Double, unit: String){
    if(unit=="C"){
        let f = 9/5*num+32
        let c = num+273.15
        print("Fahrenheit:" + "\(f)")
        print("Kelvin:" + "\(c)")
    }
    else if(unit=="F"){
        let c = 5/9*(num-32)
        let k = (num+459.67)*5/9
        print("Celsius:" + "\(c)")
        print("Kelvin:" + "\(k)")
    }
    else if(unit=="K"){
        let c = num - 273.15
        let k = num*9/5-459.67
        print("Celsius:" + "\(c)")
        print("Kelvin:" + "\(k)")
    }
}

temp(num: 30, unit: "C")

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

func fibonacci(_ n: Int) -> [Int] {
    if n <= 0 {
        return []
    }
    
    if n == 1 {
        return [0]
    }
    if n == 2 {
        return [0, 1]
    }
    
    var sequence = [0, 1]
    
    for _ in 2..<n {
        let next = sequence[sequence.count - 1] + sequence[sequence.count - 2]
        sequence.append(next)
    }
    
    return sequence
}

print(fibonacci(10))

let students: [String: Int] = [
    "Alice": 85,
    "Bob": 92,
    "Charlie": 76,
    "Diana": 89,
    "Eve": 95
]

let scores = Array(students.values)

let total = scores.reduce(0, +)
let average = Double(total) / Double(scores.count)

var highest = 0
var lowest = 0

if let maxScore = scores.max() {
    highest = maxScore
}

if let minScore = scores.min() {
    lowest = minScore
}

print("Average score: \(average)")
print("Highest score: \(highest)")
print("Lowest score: \(lowest)\n")

for (name, score) in students {
    if Double(score) > average {
        print("\(name): \(score) (Above Average)")
    } else if Double(score) < average {
        print("\(name): \(score) (Below Average)")
    } else {
        print("\(name): \(score) (Equal to Average)")
    }
}


func isPalindrome(_ text: String) -> Bool {
    let allowed = "abcdefghijklmnopqrstuvwxyz0123456789"
    
    let cleaned = text.lowercased().filter { char in
        allowed.contains(char)
    }
    
    return cleaned == String(cleaned.reversed())
}

print(isPalindrome("Racecar"))            


func add(_ a: Double, _ b: Double) -> Double {
    return a + b
}

func subtract(_ a: Double, _ b: Double) -> Double {
    return a - b
}

func multiply(_ a: Double, _ b: Double) -> Double {
    return a * b
}

func divide(_ a: Double, _ b: Double) -> Double? {
    if b == 0 {
        return nil 
    }
    return a / b
}

func calculate(_ a: Double, _ b: Double, operation: Character) -> String {
    switch operation {
    case "+":
        return "Result: \(add(a, b))"
    case "-":
        return "Result: \(subtract(a, b))"
    case "*":
        return "Result: \(multiply(a, b))"
    case "/":
        if let result = divide(a, b) {
            return "Result: \(result)"
        } else {
            return "Error"
        }
    default:
        return "Unknown operation"
    }
}

let examples: [(Double, Double, Character)] = [
    (10, 5, "+"),
    (10, 5, "-"),
    (10, 5, "*"),
    (10, 0, "/"),
    (7, 2, "/")
]

for (a, b, op) in examples {
    print("\(a) \(op) \(b) -> \(calculate(a, b, operation: op))")
}

func hasUniqueCharacters(_ text: String) -> Bool {
    var seen: Set<Character> = []
    
    for char in text {
        if seen.contains(char) {
            return false 
        }
        seen.insert(char)
    }
    
    return true  
}

print(hasUniqueCharacters("Hello"))  