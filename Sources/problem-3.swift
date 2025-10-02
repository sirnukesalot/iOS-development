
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