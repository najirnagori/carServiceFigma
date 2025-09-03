//
//  HomeView.swift
//  CarTest
//
//  Created by Mohd Zuber Rehmani on 02/09/25.
//

import SwiftUI


struct HomeView: View {
    let columns = [
        GridItem(.flexible(), spacing: 0),
        GridItem(.flexible(), spacing: 0),
        GridItem(.flexible(), spacing: 0),
        GridItem(.flexible(), spacing: 0)
    ]
    var body: some View {
        ScrollView {
            VStack {
                topView
                VStack {
                    Capsule()
                        .fill(Color.rectBackground)
                        .frame(width: 79, height: 4)
                        .padding()
                    servicesView
                    insuranceView
                    spareView
                    workshopView
                    brandView
                }
                .background(
                    RoundedCornerShape(corners: [.topLeft, .topRight], radius:20)
                        .fill(.white)
                        
                )
                Spacer()
                
            }
        }
        .background(
            LinearGradient(
                colors: [Color.appOrange ,Color.lightORange],
                startPoint: .top,
                endPoint: .bottom
            )
        )
    }
}

extension View {
    func borderWithBackground(backColor: Color = Color.lightORange) -> some View {
        self
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(backColor)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.borderColo.opacity(0.3), lineWidth: 1)
            )
    }
}

#Preview {
    HomeView()
}

extension HomeView {
    
    private var topView: some View {
        VStack {
            headerView
            searchBar
            CarouselView()

        }
        .padding(.bottom)
    }
    
    private var headerView: some View {
        HStack(spacing: 15) {
            Image("profileImage")
            VStack(alignment: .leading, spacing: 5) {
                Text("John Wick")
                    .font(.latoFont(.bold, size: 16))
                HStack {
                    Image("location")
                    Text("Hi Tech City, Hyd")
                        .font(.latoFont(.regular, size: 12))
                }
            }
            Spacer()
            Image("car")
        }
        .padding(.horizontal)
    }
    
    private var searchBar: some View {
        HStack {
            NavigationLink {
                SearchView()
            } label: {
                HStack {
                    Image("starImage")
                    Text("Search with Ai")
                        .font(.latoFont(.regular, size: 12))
                        .foregroundStyle(.white)
                    Spacer()
                    Image("cameraImage")
                }
                .borderWithBackground()
            }

            
            
            Image("bellImage")
                .borderWithBackground()
            
            Image("cartImage")
                .borderWithBackground()
        }
        .padding(.horizontal)
        .padding(.top)
    }
    
    private func blockRow(title: String) -> some View {
        HStack {
            Text("\(title)")
                .font(.latoFont(.regular, size: 14))
                .foregroundStyle(Color.blockText)
            Spacer()
            HStack {
                Text("View All")
                    .font(.latoFont(.regular, size: 12))
                    .foregroundStyle(Color.appOrange)
                Image("arrowImage")
            }
        }
        .padding(.horizontal)
    }
    
    private var servicesView: some View {
        VStack {
            blockRow(title: "What are you looking for")
            LazyVGrid(columns: columns ,spacing: 20) {
                ForEach(services, id: \.id) { service in
                    VStack {
                        Image("\(service.imageName)")
                            .borderWithBackground(backColor: Color.boxbackground)
                        Text("\(service.name)")
                            .font(.latoFont(.regular, size: 12))
                            .foregroundStyle(Color.boxTextCol)
                            .multilineTextAlignment(.center)
                    }
                    
                }
            }
            .padding(.horizontal)
                
        }
    }
    
    private var spareView: some View {
        VStack {
            blockRow(title: "Spare")
            ScrollView(.horizontal, showsIndicators: false) {
                HStack {
                    ForEach(spare, id: \.id) { service in
                        VStack {
                            Image("\(service.imageName)")
                                .borderWithBackground(backColor: Color.boxbackground)
                            Text("\(service.name)")
                                .font(.latoFont(.regular, size: 12))
                                .foregroundStyle(Color.boxTextCol)
                                .multilineTextAlignment(.center)
                        }
                    }
                }
                .padding(.horizontal)
            }
                
        }
    }
    
    private func insuranceBox(title: String, subTitle: String) -> some View {
        
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Image("insuranceImage")
                Text("\(title)")
                    .font(.latoFont(.bold, size: 12))
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
            }
            Text("\(subTitle)")
                .font(.latoFont(.regular, size: 10))
                .foregroundStyle(.white)
        }
        .padding()
        .background(
            LinearGradient(
                colors: [Color.boxOrange1, Color.boxOrange2],
                startPoint: .leading,
                endPoint: .trailing
            )
        )
        .cornerRadius(12)
        
    }
    
    private var insuranceView: some View {
        HStack {
            insuranceBox(
                title: "Road Side Assistance",
                subTitle: "Quick Help, Wherever You Are."
            )
            insuranceBox(
                title: "Insurance Claims",
                subTitle: "Claims Made Simple."
            )
        }
        .padding(.vertical)
    }
    
    private var workshopView: some View {
        VStack {
            blockRow(title: "Best Rated Services Centers")
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    workShopCard()
                    workShopCard()
                }
                .padding(.horizontal)
                .padding(.vertical, 1)
            }
        }
        .padding(.vertical)
    }
    
    
    
     private func workShopCard() -> some View {
            VStack(alignment: .leading) {
                Rectangle()
                    .fill(Color.gray.opacity(0.2))
                    .frame(width: 200, height: 100)
                    .overlay(Text("Workshop Img").foregroundColor(.gray))
                HStack {
                    VStack(alignment: .leading) {
                        Text("Sai Workshop")
                            .font(.headline)
                        Text("Manikonda")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    Spacer()
                    HStack {
                        Image(systemName: "star.fill").foregroundColor(.orange).font(.caption)
                        Text("4.8").font(.subheadline)
                    }
                }
            }
            .padding()
            .frame(width: 220)
            .background(Color.white)
            .cornerRadius(12)
            .shadow(radius: 2)
        }
    
    private var brandView: some View {
        VStack {
            blockRow(title: "Brand")
            LazyVGrid(columns: columns, spacing: 20) {
                ForEach(brandImage, id: \.id) { brandName in
                    Image("\(brandName.imageName)")
                }
            }
            
        }
        .padding(.bottom, 120)
    }
}



