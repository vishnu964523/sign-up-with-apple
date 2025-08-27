//
//  ContentView.swift
//  aqbd
//
//  Created by apple on 26/08/25.
//

import SwiftUI
import AuthenticationServices
import LocalAuthentication

struct ContentView: View {
    
//    @State private var apple :Bool = false
//    @State private var appleid : String=""
    @State private var auth :Bool = false
    @State private var showerror :Bool = false
    @State private var errormsg : String = ""
    var body: some View {
        VStack {
            if auth{
                Text("hallo")
                    
            }
            else{
                SignInWithAppleButton(.signIn) {request in
                        request.requestedScopes = [.fullName,.email]
                        
                }onCompletion: { result
                    in
                      handleapplesignin(result)
                }
                .signInWithAppleButtonStyle(.black)
                .frame(height: 40)
                .padding(50)
                
                
                

            }
            Button(action: handleapplesigninbiometrics)
            {
               Text("Sign with apple ")
            }
        
        }
        .alert(isPresented: $showerror) {
            Alert(title: Text("Error"), message: Text(errormsg ?? "Unkown error"), dismissButton: .default(Text("OK")))
        }
        
    }
    func handleapplesignin(_ result: Result<ASAuthorization, Error>){
        switch result{
        case.success(let authorization):
            if let _ = authorization.credential as? ASAuthorizationAppleIDCredential{
                auth = true
                
            }
        case.failure(let error):
            errormsg = error.localizedDescription
            showerror = true
        }
    }
    
    func handleapplesigninbiometrics(){
        
        let context = LAContext()
        var error: NSError?
        
        if context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) {
            let reson = "authentication with face id "
            context .evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: reson) { success, error in
                DispatchQueue.main.async{
                    if success{
                        auth=true
                    }else{
                        errormsg = error?.localizedDescription ?? ""
                        showerror = true
                        
                    }
                    
                }
            }
        }
    }
    
}
#Preview {
    ContentView()
}
