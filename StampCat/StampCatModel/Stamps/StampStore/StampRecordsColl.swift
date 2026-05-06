//
//  StampRecordsCollection.swift
//  StampCat
//
//  Created by Anthony Stanners on 31/05/2023.
//

import Foundation


@Observable
final class StampRecordsCollection:  Codable, Equatable, EnumAccessibleRecordsCollection, HasDiscriminatorPolicy, HasSelectorPolicy, HasTaxonomy, HasAName {
    
    typealias Record = StampRecord
    
//    var records: [ Record ]
    
    subscript(i: Int) -> StampRecord {
        return records[ i ]
    }

    // MARK: --- Static properties

    private static var _createdStampItemRef = 0
    
    // MARK: --- Static methods
    
    // TODO: Implement this better
    static func createNewStampRef() -> String {
        
        _createdStampItemRef += 1
//        print ( _createdStampItemRef )
        return "S" + String( _createdStampItemRef )
    }
    
    
    // MARK: --- Initialisers
    
    init( name: String ) {
        self.name = name
        let s1 = "Stamp Items Model (\(name)) created."
        StampCatApp.gGlobalAlert.publish( alert: s1, type: .verbose)
    }
    
    // FIXME: THis causes some kind of race condition with GlobalAlert
//    deinit {
//        let s1 = "Stamp Items Model (\(name)) destroyed."
//        StampCatApp.gGlobalAlert.publish( alert: s1, type: .verbose)
//    }
//    
    
    init( stamps: [ StampRecord ] ) {
        
        name = gUnset
        records = stamps
        createdOn = .now
        stampsHaveBeenDiscriminated = false
        selectorPolicy = nil
        taxonomy = nil
        discriminatorPolicy = nil
    }
    
    func isValid()->Bool{
        selectorPolicy != nil
    }
    
    func clone( ) -> StampRecordsCollection {
        
        let stampsWIP = StampRecordsCollection( name: gUnset)
    
        // TODO: Chack that the records are actually copied. they should be as array is a value type
        stampsWIP.records = self.records
        stampsWIP.createdOn = .now
        stampsWIP.stampsHaveBeenDiscriminated = false
        stampsWIP.taxonomy = self.taxonomy
        stampsWIP.selectorPolicy = self.selectorPolicy
        stampsWIP.discriminatorPolicy = self.discriminatorPolicy
        return stampsWIP
    }
    
//    func select(){
//        
//        if let selectorPolicy {
//            let fields = selectorPolicy.fieldsToConsider()
//            for (index, _) in records.enumerated() {
//                for field in EnumAccessibleFieldID.allCases {
//                    if !fields.contains( field ) {
//                        records[index].unsetFieldValueFromEnum( field: field )
//                    }
//                }
//            }
//        }
//    }

    
    // MARK: --- Public Properties
    
    // MARK: --- Public Methods
    
    // MARK: --- Internal properties
    
    // MARK: --- Internal methods
    
    func dump() {
        
        for item in records {
            print( item.getAllFieldValuesAsString() )
        }
    }
    
    
    func reset() -> Void {
        
        records = []
        name = gUnset
        createdOn = .now
        stampsHaveBeenDiscriminated = false
        stampsHaveBeenSelected = false
        taxonomyHasBeenApplied = false
        discriminatorPolicy = DiscriminatorPolicy()
    }
    

//
//    func getStampStoreSummary() -> StampStoreSummary {
//
//        var sWIP = StampRecordsCOllectionSummary()
//        sWIP.stampRecordsCOllectionSummaries.append( _getSummary() )
//        return sWIP
//    }
    
    
    func getStampStoreSummary() -> StampRecordsCollectionSummary {
        
        var sWIP = StampRecordsCollectionSummary()
        sWIP.stampStoreName = name
        sWIP.stampSelectorPolicyName = selectorPolicy?.name ?? gUnset
        sWIP.stampsCount = records.count
        sWIP.taxonomyName = taxonomy?.name ?? gUnset
        sWIP.id = id
        sWIP.dateAndTime = dateTimeAsString
        return sWIP
    }
    
    
    func getAsSummaryList() -> [ String ] {
        
        let sWIP: [ String ] = [ getAsSummaryListRow() ]
        return sWIP
    }
    
    
    func getAsSummaryListRow() -> String {
    
        return self.name + " (" + (discriminatorPolicy?.name ?? "No name") + " )"
    }
    
    
    func addTaxonomyToModel( taxonomy: Taxonomy ) -> Void {
        
        self.taxonomy = taxonomy
    }
    
    
    
    func getForListView() -> [ StampRecordsCollection ] {
    // FIXME: So inefficient ---
        assert( false)
        return [ self ]
    }
    

    // Used in testing. Stamp Items are only created from Sources in the Live application
    // TODO: This is not working
    func addx( record: StampRecord ) -> Void {
        
        return;
//        assert(false)

//
//        if ( _findItem(stamp: record ) ){
//            // Add the currently created stamp as a source for the Stamp already there
//            // TODO:
//                 _addSourceToStamp( stamp: record )
//        // We now seem to have this adding code twice!
//        assert(false)
//        } else {
//                // Add the newly created Stamp as it's a new one
//            records.append( record )
//        }
    }
    
    
    public func getFaceValuesList() -> [ FaceValue ] {
        
        var fvList: [ FaceValue ] = []
        for rec in records {
            let fv = rec.faceValue
            if !fvList.contains( fv ) {
                fvList.append( fv )
            }
        }
        return fvList
    }
    
    
    public func getRecordsForFaceValue( faceValue: FaceValue ) -> [ EnumAccessibleRecord ] {
        
        var recs: [ EnumAccessibleRecord ] = []
        for rec in records {
            if ( rec.faceValue == faceValue ) {
                recs.append( rec )
            }
        }
        return recs
    }
    
    
    public func containsField( field: EnumAccessibleFieldID ) -> Bool {
        
        // TODO: Not so clever to have to create a record to check for every field
        // ... remember has to work if there are no records
        // ... do something with a static?
        let rec = StampRecord()
        return rec.recordContainsField(field: field)
    }
    
    // For testing only
    func add( record: StampRecord ){
       assert(false)
    }
    
    // MARK: --- Private Methods
    // None
    
    
    // MARK: --- HasAName Conformance
    
    var name = gUnset
    
    
    // MARK: --- Hashable Conformance
    
    func hash(into hasher: inout Hasher) {
        hasher.combine( id )
    }
    
    
    // MARK: --- EnumAccessibleRecordsCollection conformance
    
    var records: [ StampRecord ] = []
    
    var id = UUID()
    
    var createdOn: Date = .now

    
    // MARK: --- Equatable conformance
    
    static func == (lhs: StampRecordsCollection, rhs: StampRecordsCollection) -> Bool {
        
        lhs.id == rhs.id
    }
    
    
    // MARK: --- HasSelectorPolicy Conformance (Required vars)
    
    typealias SelectableRecord = StampRecord
    
    var selectorPolicy: SelectorPolicy? = nil
    
    var stampsHaveBeenSelected: Bool = false
    
    
    // MARK: --- HasDiscriminatorPolicy Conformance (Required vars)

    typealias DiscriminatableRecord = StampRecord

    var discriminatorPolicy: DiscriminatorPolicy? = nil
    
    var stampsHaveBeenDiscriminated: Bool = false
    

    // MARK: --- HasTaxonomy Conformance (Required vars)
    
    var taxonomy: Taxonomy? = nil
    
    var taxonomyHasBeenApplied: Bool = false
    
}


