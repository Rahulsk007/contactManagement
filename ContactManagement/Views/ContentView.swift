
import SwiftUI
import SwiftData

struct ContentView: View  {
//    @Environment(\.modelContext) private var context
    
    @State private var searchText = ""
    @State private var showAddContact = false
    
    var body: some View{
        NavigationStack{
            ContactListView(searchText: searchText)
                .navigationTitle("Contacts")
                .searchable(text: $searchText, prompt: "Search Contacts")
                .toolbar{
                    Button("Add Contact" , systemImage: "plus"){
                        self.showAddContact = true
                        print(showAddContact)
                    }
                }
                .sheet(isPresented:  $showAddContact){
                    AddContactView()
                }
        }
        
        
        
            //Sir, I commented out the JSON import because
            //users can now add contacts with the + button.
            //I kept the code (not deleted) in case we need it later.
        
            //        .onAppear{
            //            ContactImportService.importContactsIntoSwiftData(context: context)
            //        }
    }
}


struct ContactListView: View {
    
        //We need this to delete contacts from swiftData
    
    @Environment(\.modelContext) private var context
    
    
    @Query private var contacts: [ContactModel]
    
    init(searchText: String) {
        let predicate = #Predicate<ContactModel> { contact in
            searchText.isEmpty ||
            contact.firstName.localizedStandardContains(searchText) ||
            contact.lastName.localizedStandardContains(searchText)
        }
        
        _contacts = Query(
            filter: predicate,
            sort: \ContactModel.firstName
        )
    }
    var body: some View {
        
        List {
            ForEach(contacts) { contact in
                NavigationLink {
                    ContactDetailView(contact: contact)
                } label: {
                    VStack(alignment: .leading, spacing: 5) {
                        Text("\(contact.firstName) \(contact.lastName)")
                            .font(.headline)
                        Text("\(contact.phoneNumber.count) Phone Number • \(contact.email.count) Email")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
            }
                // Delete Contact by swiped
                // offsets = the positions of the rows we swiped
            .onDelete{ offsets in
                for index in offsets {
                        // Find the contact at that position
                    print(index)
                    let contact = contacts[index]
                    
                        // Delete it from SwiftData.
                        // Its phones and emails are deleted too (because of we use .cascade into ContactModel ).
                    context.delete(contact)
                }
            }
        }
        
    }
}
