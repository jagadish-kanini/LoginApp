import SwiftUI

struct ContentView: View {
    
    @State var username = ""
    @State var password = ""
    
    var body: some View {
        VStack(spacing: 20) {
            
            // Title
            Text("Login")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            // Username Field
            TextField("Enter Username", text: $username)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(.horizontal)
            
            // Password Field
            SecureField("Enter Password", text: $password)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(.horizontal)
            
            // Login Button
            Button(action: {
                print("Username: \(username)")
                print("Password: \(password)")
            }) {
                Text("Login")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            .padding(.horizontal)
            
            // Welcome Text
            Text("Welcome, \(username)")
                .font(.headline)
                .foregroundColor(.gray)
            
        }
        .padding()
    }
}
