import SwiftUI
import MapKit
 
// MARK: - API Integration Model
struct GetSearchResult: Decodable, Identifiable {
    let place_id: Int
    let display_name: String
    let name: String
    let lat: String
    let lon: String
    var id: Int { place_id }
    
    private enum CodingKeys: String, CodingKey {
        case place_id, name, display_name, lat, lon
    }
}
 
// MARK: - ContentView (Login Screen)
struct ContentView: View {
    @State private var name: String = ""
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var showMainView: Bool = false
    
    @State private var nameError: String? = nil
    @State private var emailError: String? = nil
    @State private var passwordError: String? = nil
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading) {
                Spacer()
                //                Text(NSLocalizedString("create_account", comment: "Title for account creation"))
                //                    .font(.largeTitle).bold()
                //                    .padding(.bottom, 5)
                Text(NSLocalizedString("create_account", comment: "Title for account creation"))
                    .font(Font.custom("SNPro-BoldItalic", size: 30))
                    .padding(.bottom, 5)
                Text(NSLocalizedString("already_registered", comment: "Prompt to log in"))
                    .foregroundColor(.secondary)
                    .padding(.bottom, 50)
                
                VStack(alignment: .leading, spacing: 15) {
                    
                    // Name
                    VStack(alignment: .leading, spacing: 5) {
                        Text(NSLocalizedString("name_label", comment: "Label for name field"))
                            .font(.caption)
                        
                        TextField(NSLocalizedString("enter_name", comment: "Placeholder for name field"), text: $name)
                            .foregroundColor(.black)
                            .padding()
                            .background(Color.gray.opacity(0.3))
                            .cornerRadius(10)
                            .autocorrectionDisabled(true)
                            .textInputAutocapitalization(.never)
                        
                        if let nameError = nameError {
                            Text(nameError).font(.caption).foregroundColor(.red)
                        }
                    }
                    .padding(.top, 30)
                    
                    // Email
                    VStack(alignment: .leading, spacing: 5) {
                        Text(NSLocalizedString("email_label", comment: "Label for email field"))
                            .font(.caption)
                        
                        TextField(NSLocalizedString("enter_email", comment: "Placeholder for email field"), text: $email)
                            .foregroundColor(.black)
                            .padding()
                            .background(Color.gray.opacity(0.3))
                            .cornerRadius(10)
                        
                        if let emailError = emailError {
                            Text(emailError).font(.caption).foregroundColor(.red)
                        }
                    }

                    // Password
                    VStack(alignment: .leading, spacing: 5) {
                        Text(NSLocalizedString("password_label", comment: "Label for password field"))
                            .font(.caption)
                        
                        SecureField(NSLocalizedString("enter_password", comment: "Placeholder for password field"), text: $password)
                            .foregroundColor(.black)
                            .padding()
                            .background(Color.gray.opacity(0.3))
                            .cornerRadius(10)
                        
                        if let passwordError = passwordError {
                            Text(passwordError).font(.caption).foregroundColor(.red)
                        }
                    }
                    // Sign In Button
                    //                    Button(LocalizedStringKey, action: {
//                        nameError = nil
//                        emailError = nil
//                        passwordError = nil
//                        
//                        var hasError = false
//                        if name.isEmpty { nameError = NSLocalizedString("error_name_required", comment: "Error when name is empty"); hasError = true }
//                        if email.isEmpty { emailError = NSLocalizedString("error_email_required", comment: "Error when email is empty"); hasError = true }
//                        if passwordError = NSLocalizedString("error_password_required", comment: "Error when password is empty"); hasError = true }
//                        
//                        if !hasError {
//                            showMainView = true
//                        }
//                    }) {
                    Button(action: {
                        nameError = nil
                        emailError = nil
                        passwordError = nil
                        
                        var hasError = false
                        
                        if name.isEmpty {
                            nameError = NSLocalizedString("error_name_required", comment: "Error when name is empty");
                            hasError = true
                        }
                        
                        if email.isEmpty {
                            emailError = NSLocalizedString("error_email_required", comment: "Error when email is empty");
                            hasError = true
                        }
                        
                        if password.isEmpty {
                            passwordError = NSLocalizedString("error_password_required", comment: "Error when password is empty");
                            hasError = true
                        }
                        
                        if !hasError {
                            showMainView = true
                        }
                    }){

                        Text(NSLocalizedString("sign_in", comment: "Button text for sign in"))
                            .font(.title3).bold()
                            .foregroundStyle(Color.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.orange)
                    }
                    .padding(.top, 30)
                    .padding(.bottom, 30)
                    
                    NavigationLink("", destination: MainView(username: name,email: email), isActive: $showMainView)
                        .hidden()
                }
                .padding()
                .background(Color.white)
                .cornerRadius(20)
                
                Spacer()
            }
            .padding()
            
            .background(Color.purple.opacity(0.1))
            
        }
    }
}
 
// MARK: - MainView with Bottom Bar
struct MainView: View {
    var username: String
    var email: String
    
    var body: some View {
        TabView {
            NavigationStack {
                WelcomeView(username: username)
            }
            .tabItem {
                Label("Home", systemImage: "house.fill")
            }
            
            NavigationStack {
                GetLoactionView()
            }
            .tabItem {
                Label("Location", systemImage: "map.fill")
            }
//            NavigationStack {
//                CameraView()
//            }
//            .tabItem {
//                Label("Camera", systemImage: "camera.fill")
//            }
            
            NavigationStack {
                SettingView(username: username,email: email)
            }
            .tabItem {
                Label("Settings", systemImage: "gearshape.fill")
            }
            
        }
    }
}
 
// MARK: - Welcome Screen
struct WelcomeView: View {
    var username: String
    
