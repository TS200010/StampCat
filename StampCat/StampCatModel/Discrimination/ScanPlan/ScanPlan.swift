//
//  ScanPlan.swift
//  StampCat
//
//  Created by Anthony Stanners on 27/07/2023.
//

import Foundation

public struct ScanPlan {
    
    var plan: [ [ Bool ] ]
    
    var count: Int { get {
        return plan.count
    }}
    
    func isEmpty()->Bool {
        
        return plan.count==0
    }
    
    public static func makeScanPlan( forNItems num: Int, inTotalItems total: Int  ) -> ScanPlan {
        
        var spWIP = ScanPlan(plan: [])
        if num == 0 || num > total {
            return spWIP
        }
        
        // Make a Start bitmap
        var uStart: UInt64 = 1
        for i in 1...num {
            uStart += 2^^(i-1)
        }
        uStart-=1

        // Make an end Bitmap
        var uEnd: UInt64 = uStart
        
        // FIXME: This produced 67108864 as uEnd at lease once!
        uEnd = uEnd << (UInt64(total)-UInt64(num))
        
// MARK: Brute force implementation
        for i in uStart...uEnd {
            if _binaryOnes(num: i) == num {
                spWIP.plan.append( _getSetBits(num: i, numBitsSet: UInt64(num), size: uEnd.minBitWidth() ) )
            }
        }
        
// MARK: Smarter implementation
        // Only create numbers with "num" bits set
        
        // Reverse the bits otherwise we scan backwards
        spWIP.plan.reverse()
        return spWIP
    }
    
    
    private static func _getSetBits( num: UInt64, numBitsSet: UInt64, size: Int ) -> [ Bool ] {
        
        var bWIP: [ Bool ] = []
        if _binaryOnes(num: num) == numBitsSet {
            var zeroOneString = String( num, radix: 2)
            if (size-zeroOneString.count) > 0 {
                for _ in zeroOneString.count...size-1 {
                    zeroOneString.insert("0", at: zeroOneString.startIndex)
                }
            }
            
            bWIP = zeroOneString.compactMap { char in
                char == "0" ? false : char == "1" ? true : nil
            }
        }
        return bWIP
    }
    
    
    private static func _binaryOnes(num: UInt64) -> Int {
        
        var num = num
        var count: Int = 0
        repeat  {
            if num % 2 == 0 { // even numbers
                num /= 2
            } else { // all odd numbers
                num = (num-1)/2
                count += 1
            }
        } while num > 1
        if num == 1 { // when num is 1 at the end
            count += 1
        }
        return count
    }
}

