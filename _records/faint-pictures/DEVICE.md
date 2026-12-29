# Running this on the PC with the graphics card

Work only in `I:\scandal-faint-pictures` and in a clone of this repository there. Leave ComfyUI open and leave its Python alone.

1. Clone sparsely (`_records/faint-pictures` only), branch `claude/project-thread-21192j`. Set `core.autocrlf false`.
2. `uv venv --python 3.12`, then install torch with CUDA, torchvision, transformers, accelerate, pillow, numpy, scipy, huggingface_hub. Keep the Hugging Face cache and all downloads in the folder above.
3. Download `Qwen/Qwen3.5-2B`, `Qwen/Qwen3.5-4B`, `google/gemma-3-4b-it`, `google/gemma-3-12b-it`, `facebook/convnextv2-tiny-22k-224` (skip duplicate `.bin` files), and from `neuronpedia/jacobian-lens` the files `qwen3.5-2b/jlens/...`, `qwen3.5-4b/jlens/Salesforce-wikitext/Qwen3.5-4B_jacobian_lens.pt`, `gemma-3-4b-it/jlens/...`, `gemma-3-12b-it/jlens/...`. Gemma needs the account's acceptance of Google's license. If that is missing, stop and say so.
4. Ask ComfyUI to unload its models: POST `{"unload_models": true, "free_memory": true}` to `127.0.0.1:8188/free`. If a job is queued or running there, wait.
5. `selftest` for all five systems (names `qwen2b`, `qwen4b`, `gemma4b`, `gemma12b`, `convnext`; leave `--lens` out for convnext). STOP and report the JSON files.
6. After a go-ahead: `choose`, then `sweep` and `report` for each system. Lower `--batch` if memory runs out.
7. Commit `chosen.json` and `results/` as `Claude <noreply@anthropic.com>` and push to the branch.
