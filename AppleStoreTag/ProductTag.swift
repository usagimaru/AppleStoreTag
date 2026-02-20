//
//  ProductTag.swift
//  AppleStoreTag
//
//  Created by usagimaru on 2026/01/29.
//

import SwiftUI

struct ProductColor: Identifiable {
	let id = UUID()
	let border: Color
	let fill: Color
}

struct ProductTag: View {
	@State var productName: String
	@State var productSecondaryLabel: String
	@State var productColors = [ProductColor]()
	@State var isNew: Bool = true
	
	var body: some View {
		VStack {
			Group {
				if isNew {
					Text("New")
						.font(.system(size: 7))
						.fontWeight(.medium)
						.foregroundStyle(.red)
				}
			}
			Text(verbatim: productName)
				.font(.title2)
				.fontWeight(.semibold)
			Text(verbatim: productSecondaryLabel)
				.font(.caption)
				.fontWeight(.medium)
			
			if !productColors.isEmpty {
				Spacer()
					.frame(height: 8)
				HStack(spacing: 3) {
					ForEach(productColors) { color in
						Circle()
							.stroke(color.border, lineWidth: 0.5)
							.fill(color.fill)
					}
				}
				.frame(height: 7.5)
			}
		}
		.foregroundStyle(.primary)
		.padding(.vertical, 28)
		.padding(.horizontal, 42)
		.background {
			GeometryReader { proxy in
				let radius = min(proxy.size.width, proxy.size.height) / 2
				RoundedRectangle(cornerRadius: radius, style: .continuous)
					.foregroundStyle(Color(hue: 200/360, saturation: 0.03, brightness: 1.0))
			}
		}
		.overlay {
			GeometryReader { proxy in
				ZStack {
					let radius = min(proxy.size.width, proxy.size.height) / 2
					RoundedRectangle(cornerRadius: radius, style: .continuous)
						.stroke(.gray, lineWidth: 4)
					RoundedRectangle(cornerRadius: radius, style: .continuous)
						.stroke(.white, lineWidth: 2)
				}
			}
		}
		.compositingGroup()
		.shadow(color: .black.opacity(0.3), radius: 1, y: 1)
		.shadow(color: .black.opacity(0.15), radius: 3, y: 2)
	}
}

#Preview("MacBook Pro") {
	ZStack {
		ProductTag(productName: "MacBook Pro",
				   productSecondaryLabel: "16インチ",
				   productColors: [
					ProductColor(border: .black,
								 fill: .black.opacity(0.8)),
					ProductColor(border: .black.opacity(0.8),
								 fill: .gray.opacity(0.4)),
				   ],
				   isNew: true)
			.padding(100)
			.background {
				Color(hue: 35/360, saturation: 0.42, brightness: 0.95)
			}
	}
}

#Preview("G4 Cube") {
	ZStack {
		ProductTag(productName: "Power Mac G4 Cube",
				   productSecondaryLabel: "450 MHz",
				   productColors: [
					ProductColor(border: .black.opacity(0.8),
								 fill: .gray.opacity(0.4)),
				   ],
				   isNew: true)
		.padding(100)
		.background {
			Color(hue: 35/360, saturation: 0.42, brightness: 0.95)
		}
	}
}

