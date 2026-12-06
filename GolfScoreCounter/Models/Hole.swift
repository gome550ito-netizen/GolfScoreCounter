//
//  Hole.swift
//  GolfScoreCounter
//
//  Created by 伊藤孝志 on 2026/12/06.
//
import Foundation

struct Hole: Identifiable {
    let id = UUID()

    let number: Int
    let par: Int
    var strokes: Int = 0

    var scoreDiff: Int {
        strokes - par
    }
}
