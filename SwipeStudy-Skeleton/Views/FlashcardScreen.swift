//
// FlashcardScreen.swift : SwipeStudy-Skeleton
//
// Copyright © 2026 Auburn University.
// All Rights Reserved.


import SwiftUI

struct FlashcardScreen: View {
    @State var flashCards = sampleFlashcards
    @State var currentIndex = 0
    @State var gotItCount = 0
    @State var reviewCount = 0
    @State var favoriteCount = 0
    @State var isComplete = false
    
    var currentCard: Flashcard {
        flashCards[currentIndex]
    }
    
    var isLastCard: Bool {
        currentIndex == flashCards.count - 1
    }
    
    func goToNextCard() {
        if isLastCard {
            isComplete = true
            return
        }
        
        currentIndex += 1
    }
    
    func markGotIt() {
        gotItCount += 1
        goToNextCard()
    }
    
    func markReview() {
        reviewCount += 1
        goToNextCard()
    }
    
    func toggleFavorite() {
        flashCards[currentIndex].isFavorite.toggle()
        
        if flashCards[currentIndex].isFavorite {
            favoriteCount += 1
        } else {
            favoriteCount -= 1
        }
    }
    
    func restartSession() {
        currentIndex = 0
        gotItCount = 0
        reviewCount = 0
        favoriteCount = 0
        isComplete = false
        
        for index in flashCards.indices {
            flashCards[index].isFavorite = false
        }
    }
    
    var body: some View {
        ZStack {
            Color.white
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                StatsHeaderView(
                    currentIndex: currentIndex,
                    totalCards: flashCards.count,
                    gotItCount: gotItCount,
                    reviewCount: reviewCount,
                    favoriteCount: favoriteCount)
            }
            .padding(18)
        }
    }
}

#Preview {
    FlashcardScreen()
}
