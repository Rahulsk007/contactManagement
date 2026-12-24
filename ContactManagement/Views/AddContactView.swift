//
//  AddContactView.swift
//  ContactManagement
//
//  Created by Sk Sahabuddin on 24/12/26.
//


import SwiftUI
import SwiftData


struct AddContactView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    
    @State private var firstName = ""
    @State private var lastName = ""
    @State private var phone = ""
    @State private var email = ""
    
    
    var body: some View {
        NavigationStack{
            Form {
                Section("Name"){
                    TextField("First Name" , text: $firstName)
                    TextField("Last Name" , text: $lastName)
                }
                
                
                Section("Phone Number"){
                   TextField("Phone Number" , text: $phone)
                        .keyboardType(.phonePad)
                }
                
                Section("Email") {
                    TextField("Email", text: $email)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                }
                
                
            }
            .navigationTitle("New Contact")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar{
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel"){
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction){
                    Button("DOne"){
                        saveContact()
                    }
                    .disabled(firstName.isEmpty)
                }
            }
        }
    }
    
    private func saveContact() {
        let contact = ContactModel(firstName: firstName, lastName: lastName)
        
        let newPhone = PhoneNumberModel(number: phone)
        contact.phoneNumber.append(newPhone)
        
        let newEmail = EmailModel(email: email)
        contact.email.append(newEmail)
        
        
        context.insert(contact)
        
        dismiss()
    }
}

