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
                    favoriteCount: favoriteCount
                )
                
                Text("Tap to flip and see the answer. Swipe right for Got It. Swipe left for Review. Long press to Favorite.")
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(.gray)
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
                
                if isComplete {
                    
                } else {
                    FlashcardView(
                        card: currentCard,
                        onSwipeRight: markGotIt,
                        onSwipeLeft: markReview,
                        onFavorite: toggleFavorite
                    )
                    .id(currentCard.id) // this tells swiftUI that each flashcard should be treated as a separate view
                    .transition(.scale.combined(with: .opacity))
                }
                
                Button {
                    restartSession()
                } label: {
                    Text("Reset Session")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 15)
                        .background(.blue)
                        .clipShape(RoundedRectangle(cornerRadius: 18))
                }
            }
            .padding(18)
        }
        .animation(.easeOut(duration: 0.22), value: isComplete)
        .animation(.easeOut(duration: 0.22), value: currentIndex)
    }
}

#Preview {
    FlashcardScreen()
}
