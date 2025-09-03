//
//  SearchView.swift
//  CarTest
//
//  Created by Mohd Zuber Rehmani on 03/09/25.
//
import SwiftUI


struct SearchView: View {
    
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
            VStack(alignment: .leading, spacing: 16) {
                
                Rectangle()
                    .fill(Color.appOrange)
                    .frame(height: 60)
                HStack {
                    HStack {
                        Image("searchGalss")
                        TextField("Search Services", text: .constant(""))
                    }
                    .padding(10)
                    .background(RoundedRectangle(cornerRadius: 12).stroke(Color.gray.opacity(0.4)))
                    
                    Button(action: {}) {
                        Image("filter")
                    }
                }
                .padding(.horizontal)
                
                Divider()
                
                Text("Recommended Services")
                    .font(.headline)
                    .padding(.horizontal)
                
                ScrollView {
                    VStack(spacing: 16) {
                        ForEach(recommdendservices, id: \.id) { service in
                            ServiceCard(service: service)
                        }
                    }
                    .padding(.horizontal)
                }
                
                Button("Close") {
                    dismiss()
                }
            }
            .ignoresSafeArea()
            .navigationBarBackButtonHidden()
            .navigationBarHidden(true)
        }
}

#Preview(body: {
    SearchView()
})

struct ServiceCard: View {
    let service: RecommendedService
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image("profileRecom")
                .resizable()
                .scaledToFill()
                .frame(width: 100, height: 110)
                .clipShape(RoundedRectangle(cornerRadius: 10))
            
            VStack(alignment: .leading, spacing: 6) {
                Text(service.title)
                    .font(.headline)
                
                ForEach(service.details, id: \.self) { detail in
                    HStack(alignment: .top, spacing: 6) {
                        Text("•")
                        Text(detail)
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                }
            }
            Spacer()
        }
        .padding()
        .background(RoundedRectangle(cornerRadius: 16).stroke(Color.gray.opacity(0.3)))
    }
}
