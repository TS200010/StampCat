//
//  FaceValueDecimal.swift
//  StampCat
//
//  Created by Anthony Stanners on 18/04/2023.
//

import Foundation

struct decimalValue: Equatable, Codable, Hashable {
    var pounds: Int = 0
    var pence: Int = 0
    var halfPenny: Bool = false
}

extension decimalValue {
    init( s: String ) /*throws*/ {
        var sIn = s

        var numWIP: Int = 0
        var char: Character = " "
//        var isDigit = {char >= "0" && char <= "9"}

        enum charStates {
            case isDigit
            case isDot
            case isPoundSign
            case isPenceSign
            case isIllegalChar
            case isEndOfInput
        }
        
        enum lpProgressStates {
            case processingL
            case processingP
        }
        
        func assignCharState( ch: Character )->charStates {
            if char >= "0" && char <= "9" { return .isDigit }
            if char == "." { return .isDot }
            if char == "£" { return .isPoundSign }
            if char == "p" { return .isPenceSign }
            return .isIllegalChar
        }
        
        func assignAccumulatedValue() -> Void {
            switch lpState {
            case .processingL:
                pounds = numWIP
                lpState = .processingP
            case .processingP:
                pence = numWIP
            }
            numWIP = 0
        }

        var state: charStates
        // We start assuming that we are processing just pence
        // Only if we find a £ do we revert to processing pounds
        var lpState: lpProgressStates = .processingP

        if sIn=="1/2p" {
            // its a halfpenny so just process it
            halfPenny = true
            return
        }
        repeat {
            if sIn.count == 0{
                char = " "
                state = .isEndOfInput
            } else {
                char = sIn.removeFirst()
                state = assignCharState(ch: char)
            }
            switch state {
            case .isPoundSign:
                lpState = .processingL
                break
            case .isDigit:
                numWIP = numWIP*10 + (Int(String(char)) ?? 0)
                // Check to see if the just remains "1/2p"
                if sIn.starts(with: " 1/2p") {
                    assignAccumulatedValue()
                    halfPenny = true
                    state = .isEndOfInput
                }
            case .isDot:
                pounds = numWIP
                numWIP = 0
                lpState = .processingP
            case .isPenceSign:
                // Whatever we have been accumulating is pence
                pence = numWIP
                lpState = .processingP
            case .isIllegalChar:
                let s1 = "Invalid value at this character: \(char)\(sIn)"
                StampCatApp.gGlobalAlert.publish( alert: s1, type: .error)
            case .isEndOfInput:
                assignAccumulatedValue()
            }
        } while !(state == .isEndOfInput)
    }
}
