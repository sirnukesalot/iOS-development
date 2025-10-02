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