    var body: some View {
        VStack {
            Text("Welcome, \(username)!!")
                .font(.largeTitle).bold()
                .padding(.top, 40)
            
            Spacer()
            
            NavigationLink(destination: GetLoactionView()) {
                Text("Get Location Details")
                    .font(.title3).bold()
                    .foregroundStyle(Color.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.orange)
                    .cornerRadius(10)
            }
            .padding(.horizontal)
            .padding(.top, 30)
            
            Spacer()
        }
        .navigationTitle("Home")
    }
}
 
// MARK: - Location Screen
struct GetLoactionView: View {
    @StateObject private var getSearchVM = SearchListViewModel()
    @StateObject private var locationManager = LocationManager()
    @State private var searchText: String = ""
    
    var body: some View {
        VStack {
            HStack {
                Image(systemName: "magnifyingglass").foregroundColor(.gray)
                TextField("Search...", text: $searchText)
                    .foregroundColor(.black)
            }
            .padding()
            .background(Color.gray.opacity(0.2))
            .cornerRadius(10)
            .padding(.horizontal)
            .padding(.top, 20)
            
            Button("Search") {
                Task {
                    await getSearchVM.populateValue(query: searchText)
                    if let first = getSearchVM.searchResults.first,
                       let lat = Double(first.lat),
                       let lon = Double(first.lon) {
                        locationManager.region = MKCoordinateRegion(
                            center: CLLocationCoordinate2D(latitude: lat, longitude: lon),
                            span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
                        )
                    }
                }
            }
            .padding()
            .background(Color.orange)
            .foregroundColor(.white)
            .cornerRadius(10)
            
//            List(getSearchVM.searchResults.prefix(1), id: \.id) {result in
//                VStack(alignment: .leading) {
//                    Text("Name: \(result.name)").font(.headline)
//                    Text("Display name: \(result.display_name)")
//                    Text("Place id: \(result.id)")
//                    Text("Latitude: \(result.lat)")
//                    Text("Longitude: \(result.lon)")
//                }
//            }
            List(getSearchVM.searchResults.prefix(1), id: \.id) {result in
                VStack(alignment: .leading) {
                    Text("Name: \(result.name)")
                        .font(.headline)
                    Text("Display name: \(result.diaplayname)")
                    Text("Place id: \(result.id)")
                    Text("Latitude: \(result.lat)")
                    Text("Longitude: \(result.lon)")
                    // matches JSON key
                    
                    /*Text("Lat: \(result.lat), Lon: \(result.lon)")*/ /*.font(.subheadline) .foregroundColor(.secondary) } }*/
                }
            }
            
            Map(coordinateRegion: $locationManager.region, showsUserLocation: true)
                .edgesIgnoringSafeArea(.bottom)
                .padding(.all)
                .onAppear { locationManager.requestPermission() }
            
            Spacer()
        }
        .navigationTitle("Location details")
    }
}

////// MARK: - Profile Screen
//struct ProfileView: View {
//    var username: String
//    
//    var body: some View {
//        VStack {
//            Text("Profile")
//                .font(.largeTitle).bold()
//                .padding(.top, 40)
//            
//            Text("Hello, \(username)")
//                .font(.title2)
//                .padding(.top, 20)
//            
//            Spacer()
//        }
//        .navigationTitle("Profile")
//    }
//}
 
// MARK: - Camera Picker Wrapper
struct CameraPicker: UIViewControllerRepresentable {
    @Environment(\.presentationMode) var presentationMode
    var completion: (UIImage?) -> Void
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate {
        let parent: CameraPicker
        init(_ parent: CameraPicker) { self.parent = parent }
        
        func imagePickerController(_ picker: UIImagePickerController,
                                   didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            let image = info[.originalImage] as? UIImage
            parent.completion(image)
            parent.presentationMode.wrappedValue.dismiss()
        }
        
        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            parent.completion(nil)
            parent.presentationMode.wrappedValue.dismiss()
        }
    }
    
    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.delegate = context.coordinator
        picker.sourceType = .camera   // 👈 opens camera
        return picker
    }
    
    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}

}
 //notification
//struct ContentView: View {
//    @State private var pushNotification = false
//
//    var body: some View {
//        VStack {
//            Toggle(isOn: $pushNotification) {
//                Text("Enable Alarm Notification")
//            }
//            .onChange(of: pushNotification) { newValue in
//                if newValue {
//                    scheduleAlarm()
//                } else {
//                    cancelAlarm()
//                }
//            }
//            .onAppear {
//                // Ask for notification permission when the view loads
//                UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
//                    if granted {
//                        print("Notification permission granted")
//                    } else {
//                        print("Permission denied: \(String(describing: error))")
//                    }
//                }
//            }
//        }
//        .padding()
//    }

    

// MARK: - Camera View
//struct CameraView: View {
//    @State private var showCamera = false
//    @State private var capturedImage: UIImage? = nil
//    
//    var body: some View {
//        VStack {
//            if let image = capturedImage {
//                Image(uiImage: image)
//                    .resizable()
//                    .scaledToFit()
//                    .frame(height: 300)
//                    .padding()
//            } else {
//                Text("Tap the button to open camera")
//                    .font(.headline)
//                    .padding()
//            }
//            
//            Button(action: {
//                showCamera = true
//            }) {
//                Text("Open Camera")
//                    .font(.title3).bold()
//                    .foregroundColor(.white)
//                    .padding()
//                    .background(Color.orange)
//                    .cornerRadius(10)
//            }
//            .sheet(isPresented: $showCamera) {
//                CameraPicker { image in
//                    capturedImage = image
//                }
//            }
//        }
//        .navigationTitle("Camera")
//    }
//}
