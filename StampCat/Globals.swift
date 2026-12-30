//
//  Globals.swift
//  StampCat
//
//  Created by Anthony Stanners on 03/04/2023.
//

import Foundation
import SwiftUI

// MARK: GLOBAL VARIABLES

// #if DEBUG
var gDumpRepos = false
var gIgnoreCanUseXXX = false
var gPrintAlertsToConsole = true
// #endif

var gViewCheck = false

var gRunningTests = false // Needs to be in live build for SemEntryChecks to work

let gUnset = "Unset"

let gNoURL = "\\NoUrl"

let gNothingToShow = "Nothing to show"

let gInspectorMaxWidth: CGFloat = 350
let gNavigatorMaxWidth: CGFloat = 350

// TODO: Build this into a feature to select fields to process
var gIncludeEdgePerfs = true  // Needs to be TRUE for Production Builds

// MARK: --- GLOBAL ALERT MANAGEMENT

enum alertTypes: String {
    
    case information = "Information"
    
    case error = "Error"
    
    case verbose = "Verbose Information"
    
    case fatalError = "Fatal Error"
}

func getTime() -> String {
    
    let formatter = DateFormatter()
    formatter.timeStyle = .medium
    let dateString = formatter.string(from: Date())
    return dateString
}

struct LogEntry: Identifiable {
    
    var id = UUID()
    
    var entry: String
}


class GlobalAlert: ObservableObject{
    
    @Published var isFatalAlert: Bool = false
    
    private var isErrorAlert: Bool = false
    @Published var showImportErrors = false
    private var errorCount = 0

    // The toolbar consumes isErrorAlert independently of the import.
    func reportingImportErrors(_ operation: () -> Void) {
        let initialCount = errorCount
        operation()
        showImportErrors = errorCount > initialCount && !isFatalAlert
    }
    
    @Published var alertLog: [LogEntry] = []
    
    @Published var logChanged: Bool = false
    
    private(set) var fatalMessage = ""
    
    static var fatalErrorCount = 0
    
    init(){
    }
    
    
    init( alert: String ){
        reset()
    }
    
    func asString()->String{
        
        var s: String = ""
        let nRecs = alertLog.count
        for i in 0...nRecs-1 {
            s += alertLog[i].entry
        }
        return s
    }

    
    func publish(alert: String, type: alertTypes){
        
        if gPrintAlertsToConsole {
            print( alert )
        }
        let entry = LogEntry( entry: /*getTime() + " " +*/ alert )
        self.alertLog.append( entry )
        self.logChanged = true
        if type == .fatalError {
            GlobalAlert.fatalErrorCount += 1
            // Import may log more entries before SwiftUI presents the first error.
            if !isFatalAlert {
                fatalMessage = alert
                isFatalAlert = true
            }
            if GlobalAlert.fatalErrorCount == 10 {
//                exit(0)
            }
        }
        if type == .error {
            errorCount += 1
            self.isErrorAlert = true
        }
    }
    
    
    func consumeErrorAlert() -> Bool {
        
        if isErrorAlert {
            isErrorAlert = false
            return true
        }
        return false
    }
    
    
    func reset(){
        
        fatalMessage = ""
        self.isFatalAlert = false
        self.logChanged = false
    }

}


struct IsAlertKey: EnvironmentKey{
    
    static let defaultValue: Bool = false
}


extension EnvironmentValues {
    
    var isAlert: Bool {
        get {
            return self[IsAlertKey.self]
        }
        set {
            self[IsAlertKey.self] = newValue
        }
    }
}


//var gGlobalAlert = GlobalAlert(alert: "")

