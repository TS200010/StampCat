//
//  AllPerfEdgesStyle.swift
//  StampCat
//
//  Created by Anthony Stanners on 12/06/2023.
//

import Foundation


enum perfEdgesStyle: Equatable, HasMask/*, EnumAccessible, CompactCodeable*/ {
    case unset(String)
    case perfEdges( PerfEdgesStyle )
}

// MARK: *** Initialiser
extension perfEdgesStyle {
    init(){
        self = .unset( gUnset )
    }
}

// MARK: *** CustomStringconvertible conformance
extension perfEdgesStyle {
    var description: String { get {
        switch self {
        case .unset(_):
            return gUnset
        case .perfEdges( let v ):
            return v.description
        }
    }}
}

// MARK: *** CompactCoded conformance (cannot override defaults so protocol not mentioned)
extension perfEdgesStyle {
    var compactCodedValue: UInt64 { get {
        switch self {
        case .unset(_):
            return 0
        case .perfEdges( let v ):
            return v.compactCodedPerfEdgesStyle
        }
    }}
    
    static func reCreateFromCompactCode( val: UInt64 ) -> perfEdgesStyle {
        return .perfEdges( PerfEdgesStyle.reCreateFromCompactCode(val: val) )
    }
}

// Note this struct is used to describe both stamps and sources
struct PerfEdgesStyle: Equatable, CustomStringConvertible, Codable, Hashable {
    
    static let allCut = "ALLCUT"
    
    var left: onePerfEdgeStyle = .unset
    var right: onePerfEdgeStyle = .unset
    var top: onePerfEdgeStyle = .unset
    var bottom: onePerfEdgeStyle = .unset
    var unset: Bool { get { left == .unset || right == .unset || top == .unset || self.bottom == .unset } }

    var compactCodedPerfEdgesStyle: UInt64 { get {
        var y: UInt64 = 0
        let ccLeft = left.getOrdinalValue
        y.setBits(mask: perfLeft.mask, newValue: ccLeft)
        let ccRight = right.getOrdinalValue
        y.setBits(mask: perfRight.mask, newValue: ccRight)
        let ccTop = top.getOrdinalValue
        y.setBits(mask: perfTop.mask, newValue: ccTop)
        let ccBottom = bottom.getOrdinalValue
        y.setBits(mask: perfBottom.mask, newValue: ccBottom)
        return y
    }}
    
    static func reCreateFromCompactCode( val: UInt64 ) -> PerfEdgesStyle {
        var pesWIP = PerfEdgesStyle()
        pesWIP.left   = onePerfEdgeStyle.reCreateFromCompactCode( val: val.getBits( mask: perfLeft.mask ) )
        pesWIP.right  = onePerfEdgeStyle.reCreateFromCompactCode( val: val.getBits( mask: perfRight.mask ) )
        pesWIP.top    = onePerfEdgeStyle.reCreateFromCompactCode( val: val.getBits( mask: perfTop.mask ) )
        pesWIP.bottom = onePerfEdgeStyle.reCreateFromCompactCode( val: val.getBits( mask: perfBottom.mask ) )
        return pesWIP
    }
    
    var description: String { get {
        return left.description + " " + right.description + " " + top.description + " " + bottom.description
        }
    }

    init(){
        top = .unset
        bottom = .unset
        left = .unset
        right = .unset
    }

    init( left: onePerfEdgeStyle, right: onePerfEdgeStyle, top: onePerfEdgeStyle, bottom: onePerfEdgeStyle) {
        self.top = top
        self.bottom = bottom
        self.left = left
        self.right = right
    }
    
    func isSet() -> Bool {
        return !unset
    }
    
    mutating func setFromString( from: String ) -> Void {
        let strs = from.components( separatedBy: " " )
        self.left = onePerfEdgeStyle.createEnum( from: strs[0] )
        self.right = onePerfEdgeStyle.createEnum( from: strs[1] )
        self.top = onePerfEdgeStyle.createEnum( from: strs[2] )
        self.bottom = onePerfEdgeStyle.createEnum( from: strs[3] )
    }
 
    // TODO: Do we use this method? ... We should!
    func isValid() -> Bool {
        let test1 = (top != .unset) || (bottom != .unset) || (left != .unset) || (right != .unset)
        // TODO: Add more validity tests
        //        var test2 =
        return test1
    }
}
