//
//  FieldPickerSample.swift
//  StampCat
//
//  Created by Anthony Stanners on 30/04/2023.
//

import Foundation
import SwiftUI

struct fieldPickerSample: View {
    
    @Environment(\.dismiss) var dismiss

    @State var sendReadReceipts: Bool = false
    @State var playNotificationSounds: Bool = false
    @State var notifyMeAbout: NotifyMeAboutType = .mentions
    @State var profileImageSize: ProfileImageSize = .small
    
    enum NotifyMeAboutType {
        case mentions
        case anything
        case directMessages
    }
    enum ProfileImageSize {
        case large
        case medium
        case small
    }

    var body: some View {
        Spacer()
        HStack {
            Spacer()
            Form {
                Picker("Notify Me About:", selection: $notifyMeAbout) {
                    Text("Directxxx Messages").tag(NotifyMeAboutType.directMessages)
                    Text("Mentions").tag(NotifyMeAboutType.mentions)
                    Text("Anything").tag(NotifyMeAboutType.anything)
                }
                Toggle("Play notification sounds", isOn: $playNotificationSounds)
                Toggle("Send read receipts", isOn: $sendReadReceipts)

                Picker("Profile Image Size:", selection: $profileImageSize) {
                    Text("Large").tag(ProfileImageSize.large)
                    Text("Medium").tag(ProfileImageSize.medium)
                    Text("Small").tag(ProfileImageSize.small)
                }
                .pickerStyle(.inline)

                Button("Exit") { dismiss() }
            }
            Spacer()
        }
        Spacer()
    }
}
