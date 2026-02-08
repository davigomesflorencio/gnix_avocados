//
//  AppView.swift
//  gnix_avocados
//
//  Created by Davi Gomes Florencio on 08/02/26.
//

import SwiftUI

struct AppView: View {
  var body: some View {
    TabView{
      AvocadoView()
        .tabItem({
          Image("tabicon-branch")
          Text("Avocados")
        })
      ContentView()
        .tabItem({
          Image("tabicon-book")
          Text("Recipes")
        })
      RipeningStagesView()
        .tabItem({
          Image("tabicon-avocado")
          Text("Ripening")
        })
      SettingsView()
        .tabItem({
          Image("tabicon-settings")
          Text("Settings")
        })
      
    }
    .accentColor(Color.primary)
  }
}

#Preview {
  AppView()
}
