import SwiftUI
import SwiftData

struct SignupView: View {
    @Environment(\.modelContext) var modelContext
        
    @AppStorage("loggedInUserId") private var loggedInUserId: String = ""
    
    @State var firstName: String = ""
    @State var lastName: String = ""
    @State var email: String = ""
    @State var password: String = ""
    
    var body: some View {
        
        NavigationStack {
            
            ZStack {
                
                Backgrounds.gradient1.ignoresSafeArea()
                
                VStack {
                    
                    // title section
                    VStack {
                        Image(systemName: "person.circle.fill")
                            .resizable()
                            .frame(width: 60, height: 60)
                            .foregroundStyle(.white)
                        
                        
                        Text("Sign up")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundStyle(.white)
                        
                        
                        Text("Create an account to continue")
                            .font(.subheadline)
                            .foregroundStyle(Color(hex:"#D7D7D7"))
                    }
                    .padding(.bottom, 25)
                    
                    // form
                    VStack(alignment: .leading) {
                        
                        // first name
                        Text("First Name")
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .foregroundStyle(.white)
                        
                        TextField("Your name", text:$firstName)
                            .textFieldStyle(.plain)
                            .padding()
                            .background(.white.opacity(0.7))
                            .cornerRadius(8)
                            .padding(.bottom, 20)
                        
                        
                        // last name
                        Text("Last Name")
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .foregroundStyle(.white)
                        
                        TextField("Your last name", text:$lastName)
                            .textFieldStyle(.plain)
                            .padding()
                            .background(.white.opacity(0.7))
                            .cornerRadius(8)
                            .padding(.bottom, 20)
                        
                        
                        // email
                        Text("Email")
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .foregroundStyle(.white)
                        
                        TextField("Email", text:$email)
                            .textFieldStyle(.plain)
                            .keyboardType(.emailAddress)
                            .padding()
                            .background(.white.opacity(0.7))
                            .cornerRadius(8)
                            .padding(.bottom, 20)
                        
                        
                        
                        // password
                        Text("Password")
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .foregroundStyle(.white)
                        
                        SecureField("Password", text:$password)
                            .textFieldStyle(.plain)
                            .padding()
                            .background(.white.opacity(0.7))
                            .cornerRadius(8)
                            .padding(.bottom, 30)
                        
                        
                        // button
                        Button(action:performSignup) {
                            Text("Sign up")
                                .frame(maxWidth: .infinity)
                                .foregroundStyle(.white)
                                .padding()
                                .background(Color(hex: "#FE7743"))
                                .cornerRadius(8)
                                .padding(.horizontal, 30)
                        }
                        
                        
                    } // form
                    .padding(.horizontal, 15)
                    
                    Spacer()
                    
                    
                } // vstack main
                
            } // zstack
                    
            
        } // nav stack
            
    } // body
    
    private func performSignup() {
        // validations
        guard !firstName.isEmpty, !lastName.isEmpty else {
            print("First and Last name can not be empty")
            return
        }
        
        guard !email.isEmpty, email.contains("@") else {
            print("Invalid email")
            return
        }
        
        guard password.count >= 6 else {
            print("Password must have at least 6 characters")
            return
        }
        
        // save the user
        let user = User(
            firsName: firstName,
            lastName: lastName,
            email: email,
            password_text: password
        )
        
        do {
            modelContext.insert(user)
            try modelContext.save()
            print("User created!")
            
            // todo: auto-login
            loggedInUserId = user.id.uuidString
        }
        catch {
            print("Error: failed to create user due to: \(error)")
        }

    }
}

#Preview {
    SignupView()
}
