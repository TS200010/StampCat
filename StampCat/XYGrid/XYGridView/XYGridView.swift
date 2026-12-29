//
//  XYGridView.swift
//
//  Created by Anthony Stanners on 20/05/2023.
//

import SwiftUI

struct XYGridView<Content: XYGridPresentableProtocol & Observation.Observable>: View {
    let xyGridContent: Content
    let selection: GridSelection
    var onSelect: () -> Void = {}
    var expansion: ((Int) -> (() -> Void)?)? = nil

    @State private var rowColState = RowColState()
    @State private var detail: GridRowID?
    @FocusState private var gridFocused: Bool

    private func select(_ id: GridRowID) {
        selection.selected = id
        rowColState.rowWasSelected()
        gridFocused = true
        onSelect()
    }

    private func header(_ count: Int) -> some View {
        HStack(spacing: 0) {
            ForEach(0..<count, id: \.self) { column in
                let name = xyGridContent.fieldsSelectionData.getField(atIndex: column).description
                let arrow = rowColState.isAscending(col: column) ? "▲" : "▼"
                let prefix = rowColState.colIsSortedCol(col: column)
                    ? "\(arrow)\(rowColState.sortColumn(col: column)) " : ""
                XYGridTitleCell(xyGridContent: xyGridContent, text: prefix + name,
                                colNum: column, rowColState: $rowColState)
            }
        }
    }

    var body: some View {
        let rows = xyGridContent.recordsCollection.gridRowIDs
        let columns = xyGridContent.fieldsSelectionData.selectedFields.count
        Group {
            if rows.isEmpty || columns == 0 {
                Text(gNothingToShow)
            } else {
                ScrollView(.horizontal) {
                    VStack(alignment: .leading, spacing: 0) {
                        header(columns)
                        ScrollViewReader { proxy in
                            ScrollView(.vertical) {
                                VStack(spacing: 0) {
                                    ForEach(Array(rows.enumerated()), id: \.element) { index, id in
                                        XYGridRow(nCols: columns, xyGridContent: xyGridContent,
                                                  row: index, rowColData: $rowColState,
                                                  selected: selection.selected == id,
                                                  tapAction: { select(id) },
                                                  showDetail: { detail = id },
                                                  expansion: expansion)
                                            .id(id)
                                    }
                                }
                                // Keep one focus target throughout a held key, including repeats.
                                .focusable()
                                .focusEffectDisabled()
                                .focused($gridFocused)
                                .onKeyPress(keys: [.downArrow, .upArrow], phases: [.down, .repeat]) { press in
                                    guard let selected = selection.selected,
                                          let index = rows.firstIndex(of: selected) else { return .ignored }
                                    let next = index + (press.key == .downArrow ? 1 : -1)
                                    guard rows.indices.contains(next) else { return .handled }
                                    select(rows[next])
                                    proxy.scrollTo(rows[next])
                                    return .handled
                                }
                            }
                            .onChange(of: rows, initial: true) { _, current in
                                if let target = selection.reconcile(with: current) {
                                    gridFocused = true
                                    proxy.scrollTo(target, anchor: .center)
                                } else {
                                    gridFocused = false
                                }
                            }
                        }
                    }
                }
            }
        }
        .onChange(of: rows, initial: true) { _, current in
            if let detail, !current.contains(detail) { self.detail = nil }
            if current.isEmpty { selection.selected = nil }
        }
        .sheet(item: $detail) { id in
            XYGridRecordDetailSheet(xyGridContent: xyGridContent, recordID: id)
        }
    }
}
