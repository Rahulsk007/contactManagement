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
    
    //After Edit changes are saved in SwiftData
    @Bindable var contact: ContactModel
    
    var body: some View {
        
        List {
            
            //Name
            Section("Name"){
                TextField("First Name", text: $contact.firstName)
                TextField("Last Name", text: $contact.lastName)
            }
            
            //Phone Number
            Section("Phone Number"){
                ForEach(contact.phoneNumber) {phone in
                    PhoneRow(phone: phone)
                }
                .onDelete { offsets in
                    // IndexSet is a special kind of array which contains indexes of elements of an array
                    // offsets in this closure contains the indexes of the elements we want to delete.
                    // In the current scenario, since we are deleting only one element at a time,
                    // offsets will only contain one item.
                    
                    for index in offsets {
                        print(index)
                        
                        let phone = contact.phoneNumber.remove(at: index)
                        context.delete(phone)
                    }
                }
                
                Button("Add Phone", systemImage: "plus"){
                    addPhone()
                }
            }
            
            //Email
            Section("Email Addresses") {
                ForEach(contact.email) { email in
                    EmailRow(email: email)
                }
                .onDelete{ offsets in
                    for index in offsets {
                        print(index)
                        let email = contact.email.remove(at: index)
                        context.delete(email)
                    }
                    
                    
                }
                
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



    //    private func deletePhones(at offsets: IndexSet) {
    // Map is used to convert an array of one type to an array of another type.
    // Here offset, which is of type IndexSet acts as an array of Int.
    // With the help of .map() function, we obtain an array of PhoneNumberModel.
    // In this particular case, since the offsets contain the indexes of the items
    // we want to delete, in order to obtain an array of PhoneNumberModel which contains
    // the items respective to the indexes in offsets, we use the map function.
    //
    //
    // Let's say we have this PhoneNumberModel array -> [1111111, 222222, 3333333]
    //
    // While deleting 222222, offsets will be [1]. 1 is the index of 222222.
    //
    // Now, while using the map function on [1], the map function returns an array
    // of PhoneNumberModel which contains only one item whose value is 222222.
    //
    // [1].map() -> [PhoneNumberModel(222222)]
    //
    //        let items = offsets.map { contact.phoneNumber[$0] }
    //
    //        contact.phoneNumber.remove(atOffsets: offsets)
    //        for item in items {
    //            context.delete(item)
    //        }
    //    }

    //    private func deleteEmails(at offsets: IndexSet) {
    //        let items = offsets.map { contact.email[$0] }
    //        contact.email.remove(atOffsets: offsets)
    //        for item in items {
    //            context.delete(item)
    //        }
    //    }
