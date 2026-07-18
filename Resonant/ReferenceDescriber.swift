import CoreImage
import Foundation
import MLXLMCommon
import MLXLMHuggingFace
import MLXLMTokenizers
import MLXVLM

actor ReferenceDescriber {
    static let shared = ReferenceDescriber()
    static let modelID = "mlx-community/SmolVLM-256M-Instruct-4bit"

    private static let prompt = """
        Describe only what is visibly present in this design reference. Be concise and cover composition, typography, colour, texture or material, imagery, spacing, and mood. Do not infer the creator's intent. If a category is not visible, say unknown.
        """

    private var loadingModel: Task<ModelContainer, Error>?
    private var model: ModelContainer?

    func describe(_ imageData: Data) async throws -> String {
        guard let image = CIImage(data: imageData) else {
            throw DescriptionError.invalidImage
        }

        let session = ChatSession(
            try await loadModel(),
            generateParameters: .init(maxTokens: 220, temperature: 0)
        )
        let description = try await session.respond(to: Self.prompt, image: .ciImage(image))
            .trimmingCharacters(in: .whitespacesAndNewlines)
        guard !description.isEmpty else { throw DescriptionError.emptyResponse }
        return description
    }

    private func loadModel() async throws -> ModelContainer {
        if let model { return model }
        if let loadingModel { return try await loadingModel.value }

        let task = Task {
            try await VLMModelFactory.shared.loadContainer(
                from: HubClient.default,
                using: TokenizersLoader(),
                configuration: .init(id: Self.modelID)
            )
        }
        loadingModel = task
        defer { loadingModel = nil }

        let loaded = try await task.value
        model = loaded
        return loaded
    }
}

private enum DescriptionError: LocalizedError {
    case emptyResponse
    case invalidImage

    var errorDescription: String? {
        switch self {
        case .emptyResponse: "The on-device model returned no description."
        case .invalidImage: "The selected reference is not a readable image."
        }
    }
}
