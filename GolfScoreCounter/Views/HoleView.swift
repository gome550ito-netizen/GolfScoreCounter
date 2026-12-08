//
//  HoleView.swift
//  GolfScoreCounter
//
//  Created by 伊藤孝志 on 2026/12/06.
//
import SwiftUI

struct HoleView: View {

    @ObservedObject var vm: RoundViewModel

    @State private var showFinishAlert = false
    
    var body: some View {

        VStack(spacing: 24) {

            Text("\(vm.currentHole.number)番ホール")
                .font(.largeTitle)

            Text("PAR \(vm.currentHole.par)")
                .font(.title)

            Text("現在打数 \(vm.currentHole.strokes)")
                .font(.title)

            Button("+1打") {
                vm.addStroke()
            }
            .font(.largeTitle)
            .frame(width: 250, height: 70)
            .buttonStyle(.borderedProminent)
            
            Button("-1打") {
                vm.subStroke()
            }
            .font(.largeTitle)
            .frame(width: 250, height: 70)
            .buttonStyle(.borderedProminent)

            HStack(spacing: 20) {
                Button("前のホール") {
                    vm.prevHole()
                }
                .font(.title2)
                .frame(width: 250, height: 70)
                .buttonStyle(.borderedProminent)
                .disabled(vm.currentHoleIndex == 0)
                
                Button(vm.currentHoleIndex == vm.holes.count - 1 ? "ラウンド終了" : "次のホール") {
                    vm.nextHole()
                }
                .font(.title2)
                .frame(width: 250, height: 70)
                .buttonStyle(.borderedProminent)
            }
            
            Button("ラウンド終了") {
                showFinishAlert = true
            }
            .font(.title2)
            .frame(width: 250, height: 70)
            .buttonStyle(.borderedProminent)
            .tint(.red)
            .alert("ラウンドを終了しますか？",
                   isPresented: $showFinishAlert) {
                Button("終了する") {
                    vm.finishRound()
                }
                Button("キャンセル", role: .cancel) {
                }
            } message: {
                Text("未プレーのホールがあっても結果画面へ移動します。")
            }
        }
        .padding()
    }
}
