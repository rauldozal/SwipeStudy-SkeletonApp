//
//  FlashcardView.swift
//  SwipeStudy-Skeleton
//
//  Created by Raul Dozal on 7/4/26.
//

import SwiftUI

struct FlashcardView: View {
    let card: Flashcard
    let onSwipeRight: () -> Void
    let onSwipeLeft: () -> Void
    let onFavorite: () -> Void
    
    // stores how far the card has moved while the user drags it. Height and width movement
    @State var cardOffset: CGSize = .zero
    // stops the user from tapping or dragging again while the card is leaving the screen
    @State var isAnimatingOut = false
    @State var isAnswerShowing = false
    
    // How much the user needs to swipe to count
    let swipeThreshold: CGFloat = 120
    
    var body: some View {
        ZStack {
            cardBody
        }
        .offset(cardOffset) // allows the card to move to the offset
        .rotationEffect(.degrees(Double(cardOffset.width / 18))) // so the card tilts while moving left or right
        .gesture(
            DragGesture()
                .onChanged { value in
                    if isAnimatingOut {
                        return
                    }
                    
                    cardOffset = value.translation
                }
                .onEnded { _ in
                    if isAnimatingOut {
                        return
                    }
                    
                    if cardOffset.width > swipeThreshold {
                        animateCardOut(isKnown: true)
                    } else if cardOffset.width < -swipeThreshold {
                        animateCardOut(isKnown: false)
                    } else {
                        snapCardBack()
                    }
                }
        )
        .onTapGesture {
            if isAnimatingOut {
                return
            }
            
            withAnimation(.easeOut(duration: 0.35)) {
                isAnswerShowing.toggle()
            }
        }
        .onLongPressGesture {
            if isAnimatingOut {
                return
            }
            
            onFavorite()
        }
        .animation(.easeOut(duration: 0.22), value: cardOffset)
    }
    
    func snapCardBack() {
        withAnimation(.easeOut(duration: 0.22)) { // .easeOut so it does not jump back instantly
            cardOffset = .zero
        }
    }
    
    func animateCardOut(isKnown: Bool) {
        isAnimatingOut = true
        withAnimation(.easeOut(duration: 0.22)) {
            cardOffset = CGSize(
                width: isKnown ? 600 : -600,
                height: cardOffset.height
            )
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.22) {
            if isKnown {
                onSwipeRight()
            } else {
                onSwipeLeft()
            }
            
            cardOffset = .zero
            isAnswerShowing = false
            isAnimatingOut = false
        }
    }
    
    var cardBody: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20)
                .fill(isAnswerShowing ? .black : .white)
                .shadow(
                    color: .black,
                    radius: 5,
                    x: 0,
                    y: 2
                )
            
            VStack(spacing: 18) {
                Text(isAnswerShowing ? "Answer" : "Question")
                    .font(.system(size: 13, weight: .bold))
                    .tracking(1.2)
                    .foregroundStyle(isAnswerShowing ? .white : .black)
                
                Text(isAnswerShowing ? card.answer : card.question)
                    .font(.system(size: 30, weight: .bold))
                    .multilineTextAlignment(.center)
                    .foregroundStyle(isAnswerShowing ? .white : .black)
                    .lineSpacing(4)
            }
            .padding(28)
            
            if card.isFavorite {
                VStack {
                    HStack {
                        Spacer() // pushes everything to the right
                        Image(systemName: "star.fill")
                            .font(.system(size: 34, weight: .bold))
                            .foregroundStyle(.orange)
                    }
                    
                    Spacer() // pushes everything to the top
                    
                }
                .padding(24)
            }
            
            // user dragging card to the right
            if cardOffset.width > 30 {
                VStack {
                    HStack {
                        SwipeLabelView(
                            text: "Got It",
                            color: .green,
                            angle: -12
                        )
                        
                        Spacer() // keeps label on the left
                    }
                    Spacer() // pushes label to the top
                }
                .padding(24)
            }
            
            // user dragging card to the left
            if cardOffset.width < -30 {
                VStack {
                    HStack {
                        Spacer() // pushes label to right
                        SwipeLabelView(
                            text: "Review",
                            color: .red,
                            angle: 12
                        )
                    }
                    Spacer() // pushes label top
                }
                .padding(24)
            }
        }
        .frame(maxWidth: .infinity)
        .frame(minHeight: 360)
        .rotation3DEffect(
            .degrees(isAnswerShowing ? 180 : 0),
            axis: (x: 0, y: 1, z: 0)) // flips on the y axis
        .scaleEffect(x: isAnswerShowing ? -1 : 1, y: 1) // fixes x axis mirror text problem
        
    
    }
}

struct SwipeLabelView: View {
    let text: String
    let color: Color
    let angle: Double
    
    var body: some View {
        Text(text)
            .font(.system(size: 18, weight: .bold))
            .tracking(2)
            .foregroundStyle(color)
            .padding(.horizontal, 12)
            .overlay {
                RoundedRectangle(cornerRadius: 12)
                    .stroke(color, lineWidth: 4)
            }
            .rotationEffect(.degrees(angle))
    }
}

#Preview {
    FlashcardView(card: Flashcard(id: 1, question: "Question", answer: "Answer"), onSwipeRight: {}, onSwipeLeft: {}, onFavorite: {})
}
