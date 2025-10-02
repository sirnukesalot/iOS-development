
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
