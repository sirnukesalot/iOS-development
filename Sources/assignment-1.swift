// The Swift Programming Language
// https://docs.swift.org/swift-book
var firstName: String
firstName = "Madi"

var lastName: String 
lastName = "Kuanyshbekov"

var age: Int

var birthYear: Int
birthYear = 2004

var isStudent: Bool
isStudent = true


var height: Double
height = 166

var currentYear: Int 
currentYear = 2025

age = currentYear - birthYear

var hobby: String
hobby = "Programming"

var numberOfHobbies: Int
numberOfHobbies = 2

var favoriteNumber: Int

favoriteNumber = 4

var isHobbyCreative: Bool
isHobbyCreative = false



var lifeStory = "My name is " + "\(firstName) " + "\(lastName)" + ". " + "I am " + "\(age + 3)" + " old," + "born in " + "\(birthYear)" + "."
+ "I am currenly a " + "\(isStudent ? "student" : "not student")" + "." + "I enjoy " + "\(hobby)" + ", which is " + "\(isHobbyCreative ? "creative" : "not creative")" + "." + "I have " + "\(numberOfHobbies)" + " hobbies in total," + " and my favorite number is " + "\(favoriteNumber)" + "."
print(lifeStory)