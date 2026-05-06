//
//  Borders.swift
//  StampCat
//
//  Created by Anthony Stanners on 30/10/2023.
//

import Foundation
import SwiftUI

struct BottomBorder: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        return path
    }
}

extension View {
    func bottomBorder() -> some View {
        overlay( BottomBorder().stroke( Color( nsColor: .separatorColor ), lineWidth: 1) )
    }
}

struct RightBorder: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        return path
    }
}

extension View {
    func rightBorder() -> some View {
        overlay( RightBorder().stroke( Color( nsColor: .separatorColor ), lineWidth: 1) )
    }
}

struct TopBorder: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.minX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        return path
    }
}

extension View {
    func topBorder() -> some View {
        overlay( LeftBorder().stroke( Color( nsColor: .separatorColor ), lineWidth: 1) )
    }
}

struct LeftBorder: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.minX+1, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.minX+1, y: rect.maxY))
        return path
    }
}

extension View {
    func leftBorder() -> some View {
        overlay( LeftBorder().stroke( Color( nsColor: .separatorColor ), lineWidth: 1) )
    }
}
