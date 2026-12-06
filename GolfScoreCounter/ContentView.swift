//
//  ContentView.swift
//  GolfScoreCounter
//
//  Created by 伊藤孝志 on 2026/12/06.
//
import SwiftUI

struct ContentView: View {

    @StateObject private var vm = RoundViewModel()

    var body: some View {

        if vm.isRoundFinished {
            ResultView(vm: vm)
        } else {
            HoleView(vm: vm)
        }
    }
}
