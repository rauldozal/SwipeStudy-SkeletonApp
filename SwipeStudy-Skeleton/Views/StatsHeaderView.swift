//
// StatsHeaderView.swift : SwipeStudy-Skeleton
//
// Copyright © 2026 Auburn University.
// All Rights Reserved.


import SwiftUI

struct StatsHeaderView: View {
    let currentIndex: Int
    let totalCards: Int
    let gotItCount: Int
    let reviewCount: Int
    let favoriteCount: Int
    
    var body: some View {
        VStack (alignment: .leading, spacing: 14) {
            Text("SwipeStudy")
                .font(.system(size: 38, weight: .bold))
                .foregroundStyle(.black)
            
            Text("Card \(currentIndex + 1) of \(totalCards)")
                .font(.system(size: 17, weight: .bold))
                .foregroundStyle(.black)
            
            HStack(spacing: 10) {
                StatBoxView(label: "Got It", value: gotItCount)
                StatBoxView(label: "Review", value: reviewCount)
                StatBoxView(label: "Favorites", value: favoriteCount)
            }
        }
    }
}

struct StatBoxView: View {
    let label : String
    let value: Int
    
    var body: some View {
        VStack(spacing: 4) {
            Text(label.uppercased())
                .font(.system(size: 11))
                .foregroundStyle(.white)
            
            Text("\(value)")
                .font(.system(size: 24, weight: .bold))
                .foregroundStyle(.white)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(Color(red: 0.18, green: 0.18, blue: 0.23))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

#Preview {
    StatsHeaderView(currentIndex: 1, totalCards: 10, gotItCount: 0, reviewCount: 0, favoriteCount: 0)
}
