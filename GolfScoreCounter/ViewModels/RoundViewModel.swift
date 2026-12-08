//
//  RoundViewModel.swift
//  GolfScoreCounter
//
//  Created by 伊藤孝志 on 2026/12/06.
//
import Foundation
import Combine

class RoundViewModel: ObservableObject {

    @Published var holes: [Hole]
    @Published var currentHoleIndex = 0
    @Published var isRoundFinished = false

    init() {
        holes = (1...12).map {
            Hole(number: $0, par: 3)
        }
    }

    var currentHole: Hole {
        holes[currentHoleIndex]
    }

    func addStroke() {
        holes[currentHoleIndex].strokes += 1
    }

    func subStroke() {
        holes[currentHoleIndex].strokes = max(0, holes[currentHoleIndex].strokes - 1)
    }

    func prevHole() {
        currentHoleIndex = max(0, currentHoleIndex - 1)
    }

    func nextHole() {
        if currentHoleIndex < holes.count - 1 {
            currentHoleIndex += 1
        } else {
            isRoundFinished = true
        }
    }

    func finishRound() {
        isRoundFinished = true
    }
    
    func resetRound() {
        holes = holes.map {
            Hole(number: $0.number, par: $0.par)
        }
        currentHoleIndex = 0
        isRoundFinished = false
    }
    
    var playedHoles: [Hole] {
        holes.filter { $0.strokes > 0 }
    }
    
    var totalPar: Int {
        playedHoles.reduce(0) { $0 + $1.par }
    }

    var totalStrokes: Int {
        playedHoles.reduce(0) { $0 + $1.strokes }
    }

    var totalDiff: Int {
        totalStrokes - totalPar
    }
}
