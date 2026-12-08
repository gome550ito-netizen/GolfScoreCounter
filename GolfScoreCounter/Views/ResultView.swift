//
//  ResultView.swift
//  GolfScoreCounter
//
//  Created by 伊藤孝志 on 2026/12/06.
//
import SwiftUI

struct ResultView: View {

    @ObservedObject var vm: RoundViewModel

    var body: some View {

        NavigationStack {

            List(vm.playedHoles) { hole in

                HStack {

                    Text("\(hole.number)H")

                    Spacer()

                    Text("PAR\(hole.par)")

                    Spacer()

                    Text("\(hole.strokes)打")

                    Spacer()

                    Text(
                        hole.scoreDiff >= 0
                        ? "+\(hole.scoreDiff)"
                        : "\(hole.scoreDiff)"
                    )
                }
            }

            .navigationTitle("Result")
        }

        VStack {
            Text("PAR合計: \(vm.totalPar)")
                .font(.title2)

            Text("打数合計: \(vm.totalStrokes)")
                .font(.title2)

            Text("Total \(vm.totalDiff >= 0 ? "+" : "")\(vm.totalDiff)")
                .font(.largeTitle)
            
            Button("ラウンドリセット") {
                vm.resetRound()
            }
            .buttonStyle(.borderedProminent)
        }
    }
}
