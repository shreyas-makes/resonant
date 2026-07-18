import SwiftUI
import AppKit
import UniformTypeIdentifiers

struct ContentView: View {
    @State private var references = Reference.quietArchive
    @State private var compiled: CompiledAesthetic?
    @State private var isImporting = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 28) {
                    header
                    Button {
                        isImporting = true
                    } label: {
                        Label("Add reference images", systemImage: "photo.on.rectangle.angled")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding(16)
                            .overlay(Rectangle().stroke(.black))
                    }
                    .fileImporter(isPresented: $isImporting, allowedContentTypes: [.image], allowsMultipleSelection: true) { result in
                        if case let .success(urls) = result { add(urls) }
                    }
                    ForEach($references) { $reference in
                        ReferenceCard(reference: $reference)
                    }
                    compileButton
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 36)
            }
            .background(Color(red: 0.96, green: 0.94, blue: 0.89))
            .navigationDestination(isPresented: Binding(
                get: { compiled != nil },
                set: { if !$0 { compiled = nil } }
            )) {
                if let compiled {
                    CompiledView(aesthetic: compiled)
                }
            }
        }
        .tint(.black)
    }

    private func add(_ urls: [URL]) {
        for url in urls {
            let accessing = url.startAccessingSecurityScopedResource()
            defer { if accessing { url.stopAccessingSecurityScopedResource() } }
            guard let data = try? Data(contentsOf: url) else { continue }
            references.append(Reference(
                id: (references.map(\.id).max() ?? 0) + 1,
                title: url.deletingPathExtension().lastPathComponent,
                source: "File",
                annotation: "What should Resonant learn from this image?",
                palette: [Color(white: 0.25), Color(white: 0.8)],
                imageData: data,
                contributions: [.typography]
            ))
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("RESONANT / 001")
                .font(.caption.monospaced())
                .foregroundStyle(.secondary)
                .padding(.top, 20)
            Text("Quiet\nArchive")
                .font(.system(size: 54, weight: .medium, design: .serif))
                .tracking(-2)
                .lineSpacing(-8)
            Text("Build interfaces that feel collected, calm and inevitable — never generated.")
                .font(.title3)
                .foregroundStyle(.secondary)
                .padding(.top, 4)
            HStack(spacing: 8) {
                Label("LOCAL", systemImage: "internaldrive")
                Text("•")
                Text("\(references.filter(\.isIncluded).count) EVIDENCE")
            }
            .font(.caption.monospaced().weight(.semibold))
            .padding(.top, 8)
        }
    }

    private var compileButton: some View {
        Button {
            compiled = AestheticCompiler.compile(name: "Quiet Archive", references: references)
        } label: {
            HStack {
                Text("Compile aesthetic")
                Spacer()
                Image(systemName: "arrow.right")
            }
            .font(.headline)
            .foregroundStyle(.white)
            .padding(20)
            .background(.black)
        }
        .disabled(!references.contains(where: \.isIncluded))
        .opacity(references.contains(where: \.isIncluded) ? 1 : 0.35)
        .accessibilityIdentifier("compile-aesthetic")
    }
}

private struct ReferenceCard: View {
    @Binding var reference: Reference

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(alignment: .top) {
                referenceImage
                VStack(alignment: .leading, spacing: 5) {
                    Text(reference.source.uppercased())
                        .font(.caption2.monospaced())
                        .foregroundStyle(.secondary)
                    Text(reference.title)
                        .font(.title2.bold())
                    TextField("Your judgement", text: $reference.annotation, axis: .vertical)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .lineLimit(2...4)
                }
                Spacer(minLength: 0)
                Toggle("Include \(reference.title)", isOn: $reference.isIncluded)
                    .labelsHidden()
            }

