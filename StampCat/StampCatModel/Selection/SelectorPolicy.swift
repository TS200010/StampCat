//
//  SelectionCritriaPolicy.swift
//  StampCat
//
//  Created by Anthony Stanners on 24/08/2023.
//

import Foundation

extension [ EnumAccessibleFieldID ] {
    
    func getAsList() -> String {
        
        var strWIP = ""
        for c in self {
            strWIP += c.description + "\n"
        }
        return strWIP
        
    }
}


/// A Type that represents a Stamp Selection Criteria Policy.
///
/// Three criteria are encapsulated in a Stamp Selection Criteria Policy.
/// (1) The "Depth" of selection  as specified by  ``StampSelectorDepth``
/// (2) The "Type" of selection  such as "fewest tests" or "fastest" as specified by  ``StampSelectorType``
/// (3) Whether we are selecting between Mint or Used stamps
///
/// ``StampSelectorDepth`` and ``StampSelectorType`` are independent of each other.
@Observable
class SelectorPolicy: SCListRecord, Codable {
    
    var depth: StampSelectorDepth = .unset { didSet {
        
        _processDidSet()
    }}
    
    var mintUsed: StampSelectorMintUsed = .unset { didSet {
        
        _processDidSet()
    }}
    
    // Used by the UI to show which fields are selected
    var selectedFields: [ Bool ] = [] { didSet {
        
        if selectedFields.count == 0 { return }
        customFields = []
        for i in 0...selectedFields.count-1 {
            if selectedFields[ i ] {
                customFields.append( possibleFields[i] )
            }
        }
    }}
    
    var fieldsAsString: String { get {
        var sWIP: String = ""
        for field in customFields {
            sWIP += field.description + " "
        }
        return sWIP
    }}
    
    var name: String = gUnset
    
    @ObservationIgnored
    var customFields: [ EnumAccessibleFieldID ] = []
    
    @ObservationIgnored
    var possibleFields: [ EnumAccessibleFieldID ] = []
    
    @ObservationIgnored
    var description: String = gUnset
    
    // TODO: This is not enforced by this class - just by the UI / FSM
    // TODO: ... will need to add a lot of code though to do it!
    @ObservationIgnored
    var isLocked: Bool = false
    
    
    private func _processDidSet() {
        
        switch mintUsed {
            
        case .unset:
            possibleFields = []
            
        case .mint:
            possibleFields = EnumAccessibleFieldID.possibleStampSelectorFieldsMint
            
        case .used:
            possibleFields = EnumAccessibleFieldID.possibleStampSelectorFieldsUsed
        }
        
        switch depth {
            
        case .unset:
            selectedFields = []
            
        case .minimumDepth:
            selectedFields = possibleFields.map { EnumAccessibleFieldID.minimalFieldsDepth.contains ( $0 ) }
            
        case .averageDepth:
            selectedFields = possibleFields.map { EnumAccessibleFieldID.averageFieldsDepth.contains ( $0 ) }
            
        case .comprehensiveDepth:
            selectedFields = possibleFields.map { EnumAccessibleFieldID.comprehensiveFieldsDepth.contains ( $0 ) }
            
        case .maximumDepth:
            selectedFields = possibleFields.map { EnumAccessibleFieldID.maximumFieldsDepth.contains ( $0 ) }
            
        case .customDepth:
            selectedFields = possibleFields.map { customFields.contains ( $0 ) }
        }
    }
    
    func reset(){
        
        self.name = gUnset
        self.depth = .averageDepth
        self.mintUsed = .mint
        self.isLocked = false
//        self.customFields = []
//        self.possibleFields = []
        self.description = gUnset
    }
    

    init( ){
        
        reset()
    }
    

    init( name: String, depth: StampSelectorDepth, mintUsed: StampSelectorMintUsed ) {
        
        reset()
        self.name = name
        self.depth = depth
        self.mintUsed = mintUsed
    }
    
    
    func isValid() -> Bool {
        
        name != "UnSet"
        && depth != .unset
        && mintUsed != .unset
    }
    
    
    // MARK: --- Codable support for ObservableObject
    // FIXME: Need to add proper coding for this type as ObservableObject needs this adding manually
    // https://www.hackingwithswift.com/books/ios-swiftui/encoding-an-observableobject-class
//    enum CodingKeys: CodingKey {
//        case dummy
//    }
//    var dummy: Int = 0
//    func encode(to encoder: Encoder) throws {
//        var container = encoder.container(keyedBy: CodingKeys.self)
//        try container.encode(dummy, forKey: .dummy)
//        // More encoding here
//    }
//    required init(from decoder: Decoder) throws {
//        let container = try decoder.container(keyedBy: CodingKeys.self)
//        dummy = try container.decode(Int.self, forKey: .dummy)
//        // Replace with proper decoding below
//        
//    }
    
    func restoreFrom( _ copy: SelectorPolicy ) -> Void {
        
//        assert( self.id == copy.id )
        self.name = copy.name
        self.isLocked = copy.isLocked
        self.id = copy.id
        self.depth = copy.depth
        self.mintUsed = copy.mintUsed
        self.customFields = copy.customFields
        self.possibleFields = copy.possibleFields
        self.selectedFields = copy.selectedFields
    }
    
    func fieldsToConsider() -> [ EnumAccessibleFieldID ] {
        
        switch mintUsed {
            
        case .unset:
            return []
            
        case .mint:
            switch depth {
                
            case .unset:
                return []
            case .minimumDepth:
                return EnumAccessibleFieldID.minimumFieldsDepthMint
                
            case .averageDepth:
                return EnumAccessibleFieldID.averageFieldsDepthMint
                
            case .comprehensiveDepth:
                return EnumAccessibleFieldID.comprehensiveFieldsDepthMint
                
            case .maximumDepth:
                return EnumAccessibleFieldID.maximumFieldsDepthMint
                
            case .customDepth:
                return customFields
            }
            
        case .used:
            switch depth {
                
            case .unset:
                return[]
            case .minimumDepth:
                return EnumAccessibleFieldID.minimumFieldsDepthUsed
                
            case .averageDepth:
                return EnumAccessibleFieldID.averageFieldsDepthUsed
                
            case .comprehensiveDepth:
                return EnumAccessibleFieldID.comprehensiveFieldsDepthUsed
                
            case .maximumDepth:
                return EnumAccessibleFieldID.maximumFieldsDepthUsed
                
            case .customDepth:
                return customFields
            }
        }
    }
    

    
    // MARK: --- Equatable Conformance
    
    static func == (lhs: SelectorPolicy, rhs: SelectorPolicy) -> Bool {
        
        return  lhs === rhs
    }
    
    
    // MARK: --- Identifiable conformance
    
    @ObservationIgnored
    var id = UUID()
    
}
