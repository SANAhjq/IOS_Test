//
//  ProfileDetailView.swift
//  IphoneApp_SwiftUI
//
//  Created by Kiranmai Sana on 15/02/26.
//

import SwiftUI

struct ProfileDetailView: View {
    var initialUsername: String
    var initialemail: String
    @State private var editableUsername: String// This will hold the editable value
    @State private var firstname: String = ""
    @State private var lastname: String = ""
    @State private var mobile: String = ""
    @State private var editableemail: String
    @State private var showCamera = false
    @State private var capturedImage: UIImage? = nil
    @State private var username: String = ""
    // Initialize the @State variable when the view appears
    init(username: String,email:String) {
        self.initialUsername = username
        self.initialemail = email
        _editableUsername = State(initialValue: username)
        _editableemail = State(initialValue: email)
    }
    
    var body: some View {
        VStack {
            // Ensure "ProfileImage" exists in your Asset Catalog
            Button(action: {
                showCamera = true
            }) {
                Image("ProfileImage")
                    .resizable()
                    .scaledToFill() // Use scaledToFill for circular images to avoid empty space
                    .frame(width: 100, height: 100) // Increased size for better visibility
                    .clipShape(Circle())
                    .overlay(Circle().stroke(Color.gray, lineWidth: 2)) // Optional: Add a border
                    .shadow(radius: 5) // Optional: Add a shadow
                    .padding()
            }
            .sheet(isPresented: $showCamera) {
                CameraPicker { image in
                    capturedImage = image
                }
            }
            
            
            VStack(alignment: .leading, spacing: 5) {
                Text("User Name")
                    .font(.caption)
                
                TextField("Enter your name", text: $editableUsername) // Bind to the @State variable
                    .foregroundColor(.black)
                    .padding()
                    .background(Color.gray.opacity(0.2)) // Re-enabled background for clarity
                    .cornerRadius(10)
                    .autocorrectionDisabled(true)
                    .textInputAutocapitalization(.words) // Capitalize words for names
            }
            .padding(.horizontal) // Add horizontal padding to the VStack
            .padding(.top, 30)
            
            VStack(alignment: .leading, spacing: 5) {
                Text("First name")
                    .font(.caption)
                
                TextField("Enter your first name", text: $firstname) // Bind to the @State variable
                    .foregroundColor(.black)
                    .padding()
                    .background(Color.gray.opacity(0.2)) // Re-enabled background for clarity
                    .cornerRadius(10)
                    .autocorrectionDisabled(true)
                    .textInputAutocapitalization(.words) // Capitalize words for names
            }
            .padding(.horizontal) // Add horizontal padding to the VStack
            .padding(.top, 10)
            
            VStack(alignment: .leading, spacing: 5) {
                Text("last name")
                    .font(.caption)
                
                TextField("Enter your first name", text: $lastname) // Bind to the @State variable
                    .foregroundColor(.black)
                    .padding()
                    .background(Color.gray.opacity(0.2)) // Re-enabled background for clarity
                    .cornerRadius(10)
                    .autocorrectionDisabled(true)
                    .textInputAutocapitalization(.words) // Capitalize words for names
            }
            .padding(.horizontal) // Add horizontal padding to the VStack
            .padding(.top, 10)
            
            //            VStack(alignment: .leading, spacing: 5) {
            //                Text("Select the Genter")
            //                    .font(.caption)
            //                    .padding()
            //            }
            
            
            VStack(alignment: .leading, spacing: 5) {
                Text("Email")
                    .font(.caption)
                
                TextField("Enter your email", text: $editableemail) // Bind to the @State variable
                    .foregroundColor(.black)
                    .padding()
                    .background(Color.gray.opacity(0.2)) // Re-enabled background for clarity
                    .cornerRadius(10)
                    .autocorrectionDisabled(true)
                    .textInputAutocapitalization(.words) // Capitalize words for names
            }
            .padding(.horizontal) // Add horizontal padding to the VStack
            .padding(.top, 10)
            
            VStack(alignment: .leading, spacing: 5) {
                Text("Mobile")
                    .font(.caption)
                
                TextField("Enter your mobile number", text: $mobile) // Bind to the @State variable
                    .foregroundColor(.black)
                    .padding()
                    .background(Color.gray.opacity(0.2)) // Re-enabled background for clarity
                    .cornerRadius(10)
                    .autocorrectionDisabled(true)
                    .textInputAutocapitalization(.words) // Capitalize words for names
            }
            .padding(.horizontal) // Add horizontal padding to the VStack
            .padding(.top, 10)
            
            // You might want to add a save button here
            Button("Save Changes") {
                // TODO: Implement logic to save editableUsername
                // For example, update a user model, send to an API, etc.
                print("Saving new username: \(editableUsername)")
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
            .padding(.top, 20)
            
            
            
            
            Spacer()
        }
        .navigationTitle("Profile")
        .onAppear {
            // This ensures that if the username changes from a parent view,
            // the editableUsername is updated when the view reappears.
            // However, the `init` handles the initial setup.
            // If `initialUsername` could change *after* init, you might use `onChange`
            // or ensure the parent passes a Binding if it needs to be reactive.
        }
    }
}

#Preview {
    NavigationView { // Wrap in NavigationView to see the navigationTitle
        ProfileDetailView(username: "JohnDoe", email: "john.doe@example.com")
    }
}
