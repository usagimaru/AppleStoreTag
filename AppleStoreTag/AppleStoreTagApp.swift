//
//  AppleStoreTagApp.swift
//  AppleStoreTag
//
//  Created by usagimaru on 2026/02/20.
//

import SwiftUI

@main
struct AppleStoreTagApp: App {
	var body: some Scene {
		WindowGroup {
			ProductTag(productName: "MacBook Pro",
					   productSecondaryLabel: "16インチ",
					   productColors: [
						ProductColor(border: .black,
									 fill: .black.opacity(0.8)),
						ProductColor(border: .black.opacity(0.8),
									 fill: .gray.opacity(0.4)),
					   ],
					   isNew: true)
		}
    }
}
