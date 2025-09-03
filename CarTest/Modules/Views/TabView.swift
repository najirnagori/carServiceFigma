//
//  TabView.swift
//  CarTest
//
//  Created by Mohd Zuber Rehmani on 03/09/25.
//

import SwiftUI

struct MyTabView: View {
    var body: some View {
        NavigationView {
            ZStack(alignment: .bottom) {
                
                HomeView()
                
                bottomTabBar
            }
            .navigationBarBackButtonHidden()
            .navigationBarHidden(true)
            .edgesIgnoringSafeArea(.bottom)
        }
    }
}

#Preview {
    MyTabView()
}


extension MyTabView {
    @ViewBuilder
    private var bottomTabBar: some View {
            VStack(alignment: .leading) {
                HStack {
                    Spacer()
                    tabItemView(tabToBeSelected: .home)
                    Spacer()
                    tabItemView(tabToBeSelected: .service)
                    Spacer()
                    tabItemView(tabToBeSelected: .spareParts)
                    Spacer()
                    tabItemView(tabToBeSelected: .records)
                    Spacer()
                }
                .background(
                    RoundedRectangle(cornerRadius: 50)
                        .fill(Color.appOrange)
                )
                .padding()
                .padding(.vertical, 10)
            }
            .frame(maxWidth: .infinity)
            .background(
                RoundedCornerShape(corners: [.topLeft, .topRight], radius:30)
                    .fill(.white.opacity(0.7))
                    .ignoresSafeArea()
                    .shadow(color: .gray,
                            radius: 10,
                            x: 0,
                            y: -4)
            )
    }
    
    
    @ViewBuilder
    private func tabItemView(tabToBeSelected: TabOptions) -> some View {
        Button {
            
        } label: {
            VStack(alignment: .center) {
                Image(tabToBeSelected.imageName)
                Text(tabToBeSelected.title)
                    .font(.latoFont(.regular, size:12))
                    .foregroundStyle(.white)
            }
            .padding(.vertical)
            .contentShape(Rectangle())
        }
    }
}
