import SwiftUI
import AppKit
import UniformTypeIdentifiers

private enum Afterimage {
    static let ink = Color(red: 0.157, green: 0.165, blue: 0.145)
    static let moss = Color(red: 0.247, green: 0.271, blue: 0.208)
    static let ember = Color(red: 0.800, green: 0.392, blue: 0.098)
    static let marigold = Color(red: 0.890, green: 0.600, blue: 0.149)
    static let mist = Color(red: 0.886, green: 0.918, blue: 0.906)
    static let chalk = Color(red: 0.965, green: 0.961, blue: 0.937)
    static let straw = Color(red: 0.851, green: 0.784, blue: 0.635)
}

struct ContentView: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var references = Reference.quietArchive
    @State private var selectedReferenceID = Reference.quietArchive.first?.id
    @State private var compiled: CompiledAesthetic?
    @State private var compileError: String?
    @State private var isCompiling = false

    var body: some View {
        Group {
            if let compiled {
                CompiledView(aesthetic: compiled) {
                    self.compiled = nil
                }
            } else {
                workspace
            }
        }
        .tint(Afterimage.ember)
        .foregroundStyle(Afterimage.ink)
        .frame(minWidth: 900, minHeight: 640)
    }

    private var workspace: some View {
        NavigationSplitView {
            sidebar
                .navigationSplitViewColumnWidth(min: 220, ideal: 260, max: 320)
        } content: {
            referenceCanvas
                .navigationSplitViewColumnWidth(min: 360, ideal: 620)
        } detail: {
            inspector
                .navigationSplitViewColumnWidth(min: 280, ideal: 340, max: 420)
        }
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Quiet Archive")
                    .font(.system(size: 15, weight: .semibold))
            }
        }
    }

    private var sidebar: some View {
        VStack(alignment: .leading, spacing: 24) {
            VStack(alignment: .leading, spacing: 8) {
                Text("AESTHETIC")
                    .font(.system(size: 11, weight: .semibold).monospaced())
                    .tracking(1.2)
                    .foregroundStyle(Afterimage.moss)
                Text("Quiet Archive")
                    .font(.system(size: 24, weight: .bold))
                Text("\(includedCount) of \(references.count) references included")
                    .font(.system(size: 13))
                    .foregroundStyle(Afterimage.moss)
            }

            VStack(alignment: .leading, spacing: 12) {
                Text("References")
                    .font(.system(size: 15, weight: .semibold))

                ScrollView {
                    LazyVStack(spacing: 8) {
                        ForEach(references) { reference in
                            Button {
                                selectedReferenceID = reference.id
                            } label: {
                                ReferenceSidebarRow(
                                    reference: reference,
                                    isSelected: selectedReferenceID == reference.id
                                )
                            }
                            .buttonStyle(.plain)
                            .accessibilityLabel("Select \(reference.title)")
                        }
                    }
                }
            }

            Button {
                openReferenceImages()
            } label: {
                Label("Add reference images", systemImage: "plus")
                    .font(.system(size: 13, weight: .semibold))
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.bordered)
            .controlSize(.large)
            .accessibilityIdentifier("add-reference-images")
        }
        .padding(24)
        .background(Afterimage.mist)
    }

    @ViewBuilder
    private var referenceCanvas: some View {
        if let reference = selectedReference {
            VStack(alignment: .leading, spacing: 16) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("SELECTED REFERENCE")
                        .font(.system(size: 11, weight: .semibold).monospaced())
                        .tracking(1.2)
                        .foregroundStyle(Afterimage.moss)
                    Text(reference.title)
                        .font(.system(size: 28, weight: .bold))
                }

                ReferenceImage(reference: reference, fit: true)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color.white)

                HStack(alignment: .firstTextBaseline, spacing: 12) {
                    Text("Observation")
                        .font(.system(size: 11, weight: .semibold).monospaced())
                        .foregroundStyle(Afterimage.moss)
                    Text(reference.annotation)
                        .font(.system(size: 15))
                        .lineLimit(2)
                }
                .padding(16)
                .background(Afterimage.chalk)
                .clipShape(RoundedRectangle(cornerRadius: 8))
            }
            .padding(32)
            .background(Color.white)
        } else {
            EmptyPane(
                title: "Select a reference",
                systemImage: "photo",
                description: "Choose a reference to inspect its image and judgement."
            )
            .background(Color.white)
        }
    }

    @ViewBuilder
    private var inspector: some View {
        if let binding = selectedReferenceBinding {
            VStack(spacing: 0) {
                ReferenceInspector(reference: binding)
                    .id(binding.wrappedValue.id)
                    .transition(.opacity)
                    .animation(reduceMotion ? nil : .easeOut(duration: 0.18), value: selectedReferenceID)
                Divider()
                compileButton
                    .padding(24)
            }
            .background(Afterimage.chalk)
        } else {
            EmptyPane(
                title: "No reference selected",
                systemImage: "sidebar.right",
                description: "Choose a reference to edit its judgement."
            )
                .background(Afterimage.chalk)
        }
    }

    private var compileButton: some View {
        VStack(alignment: .leading, spacing: 8) {
            Button {
                describeAndCompile()
            } label: {
                HStack(spacing: 8) {
                    if isCompiling {
                        ProgressView().controlSize(.small)
                        Text("Describing and compiling…")
                    } else {
                        Text("Compile aesthetic")
                    }
                    Image(systemName: "arrow.right")
                }
                    .font(.system(size: 13, weight: .semibold))
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .tint(Afterimage.ink)
            .controlSize(.large)
            .disabled(includedCount == 0 || isCompiling)
            .help(includedCount == 0 ? "Include at least one reference" : "Compile included references")
            .accessibilityIdentifier("compile-aesthetic")

            if let compileError {
                Text(compileError)
                    .font(.system(size: 12))
                    .foregroundStyle(.red)
            }
        }
    }

    private var includedCount: Int {
        references.filter(\.isIncluded).count
    }

    private func describeAndCompile() {
        isCompiling = true
        compileError = nil

        Task { @MainActor in
            do {
                for index in references.indices where references[index].isIncluded {
                    guard references[index].machineDescription == nil,
                          let imageData = references[index].imageData else { continue }
                    references[index].machineDescription = try await ReferenceDescriber.shared.describe(imageData)
                }

                let aesthetic = AestheticCompiler.compile(name: "Quiet Archive", references: references)
                try AestheticCatalog.publish(aesthetic)
                compiled = aesthetic
            } catch {
                compileError = "Description or save failed: \(error.localizedDescription)"
            }
            isCompiling = false
        }
    }

    private var selectedReference: Reference? {
        references.first { $0.id == selectedReferenceID }
    }

    private var selectedReferenceBinding: Binding<Reference>? {
        guard let id = selectedReferenceID,
              let index = references.firstIndex(where: { $0.id == id }) else { return nil }
        return $references[index]
    }

    private func openReferenceImages() {
        let panel = NSOpenPanel()
        panel.allowedContentTypes = [.image]
        panel.allowsMultipleSelection = true
        panel.canChooseDirectories = false
        panel.begin { response in
            guard response == .OK else { return }
            importReferences(.success(panel.urls))
        }
    }

    private func importReferences(_ result: Result<[URL], Error>) {
        guard case let .success(urls) = result else { return }

        for url in urls {
            let accessing = url.startAccessingSecurityScopedResource()
            defer { if accessing { url.stopAccessingSecurityScopedResource() } }
            guard let data = try? Data(contentsOf: url) else { continue }

            let id = (references.map(\.id).max() ?? 0) + 1
            references.append(Reference(
                id: id,
                title: url.deletingPathExtension().lastPathComponent,
                source: "Imported image",
                annotation: "What should Resonant learn from this image?",
                palette: [Afterimage.marigold, Afterimage.moss],
                imageData: data,
                contribution: .colour
            ))
            selectedReferenceID = id
        }
    }
}

