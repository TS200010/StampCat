//
//  DiscriminatorPolicy.swift
//  StampCat
//
//  Created by Anthony Stanners on 07/12/2023.
//

import Foundation


/// A Type that represents a Discriminator Policy.
///
/// The "Type" of selection  such as "fewest tests" or "fastest" as specified by  ``DiscriminatorType``
@Observable
class DiscriminatorPolicy: SCListRecord, Codable {
    
    var type: DiscriminatorType = .unset
    
    @ObservationIgnored
    var name: String = gUnset
    
    @ObservationIgnored
    var description: String = ""
    
    // TODO: This is not enforced by this class - just by the UI / FSM
    // TODO: ... will need to add a lot of code though to do it!
    @ObservationIgnored
    var isLocked: Bool = false

    init( ){
        
        self.type = .runDefaultTests
        self.name = "Default Discriminator Policy"
    }
    
    init( name: String, type: DiscriminatorType ) {
        
        self.name = name
        self.type = type
    }
    
    
    func restoreFrom( _ copy: DiscriminatorPolicy ) -> Void {
        
        self.name = copy.name
        self.isLocked = copy.isLocked
        self.id = copy.id
        self.type = copy.type
    }
    
    func isValid() -> Bool {
        
        name != "UnSet"
        && type != .unset
    }
    
    // MARK: --- Equatable Conformance
    
    static func == (lhs: DiscriminatorPolicy, rhs: DiscriminatorPolicy) -> Bool {
        
        return  lhs === rhs
    }
    
    
    // MARK: --- Identifiable conformance
    
    // @ObservationIgnored
    var id = UUID()
    
    // Codable support together with @Observable
    // ... This is not fixing the warning
    enum CodingKeys: String, CodingKey {
        case _type = "type"
        case _id = "id"
 
    }
    
}

