//
//  GolfScoreCounterTests.swift
//  GolfScoreCounterTests
//
//  Created by 伊藤孝志 on 2026/12/06.
//

import Testing
@testable import GolfScoreCounter

struct GolfScoreCounterTests {

    @Test func addStrokeAddsOne() {
        let vm = RoundViewModel()
        vm.addStroke()

        #expect(vm.holes[0].strokes == 1)
    }

    @Test func nextHoleMovesToNextHole() {
        let vm = RoundViewModel()
        vm.nextHole()

        #expect(vm.currentHoleIndex == 1)
    }
    
    @Test func roundFinishesAtLastHole() {
        let vm = RoundViewModel()
        vm.currentHoleIndex = vm.holes.endIndex
        vm.nextHole()

        #expect(vm.isRoundFinished)
    }
    
    @Test func resetRoundResetsState() {
        let vm = RoundViewModel()
        vm.addStroke()
        vm.nextHole()
        vm.resetRound()

        #expect(vm.currentHoleIndex == 0)
        #expect(vm.holes[0].strokes == 0)
        #expect(vm.isRoundFinished == false)
    }
}