private struct ReferenceSidebarRow: View {
    let reference: Reference
    let isSelected: Bool

    var body: some View {
        HStack(spacing: 12) {
            ReferenceImage(reference: reference, fit: false)
                .frame(width: 52, height: 64)
                .clipShape(RoundedRectangle(cornerRadius: 6))
                .saturation(reference.isIncluded ? 1 : 0.15)

            VStack(alignment: .leading, spacing: 4) {
                Text(reference.title)
                    .font(.system(size: 14, weight: .semibold))
                    .lineLimit(1)
                Text(reference.isIncluded ? reference.contribution.rawValue : "Excluded")
                    .font(.system(size: 12))
                    .foregroundStyle(Afterimage.moss)
            }
            Spacer(minLength: 0)
            if reference.isIncluded {
                Image(systemName: "checkmark")
                    .font(.system(size: 11, weight: .bold))
                    .foregroundStyle(Afterimage.ember)
                    .accessibilityHidden(true)
            }
        }
        .padding(12)
        .background(isSelected ? Color.white : Color.clear)
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .stroke(isSelected ? Afterimage.ember : Color.clear, lineWidth: 2)
        }
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .contentShape(Rectangle())
    }
}

private struct ReferenceInspector: View {
    @Binding var reference: Reference
    @State private var isDescribing = false
    @State private var descriptionError: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            VStack(alignment: .leading, spacing: 8) {
                Text("INSPECTOR")
                    .font(.system(size: 11, weight: .semibold).monospaced())
                    .tracking(1.2)
                    .foregroundStyle(Afterimage.moss)
                Text("What matters here?")
                    .font(.system(size: 24, weight: .bold))
                Text("Describe the quality worth carrying forward.")
                    .font(.system(size: 13))
                    .foregroundStyle(Afterimage.moss)
            }

