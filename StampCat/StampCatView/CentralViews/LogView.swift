//
//  LogView.swift
//  StampCat
//
//  Created by Anthony Stanners on 30/07/2023.
//

import AppKit
import SwiftUI

extension Array where Element == LogEntry {
    @MainActor
    func copyEntries(withIDs selection: Set<LogEntry.ID>, to pasteboard: NSPasteboard) {
        // Traverse the log in display order. Identical messages can have different IDs.
        let messages = compactMap { selection.contains($0.id) ? $0.entry : nil }
        guard !messages.isEmpty else { return }
        pasteboard.clearContents()
        pasteboard.setString(messages.joined(separator: "\n"), forType: .string)
    }
}

struct LogView: View {
    @EnvironmentObject private var alerts: GlobalAlert
    @State private var selection: Set<LogEntry.ID> = []
    @FocusState private var logFocused: Bool

    var body: some View {
        VStack(spacing: 0) {
            List(alerts.alertLog, selection: $selection) { row in
                Text(verbatim: row.entry)
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .contentShape(Rectangle())
            }
            .listStyle(.plain)
            // TODO: When Sonoma installed
            //.scrollPosition(initialAnchor: .bottom)
            .contextMenu(forSelectionType: LogEntry.ID.self) { targets in
                if !targets.isEmpty {
                    Button("Copy") {
                        alerts.alertLog.copyEntries(withIDs: targets, to: .general)
                    }
                }
            }
            .focused($logFocused)
            .onCommand(#selector(NSText.selectAll(_:)), perform: selectAll)
            .onCommand(#selector(NSText.copy(_:)), perform: copySelection)

            Divider()
            HStack {
                Text("\(selection.count) selected")
                    .foregroundStyle(.secondary)
                Spacer()
                Button("Select All", action: selectAll)
                    .disabled(alerts.alertLog.isEmpty)
                Button("Copy", action: copySelection)
                    .disabled(selection.isEmpty)
            }
            .font(.caption)
            .controlSize(.small)
            .padding(6)
        }
        .border(Color(nsColor: .separatorColor))
    }

    private func selectAll() {
        selection = Set(alerts.alertLog.map(\.id))
        logFocused = true
    }

    private func copySelection() {
        alerts.alertLog.copyEntries(withIDs: selection, to: .general)
    }
}
