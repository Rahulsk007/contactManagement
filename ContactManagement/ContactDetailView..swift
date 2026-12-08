//
//  ContactDetailView..swift
//  ContactManagement
//
//  Created by Sk Sahabuddin on 20/11/26.
//



import SwiftUI
import SwiftData

struct ContactDetailView: View {
    @Environment(\.modelContext) private var context
    
    let contact: ContactModel
    
    var body: some View {
        
        List {
            
            //Name
            Section("Name"){
                Text("First Name: \(contact.firstName)")
                Text("Last Name: \(contact.lastName)")
            }
            
            //Phone Number
            Section("Phone Number"){
                ForEach(contact.phoneNumber) {phone in
                    PhoneRow(phone: phone)
                }
                .onDelete(perform: deletePhones)
                
                Button("Add Phone", systemImage: "plus"){
                    addPhone()
                }
            }
            
            //Email
            Section("Email Addresses") {
                ForEach(contact.email) { email in
                    EmailRow(email: email)
                }
                .onDelete(perform: deleteEmails)
                
                Button("Add Email", systemImage: "plus") {
                    addEmail()
                }
            }
        }
        .navigationTitle("Contact")
        .navigationBarTitleDisplayMode(.inline)
       
        
    }
    
    
    private func addPhone() {
        let phone = PhoneNumberModel(number: "")
        contact.phoneNumber.append(phone)
    }
    
    private func addEmail() {
        let email = EmailModel(email: "")
        contact.email.append(email)
    }
    
    
    private func deletePhones(at offsets: IndexSet) {
        let items = offsets.map { contact.phoneNumber[$0] }
        contact.phoneNumber.remove(atOffsets: offsets)
        for item in items {
            context.delete(item)
        }
    }
    
    private func deleteEmails(at offsets: IndexSet) {
        let items = offsets.map { contact.email[$0] }
        contact.email.remove(atOffsets: offsets)
        for item in items {
            context.delete(item)
        }
    }
}


struct PhoneRow: View  {
    
    @Bindable var phone: PhoneNumberModel
    
    var body: some View{
        TextField("Phone Number", text: $phone.number)
            .keyboardType(.phonePad)
    }
}


struct EmailRow: View {
    
    @Bindable var email: EmailModel
    
    var body: some View {
        TextField("Email", text: $email.email)
            .keyboardType(.emailAddress)
            .textInputAutocapitalization(.never)
            .autocorrectionDisabled()
    }
}