            TextEditor(text: $reference.annotation)
                .font(.system(size: 15))
                .scrollContentBackground(.hidden)
                .padding(8)
                .frame(minHeight: 132)
                .background(Color.white)
                .overlay {
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Afterimage.straw)
                }
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .accessibilityLabel("Judgement for \(reference.title)")

            if let imageData = reference.imageData {
                VStack(alignment: .leading, spacing: 8) {
                    Button {
                        describe(imageData)
                    } label: {
                        if isDescribing {
                            ProgressView()
                                .controlSize(.small)
                            Text("Describing on device…")
                        } else {
                            Label("Describe image on device", systemImage: "text.viewfinder")
                        }
                    }
                    .disabled(isDescribing)
                    .accessibilityIdentifier("describe-reference")

                    if let descriptionError {
                        Text(descriptionError)
                            .font(.system(size: 12))
                            .foregroundStyle(.red)
                    } else if let description = reference.machineDescription {
                        ScrollView {
                            Text(description)
                                .font(.system(size: 13))
                                .foregroundStyle(Afterimage.moss)
                                .textSelection(.enabled)
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        .frame(maxHeight: 180)
                    } else {
                        Text("The model downloads once, then runs locally. Its description stays separate from your judgement.")
                            .font(.system(size: 12))
                            .foregroundStyle(Afterimage.moss)
                    }
                }
            }

            VStack(alignment: .leading, spacing: 8) {
                Text("Contributes to")
                    .font(.system(size: 13, weight: .semibold))
                Picker("Contribution", selection: $reference.contribution) {
                    ForEach(Contribution.allCases) { role in
                        Text(role.rawValue).tag(role)
                    }
                }
                .labelsHidden()
                .pickerStyle(.segmented)
            }

            Divider()

            Toggle("Include in compilation", isOn: $reference.isIncluded)
                .font(.system(size: 13, weight: .semibold))

            Spacer()

            VStack(alignment: .leading, spacing: 4) {
                Text(reference.source.uppercased())
                    .font(.system(size: 11, weight: .semibold).monospaced())
                    .foregroundStyle(Afterimage.moss)
                Text("Changes are compiled locally.")
                    .font(.system(size: 12))
                    .foregroundStyle(Afterimage.moss)
            }
        }
        .padding(24)
        .background(Afterimage.chalk)
    }

    private func describe(_ imageData: Data) {
        isDescribing = true
        descriptionError = nil

        Task { @MainActor in
            do {
                reference.machineDescription = try await ReferenceDescriber.shared.describe(imageData)
            } catch {
                descriptionError = error.localizedDescription
            }
            isDescribing = false
        }
    }
}

private struct ReferenceImage: View {
    let reference: Reference
    let fit: Bool

    var body: some View {
        Group {
            if let data = reference.imageData, let image = NSImage(data: data) {
                Image(nsImage: image)
                    .resizable()
                    .aspectRatio(contentMode: fit ? .fit : .fill)
            } else {
                LinearGradient(
                    colors: reference.palette,
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .overlay(alignment: .bottomLeading) {
                    Text(String(format: "%02d", reference.id))
                        .font(.system(size: 11, weight: .bold).monospaced())
                        .foregroundStyle(.white)
                        .padding(8)
                }
            }
        }
        .clipped()
        .accessibilityLabel(reference.title)
    }
}

private struct EmptyPane: View {
    let title: String
    let systemImage: String
    let description: String

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: systemImage)
                .font(.system(size: 32))
                .foregroundStyle(Afterimage.ember)
            Text(title)
                .font(.system(size: 20, weight: .bold))
            Text(description)
                .font(.system(size: 13))
                .foregroundStyle(Afterimage.moss)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(32)
    }
}

private struct CompiledView: View {
    let aesthetic: CompiledAesthetic
    let close: () -> Void
    @State private var copied = false

