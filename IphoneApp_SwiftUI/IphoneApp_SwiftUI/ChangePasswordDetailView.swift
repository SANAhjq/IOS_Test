//
//  FqaDetailView.swift
//  IphoneApp_SwiftUI
//
//  Created by Kiranmai Sana on 15/02/26.
//

import SwiftUI

struct ChangePasswordDetailView: View {
    @State private var oldPassword: String = ""
    @State private var newPassword: String = ""
    @State private var ConfirmPassword: String = ""
    @State private var toastMassage: String = ""
    @State private var toastBackgroundColor: Color = .black.opacity(0.7)
    @State private var showToast: Bool = false
    
    var body: some View {
           
        VStack{
            Text("Change Password")
                .font(.largeTitle)
                .bold()
            VStack(alignment: .leading, spacing: 5){
                Text("Old Password")
                    .font(.caption)
                TextField("Enter old Password", text: $oldPassword)
                    .foregroundColor(.black)
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)
            }
            .padding(.horizontal) // Add horizontal padding to the VStack
            .padding(.top, 30)
            
                VStack(alignment: .leading, spacing: 5){
                    Text("New Password")
                        .font(.caption)
                    TextField("Enter new password", text: $newPassword)
                        .foregroundColor(.black)
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(10)
                }
                .padding(.horizontal) // Add horizontal padding to the VStack
                .padding(.top, 30)
            
            VStack(alignment: .leading, spacing: 5){
                Text("Confirm new Password")
                    .font(.caption)
                TextField("Enter Confirm password", text: $ConfirmPassword)
                    .foregroundColor(.black)
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)
            }
            .padding(.horizontal) // Add horizontal padding to the VStack
            .padding(.top, 30)
            .padding(.bottom,30)
            Button("Save") {
              print("Password changed!!")
                if showToast{
                    ToastView(message: toastMassage, backgroundColor: toastBackgroundColor)
                        .padding(.bottom, 50) // Position it above the bottom edge
                        .animation(.easeInOut, value: showToast) // Animate appearance/disappearance
                }
                // Show the toast message
                self.toastMassage = "Password updated successfully!"
                self.toastBackgroundColor = .green.opacity(0.7)
                self.showToast = true

                // Hide the toast after 2 seconds
                DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                withAnimation { // Animate the disappearance
                self.showToast = false
                    }
                }
//                Text(message)
//                            .font(.footnote)
//                            .foregroundColor(textColor)
//                            .padding(.horizontal, 16)
//                            .padding(.vertical, 10)
//                            .background(backgroundColor)
//                            .cornerRadius(10)
//                            .shadow(radius: 5)
//                            .transition(.opacity) // Add a fade transition
              
            }
            .foregroundColor(.white)
                .padding()
                .background(Color.blue)
                .frame(maxWidth: .infinity)
                .cornerRadius(20)
                .padding(.top, 20)
           }
        }
    }
struct ToastView: View {
    var message: String
    var backgroundColor: Color = .black.opacity(0.7)
    var textColor: Color = .white
    
    var body: some View {
        Text(message)
            .font(.footnote)
            .foregroundColor(textColor)
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background(backgroundColor)
            .cornerRadius(10)
            .shadow(radius: 5)
            .transition(.opacity) // Add a fade transition
    }
}

#Preview {
    NavigationView { // Added NavigationView to properly display the .navigationTitle
       ChangePasswordDetailView()
    }
}
