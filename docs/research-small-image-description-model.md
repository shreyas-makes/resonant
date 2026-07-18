# Small open-weight model for reference-image descriptions

Date: 2026-07-18

## Recommendation

Use [`HuggingFaceTB/SmolVLM-256M-Instruct`](https://huggingface.co/HuggingFaceTB/SmolVLM-256M-Instruct), with the 4-bit MLX conversion [`mlx-community/SmolVLM-256M-Instruct-4bit`](https://huggingface.co/mlx-community/SmolVLM-256M-Instruct-4bit) for the on-device prototype.

This is the smallest practical fit for Resonant because it is:

- a promptable image-to-text model, so Resonant can request design-specific observations rather than a generic caption;
- 256M parameters, Apache-2.0 licensed, and explicitly intended for image description and on-device use;
- about 513 MB for the official safetensors checkpoint and about 145 MB for the community 4-bit MLX weights, based on the Hub file metadata;
- based on the `idefics3` architecture, which the MLX team's [`mlx-swift-lm`](https://github.com/ml-explore/mlx-swift-lm) lists as supported. Its Swift examples include an iOS 17+/macOS 14+ VLM app that loads Hugging Face models.

This establishes a plausible native iOS route, not proof that this exact community checkpoint runs correctly on a physical iPhone. The community quantization is a deployment artifact, not the source of truth: pin the official Hugging Face model ID and licence in product documentation, then validate output quality, peak memory, thermal behaviour, and launch time on the oldest supported device before shipping.

## Suggested output contract

Ask for observable evidence, not taste or recommendations:

> Describe only what is visibly present in this design reference. Return concise observations for composition, typography, colour, texture/material, imagery, spacing, and mood. Do not infer the creator's intent. If a category is not visible, say unknown.

Keep the generated description separate from the designer's annotation. The model supplies a draft observation; it should not overwrite the human judgement that Resonant compiles.

## Alternatives considered

| Model | Size and licence | Strength | Why it is not the first choice |
|---|---|---|---|
| [`microsoft/Florence-2-base-ft`](https://huggingface.co/microsoft/Florence-2-base-ft) | 0.23B, MIT; about 463 MB fp16 weights | Purpose-built `<CAPTION>`, `<DETAILED_CAPTION>`, and `<MORE_DETAILED_CAPTION>` tasks; the model card reports 140.0 COCO and 116.7 NoCaps CIDEr for the fine-tuned base model | Better fallback for generic caption quality, but it does not accept Resonant's requested schema as naturally as an instruction VLM, and its primary sources provide no first-party Swift/iOS deployment path |
| [`apple/FastVLM-0.5B`](https://huggingface.co/apple/FastVLM-0.5B) | 0.5B, Apple AMLR licence | Apple provides an iOS 18.2+ demo and calls the 0.5B variant suitable for mobile | The model licence restricts use to research and explicitly excludes product development and commercial products |
| Larger 1B-3B VLMs | 1B+ | Usually better reasoning and richer descriptions | Unnecessary until a test set shows the 256M model misses important visual evidence |

## Minimal validation before integration

Run the recommended model over the images in `references/` using the prompt above. Have one designer score each result on four binary checks:

1. names the dominant composition;
2. captures visible type, colour, and texture without invention;
3. does not confuse depicted content with design treatment;
4. gives useful evidence for a human annotation.

If fewer than 80% of the references pass all four checks, test Florence-2-base-ft next. Only move to a larger model after both small models fail the same corpus.

## Primary sources

- Hugging Face model card, SmolVLM-256M-Instruct: parameter class, Apache-2.0 licence, supported tasks, on-device intent, and under-1-GB single-image inference claim: <https://huggingface.co/HuggingFaceTB/SmolVLM-256M-Instruct>
- Hugging Face Hub API, SmolVLM checkpoint file metadata: <https://huggingface.co/api/models/HuggingFaceTB/SmolVLM-256M-Instruct?blobs=true>
- Hugging Face Hub API, 4-bit MLX conversion file metadata: <https://huggingface.co/api/models/mlx-community/SmolVLM-256M-Instruct-4bit?blobs=true>
- Apple MLX Swift LM, supported VLM architectures and model loading: <https://github.com/ml-explore/mlx-swift-lm/tree/main/Libraries/MLXVLM>
- Apple MLX Swift examples, iOS 17+/macOS 14+ VLM application: <https://github.com/ml-explore/mlx-swift-examples/tree/main/Applications/MLXChatExample>
- Microsoft Florence-2 model card: model sizes, MIT licence, caption tasks, and benchmarks: <https://huggingface.co/microsoft/Florence-2-base-ft>
- Apple FastVLM repository: mobile variants and iOS demo: <https://github.com/apple/ml-fastvlm>
- Apple FastVLM model licence: research-only restriction: <https://github.com/apple/ml-fastvlm/blob/main/LICENSE_MODEL>