    var body: some View {
        NavigationSplitView {
            VStack(alignment: .leading, spacing: 24) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("COMPILED LOCALLY")
                        .font(.system(size: 11, weight: .semibold).monospaced())
                        .tracking(1.2)
                        .foregroundStyle(Afterimage.moss)
                    Text(aesthetic.name)
                        .font(.system(size: 28, weight: .bold))
                    Text("\(aesthetic.evidence.count) references support this guidance")
                        .font(.system(size: 13))
                        .foregroundStyle(Afterimage.moss)
                }

                VStack(alignment: .leading, spacing: 8) {
                    Text("Evidence")
                        .font(.system(size: 15, weight: .semibold))
                    ForEach(aesthetic.evidence) { reference in
                        HStack(spacing: 8) {
                            Circle()
                                .fill(Afterimage.ember)
                                .frame(width: 6, height: 6)
                            Text(reference.title)
                                .font(.system(size: 13, weight: .medium))
                            Spacer()
                            Text(reference.contribution.rawValue)
                                .font(.system(size: 11).monospaced())
                                .foregroundStyle(Afterimage.moss)
                        }
                        .padding(.vertical, 4)
                    }
                }
                Spacer()
                copyButton
            }
            .padding(24)
            .background(Afterimage.mist)
            .navigationSplitViewColumnWidth(min: 240, ideal: 280, max: 340)
        } detail: {
            ScrollView {
                VStack(alignment: .leading, spacing: 32) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Compiled guidance")
                            .font(.system(size: 32, weight: .bold))
                        Text("Structured direction, with the evidence still attached.")
                            .font(.system(size: 15))
                            .foregroundStyle(Afterimage.moss)
                    }

                    guidanceSection("Principles", rows: aesthetic.principles)
                    tokenSection
                    guidanceSection("Avoid", rows: aesthetic.avoidances)
                    evidenceSection
                }
                .frame(maxWidth: 720, alignment: .leading)
                .padding(48)
            }
            .background(Color.white)
        }
        .toolbar {
            ToolbarItem(placement: .navigation) {
                Button(action: close) {
                    Label("Back to references", systemImage: "chevron.left")
                }
            }
        }
    }

    private var copyButton: some View {
        Button {
            NSPasteboard.general.clearContents()
            NSPasteboard.general.setString(aesthetic.markdown, forType: .string)
            copied = true
        } label: {
            HStack(spacing: 8) {
                Text(copied ? "Copied guidance" : "Copy guidance")
                Spacer()
                Image(systemName: copied ? "checkmark" : "doc.on.doc")
            }
            .font(.system(size: 13, weight: .semibold))
        }
        .buttonStyle(.borderedProminent)
        .tint(Afterimage.ink)
        .controlSize(.large)
    }

    private func guidanceSection(_ title: String, rows: [String]) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(title)
                .font(.system(size: 20, weight: .bold))
            ForEach(Array(rows.enumerated()), id: \.offset) { index, row in
                HStack(alignment: .top, spacing: 12) {
                    Text(String(format: "%02d", index + 1))
                        .font(.system(size: 11, weight: .semibold).monospaced())
                        .foregroundStyle(Afterimage.ember)
                    Text(row)
                        .font(.system(size: 15))
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
    }

    private var tokenSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Tokens")
                .font(.system(size: 20, weight: .bold))
            ForEach(Array(aesthetic.tokens.enumerated()), id: \.offset) { _, token in
                HStack {
                    Text(token.0)
                    Spacer()
                    Text(token.1).fontWeight(.semibold)
                }
                .font(.system(size: 13).monospaced())
                .padding(.vertical, 8)
                Divider()
            }
        }
    }

    private var evidenceSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Evidence trail")
                .font(.system(size: 20, weight: .bold))
            ForEach(aesthetic.evidence) { reference in
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text(reference.title)
                            .font(.system(size: 15, weight: .semibold))
                        Spacer()
                        Text(reference.contribution.rawValue)
                            .font(.system(size: 11).monospaced())
                            .foregroundStyle(Afterimage.moss)
                    }
                    Text("Why it matters")
                        .font(.system(size: 11, weight: .semibold).monospaced())
                        .foregroundStyle(Afterimage.moss)
                    Text(reference.annotation)
                        .font(.system(size: 14))
                    Text("Visible evidence")
                        .font(.system(size: 11, weight: .semibold).monospaced())
                        .foregroundStyle(Afterimage.moss)
                    Text(reference.machineDescription ?? "No on-device observation captured.")
                        .font(.system(size: 14))
                }
                .padding(16)
                .background(Afterimage.chalk)
                .clipShape(RoundedRectangle(cornerRadius: 8))
            }
        }
    }
}
