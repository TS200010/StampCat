//
//  DiscriminatorDepth.swift
//  StampCat
//
//  Created by Anthony Stanners on 24/08/2023.
//

import Foundation

/// An enumeration of all the different depths a ``Discriminator`` may have.
///
/// A ``Discriminator`` depth represents its degree of sophistication in discriminating stamps.
///
/// Broadly speaking, more advanced philatelists will discriminate more stamps
/// than novices. Thus a novice may use a basic depth of discrimination whereas a
/// seasoned collector may use a more advanced depth of discrimination.
///
/// The "lower" the ``discriminatorDepth`` the fewer the stamps that can be distinguished.
///
/// ``discriminatorDepth`` and ``discriminatorType`` are independent of each other.
enum StampSelectorDepth: Codable, CustomStringConvertible {
    
    //MARK: --- Public
    
    /// The ``discriiminatorDepth`` is not set.
    case unset
    
    /// The ``Discriminator`` uses a few basic criteria to discriminate a stamp.
    case minimumDepth
    
    /// A ``discriminatorDepth`` that might represent an average collector.
    case averageDepth
    
    /// A ``discriminatorDepth`` that might represent a specialist collector.
    case comprehensiveDepth
    
    /// A ``discriminatorDepth`` that disctiminates the most stamps possible.
    /// This Depth is used when SourceRecords are first converted to Stamps.
    case maximumDepth
    
    /// A ``discriminatorDepth`` that has used a custom set of discrimination critera.
    case customDepth
    
    init(){self = .unset}
    
    var fields: [ EnumAccessibleFieldID ] { get {
        switch self {
            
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
            return []
        }
    }}
    
    // MARK: --- CustomStringConvertible conformance
    
    var description: String { get {
        switch self {
        case .minimumDepth:
            return "Minimal Depth"
        case .averageDepth:
            return "Average Depth"
        case .comprehensiveDepth:
            return "Comprehensive Depth"
        case .customDepth:
            return "Custom Depth"
        case .maximumDepth:
            return "Maximum Depth"
        case .unset:
            return "Unset Depth"
    }}}
    
    // MARK: --- Internal
    // MARK: --- Private
}

