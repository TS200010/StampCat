//
//  SubSourceStore.swift
//  StampCat
//
//  Created by Anthony Stanners on 06/06/2023.
//

import Foundation

struct SubSourceStore: Equatable, CustomStringConvertible, Codable {

    private var subSources: [[SourceRecord?]]

    // An unset layout contains no records. Creating a SourceRecord here would
    // recursively initialise its own SubSourceStore.
    init() {
        subSources = []
    }

    var philatelicSignature: Self {
        var copy = self
        copy.subSources = subSources.map { row in row.map { $0?.philatelicSignature } }
        return copy
    }

    var rows: Int { subSources.count }
    var columns: Int { subSources.first?.count ?? 0 }

    var description: String {
        if !isSet() { return gUnset }
        if isOneByOne() { return "Single Stamp" }
        return "\(columns) x \(rows) Block"
    }

    // All coordinates in this store are zero-based. The compiler converts
    // the DSL's one-based ROW and COLUMN values at its boundary.
    private func _inRange(row: Int, column: Int) -> Bool {
        return subSources.indices.contains(row) &&
               subSources[row].indices.contains(column)
    }

    mutating func createSourceLayout(rows: Int, columns: Int) throws {
        guard rows > 0 && columns > 0 else {
            throw CompilerError.SourceLayoutError("Rows and columns must be positive.")
        }
        // nil reserves a position without constructing another SourceRecord.
        subSources = Array(repeating: Array(repeating: nil, count: columns), count: rows)
    }

    mutating func addIdenticalSubSources(subSource: SourceRecord) throws {
        guard isSet() else {
            throw CompilerError.SourceLayoutError("Source layout is unset.")
        }
        for row in subSources.indices {
            for column in subSources[row].indices {
                subSources[row][column] = subSource
            }
        }
    }

    /// Populate unspecified positions without replacing explicitly defined subsources.
    mutating func fillMissingSubSources(with defaultSubSource: SourceRecord) throws {
        guard isSet() else {
            throw CompilerError.SourceLayoutError("Source layout is unset.")
        }
        for row in subSources.indices {
            for column in subSources[row].indices where subSources[row][column] == nil {
                subSources[row][column] = defaultSubSource
            }
        }
    }

    mutating func addSubSource(subSource: SourceRecord, row: Int, column: Int) throws {
        guard _inRange(row: row, column: column) else {
            throw CompilerError.SourceLayoutError("Subsource coordinates out of range (zero-based row: \(row), column: \(column)).")
        }
        // Repeated definitions may legitimately replace an existing position.
        subSources[row][column] = subSource
    }

    func getSubSource(row: Int, column: Int) -> SourceRecord? {
        guard _inRange(row: row, column: column) else { return nil }
        return subSources[row][column]
    }

    func getSubSourceRecords() -> [SourceRecord] {
        // Keep empty positions as placeholder records for display, in row order.
        // An unset layout produces an empty list.
        return subSources.flatMap { row in row.map { $0 ?? SourceRecord() } }
    }

    func isOneByOne() -> Bool {
        return rows == 1 && columns == 1
    }

    func isSet() -> Bool {
        return rows > 0 && columns > 0 &&
               subSources.allSatisfy { $0.count == columns }
    }
}
