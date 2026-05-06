//
//  FSMActionButton.swift
//  StampCat
//
//  Created by Anthony Stanners on 22/09/2023.
//

import SwiftUI

struct Confirm: View {
    @State private var isShowingDialog = false
    var title: String
    var body: some View {
        Button("Empty Trash") {
            isShowingDialog = true
        }
        .confirmationDialog(
            title,
            isPresented: $isShowingDialog
        ) {
            Button("Empty Trash", role: .destructive) {
                // Handle empty trash action.
            }
            Button("Cancel", role: .cancel) {
                isShowingDialog = false
            }
        }
    }
}

struct FSMActionButton: View {
    
    var stepNo: String
    var buttonText: String
    var buttonAction: ()->Void 
    var buttonIsEnabled: Bool
    var undoIsDisplayed: Bool
    var undoAction: ()->Void
    
    @State private var isShowingConfirmationDialog = false
    
    var body: some View {
        
        HStack {
            Text( stepNo )
                .font( .system(size: 26 ) )
                .if( gViewCheck ) { view in view.border( .blue )}
            
            Button(
                action: {
                    NSCursor.operationNotAllowed.push()
                    buttonAction()
                    NSCursor.pop()
                },
                label: {
                    HStack {
                        Text(buttonText)

                        Spacer()
                    } .frame(width:170 )
                        
                }
            ) .buttonStyle(.borderedProminent)
              .disabled( !buttonIsEnabled )
              .help(buttonText)

              .if( gViewCheck ) { view in view.border( .red )}
            
            Spacer()
            
            if undoIsDisplayed {
                Button(
                    action: {
                        isShowingConfirmationDialog = true
                    }, 
                    label: { Text("Undo")
                        .foregroundColor( .red )}
                ) .confirmationDialog (
                        "This will erase all work after this point.",
                        isPresented: $isShowingConfirmationDialog
                    ) {
                        Button("Continue Undo", role: .destructive) {
                            NSCursor.operationNotAllowed.push()
                            undoAction()
                            NSCursor.pop()
                           }
                        Button("Cancel", role: .cancel) {
                            isShowingConfirmationDialog = false
                        }
                    }.frame(width: 50 )
                     .buttonStyle(.bordered )
                     .padding( [.trailing], 5)
            }
        } .if( gViewCheck ) { view in view.border( .cyan )}
    }
}


