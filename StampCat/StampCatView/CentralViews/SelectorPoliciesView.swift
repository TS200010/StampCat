//
//  StampSelectorView.swift
//  StampCat
//
//  Created by Anthony Stanners on 04/12/2023.
//

import SwiftUI

struct SelectorPoliciesView: View {
    
    @Environment(SelectorPolicyStore.self)  var selectorPolicyStore
    
    @State var selectedItem: SelectorPolicy.ID?
    
    var body: some View {
        
        VStack ( alignment: .leading ) {
            List( selectorPolicyStore.records, id: \.id, selection: $selectedItem  ){ policy in
                    SelectorPoliciesViewRow(policy: policy)
            }
        }
    }
}


struct SelectorPoliciesViewRow: View {
    
    var policy: SelectorPolicy
    
    var body: some View {
        VStack (alignment: .leading) {
            Text("Selector Policy Name: \t" + policy.name)
            Text("Depth:               \t\t" + policy.depth.description)
            Text("Mint / Used:         \t\t" + policy.mintUsed.description)
//            Text("Fields:              \t\t" + policy.fieldsAsString)
        }
    }
}

