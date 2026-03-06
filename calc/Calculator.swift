//
//  Calculator.swift
//  calc
//
//  Created by Jacktator on 31/3/20.
//  Copyright © 2020 UTS. All rights reserved.
//

import Foundation

class Calculator {
    // Global value of the validated arguments as a let constant
    let args: [String]
    
    // During initialisation: Assign arguments to global value for calculation
    init(args: [String]) {
        self.args = args
    }
    
    func Calculate() -> String {
        // Initialise an Operations object
        let operations = Operations()
        
        // Resolve the x, / and % operators within the calculation
        let calc_data = operations.recurseMultiplyDivideModulus(calc_data: [args[0]], pos: 1)
        
        // Resolve the + and - operators within the calculation
        let currentResult = operations.addSubtract(calc_data: calc_data)
        
        // Convert the calculation result to String
        let string_result = String(currentResult)
        
        // Return the result
        return(string_result)
    }
}
