import SwiftUI
import SwiftData

struct LoginView: View {
    @Environment(\.modelContext) private var modelContext
    
    @AppStorage("loggedInUserId") private var loggedInUserId: String = ""
        
    @State var showSignup: Bool = false
    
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
                        
                        
                        Text("Login")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundStyle(.white)
                        
                        
                        Text("Using your existing account")
                            .font(.subheadline)
                            .foregroundStyle(Color(hex:"#D7D7D7"))
                    }
                    .padding(.bottom, 45)
                    .padding(.top, 54)
                    
                    // form
                    VStack(alignment: .leading) {
                                                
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
                            .padding(.bottom, 20)
                        
                        
                        // button
                        Button(action:performLogin) {
                            Text("Login")
                                .frame(maxWidth: .infinity)
                                .foregroundStyle(.white)
                                .padding()
                                .background(Color(hex: "#FE7743"))
                                .cornerRadius(8)
                                .padding(.horizontal, 30)
                        }
                        
                        
                        VStack(alignment: .center) {
                            
                            Divider()
                                .padding(.top, 20)
                                .padding(.bottom, 20)
                            
                            // sign up
                            Text("Do yuo need an account?")
                                .foregroundStyle(.white)
                            
                            
                            Button(action: { showSignup = true })
                            {
                                Text("Sign up here")
                                    .padding()
                                    .padding(.horizontal, 20)
                                    .background(Color(hex:"#D7D7D7"))
                                    .cornerRadius(8)
                            }
                        } // vstack sign up
                        
                        
                    } // form
                    .padding(.horizontal, 15)
                    
                    Spacer()
                    
                    
                } // vstack main
                
            } // zstack
            .navigationDestination(isPresented: $showSignup) {
                SignupView()
            }
            
        } // nav stack
    }
    
    func performLogin() {
        // validations
        
        // find user by email
        let descriptor = FetchDescriptor<User>(
            predicate: #Predicate<User> {
                $0.email == email
            }
        )
        
        guard let users = try? modelContext.fetch(descriptor), let user = users.first else {
            print("Invalid email")
            return
        }
        
        // hash password and compare with user
        let hashedPassword = User.hashPassword(password)
        guard hashedPassword == user.password else {
            print("Invalid password")
            return
        }
        
        // login success
        loggedInUserId = user.id.uuidString
    }
}

#Preview {
    LoginView()
}