            Divider()
            HStack {
                Text("CONTRIBUTES")
                    .font(.caption2.monospaced().weight(.semibold))
                    .foregroundStyle(.secondary)
                Spacer()
                HStack(spacing: 6) {
                    ForEach(Contribution.allCases) { role in
                        Toggle(isOn: Binding(
                            get: { reference.contributions.contains(role) },
                            set: { selected in
                                if selected {
                                    reference.contributions.insert(role)
                                } else {
                                    reference.contributions.remove(role)
                                }
                            }
                        )) {
                            Label(role.rawValue, systemImage: role.icon)
                        }
                        .toggleStyle(.button)
                        .disabled(reference.contributions == [role])
                    }
                }
            }
        }
        .padding(18)
        .background(.white.opacity(reference.isIncluded ? 0.85 : 0.35))
        .overlay(Rectangle().stroke(.black.opacity(0.12)))
        .animation(.easeOut(duration: 0.2), value: reference.isIncluded)
    }

    @ViewBuilder
    private var referenceImage: some View {
        if let data = reference.imageData, let image = NSImage(data: data) {
            Image(nsImage: image)
                .resizable()
                .scaledToFill()
                .frame(width: 92, height: 112)
                .clipped()
        } else {
            LinearGradient(colors: reference.palette, startPoint: .topLeading, endPoint: .bottomTrailing)
                .frame(width: 92, height: 112)
                .overlay(alignment: .bottomLeading) {
                    Text(String(format: "%02d", reference.id))
                        .font(.caption.monospaced().bold())
                        .foregroundStyle(.white)
                        .padding(8)
                }
        }
    }
}

private struct CompiledView: View {
    let aesthetic: CompiledAesthetic
    @State private var copied = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 28) {
                VStack(alignment: .leading, spacing: 8) {
                    Label("COMPILED LOCALLY", systemImage: "checkmark.seal.fill")
                        .font(.caption.monospaced().bold())
                        .foregroundStyle(Color(red: 0.55, green: 0.12, blue: 0.08))
                    Text(aesthetic.name)
                        .font(.system(size: 42, weight: .medium, design: .serif))
                    Text("Executable guidance, backed by \(aesthetic.evidence.count) pieces of evidence.")
                        .foregroundStyle(.secondary)
                }
                section("PRINCIPLES", rows: aesthetic.principles)
                tokenSection
                section("AVOID", rows: aesthetic.avoidances)
                section("EVIDENCE", rows: aesthetic.evidence.map { "\($0.title) · \(contributionNames($0))" })
                Button {
                    NSPasteboard.general.clearContents()
                    NSPasteboard.general.setString(aesthetic.markdown, forType: .string)
                    copied = true
                } label: {
                    Label(copied ? "Copied guidance" : "Copy for an agent", systemImage: copied ? "checkmark" : "doc.on.doc")
                        .frame(maxWidth: .infinity)
                        .padding(18)
                        .background(.black)
                        .foregroundStyle(.white)
                }
            }
            .padding(20)
            .padding(.bottom, 28)
        }
        .background(Color(red: 0.96, green: 0.94, blue: 0.89))
        .navigationTitle("Compiled")
    }

    private func section(_ title: String, rows: [String]) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title).font(.caption.monospaced().bold()).foregroundStyle(.secondary)
            ForEach(Array(rows.enumerated()), id: \.offset) { index, row in
                HStack(alignment: .top, spacing: 12) {
                    Text(String(format: "%02d", index + 1)).font(.caption.monospaced()).foregroundStyle(.secondary)
                    Text(row).font(.body)
                }
            }
        }
    }

    private func contributionNames(_ reference: Reference) -> String {
        Contribution.allCases
            .filter { reference.contributions.contains($0) }
            .map(\.rawValue)
            .joined(separator: ", ")
    }

    private var tokenSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("TOKENS").font(.caption.monospaced().bold()).foregroundStyle(.secondary)
            ForEach(Array(aesthetic.tokens.enumerated()), id: \.offset) { _, token in
                HStack {
                    Text(token.0).font(.subheadline.monospaced())
                    Spacer()
                    Text(token.1).font(.subheadline.monospaced().bold())
                }
                .padding(.vertical, 6)
                Divider()
            }
        }
    }
}

extension CompiledAesthetic: Hashable {
    static func == (lhs: Self, rhs: Self) -> Bool { lhs.markdown == rhs.markdown }
    func hash(into hasher: inout Hasher) { hasher.combine(markdown) }
}
