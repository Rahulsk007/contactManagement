//
//  FileManagerProperties.swift
//  ContactManagement
//
//  Created by Developer on 30/12/26.
//

import Foundation

let fileManager = FileManager.default

let userImageFolderName = "User Images"

var userImageDirectory: URL? {
    do {
        let documentsDirectory = try fileManager.url(for: .documentDirectory,
                                                     in: .userDomainMask,
                                                     appropriateFor: nil,
                                                     create: false)
        
        let userImagePath = documentsDirectory.appending(component: userImageFolderName).path(percentEncoded: false)
        
        return URL(string: userImagePath)
    } catch {
        return nil
    }
}
