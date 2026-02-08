//
//  RecipeCardView.swift
//  gnix_avocados
//
//  Created by Davi Gomes Florencio on 08/02/26.
//

import SwiftUI

struct RecipeCardView: View {
  
  var recipe: Recipe
  var feedback = UIImpactFeedbackGenerator(style: .heavy)
  
  @State private var showModal: Bool = false
  
  var body: some View {
    VStack(alignment: .leading,spacing: 0){
      
      Image(recipe.image)
        .resizable()
        .scaledToFit()
        .overlay{
          HStack{
            Spacer()
            Image(systemName: "bookmark")
              .font(.title.weight(.light))
              .foregroundColor(.white)
              .imageScale(.small)
              .shadow(color: Color("ColorBlackTransparentLight"), radius: 2,x: 0,y: 0)
              .padding(.trailing,20)
              .padding(.top,22)
            Spacer()
          }
        }
      
      VStack(alignment: .leading, spacing: 12){
        Text(recipe.title)
          .font(.system(.title, design: .serif))
          .fontWeight(.bold)
          .foregroundColor(Color("ColorGreenMedium"))
          .lineLimit(1)
        
        // HEADLINE
        Text(recipe.headline)
          .font(.system(.body, design: .serif))
          .foregroundColor(Color.gray)
          .italic()
      }
      
      .padding()
      .padding(.bottom, 12)
    }
    .background(Color.white)
    .cornerRadius(12)
    .shadow(color: Color("ColorBlackTransparentLight"), radius: 8, x: 0, y: 0)
    .onTapGesture {
      feedback.impactOccurred()
      showModal = true
    }
    .sheet(isPresented: self.$showModal) {
      RecipeDetailView(recipe: self.recipe)
    }
  }
}

#Preview {
  RecipeCardView(recipe: recipesData[2])
}
