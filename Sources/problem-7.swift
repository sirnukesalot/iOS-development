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

