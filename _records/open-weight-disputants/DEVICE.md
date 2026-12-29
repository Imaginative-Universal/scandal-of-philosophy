# Steps on the machine

For the session that runs the first stage on the computer with the graphics card. Read `protocol.md` first. It fixes what is run and how it is scored, and nothing in it may be changed on the machine. If a step below cannot be done as written, stop and report what you found.

## Rules

1. Work only inside `I:\scandal-disputation-models`. Create nothing and change nothing elsewhere, with the one exception in rule 3.
2. Do not close, stop or restart ComfyUI or any other program that you did not start. Do not use or change ComfyUI's Python. Do not touch `I:\scandal-training-dates`.
3. The one permitted request to ComfyUI is the one that asks it to unload its models: a POST to its `/free` address with the body `{"unload_models": true, "free_memory": true}`. ComfyUI usually listens on `http://127.0.0.1:8188`; confirm the port from its process before sending.
4. Check the card with `nvidia-smi` before every model load. If a process that is not ComfyUI and not yours holds memory on the card, stop and report: another job may be running.
5. The model server listens on `127.0.0.1` only. Nothing is uploaded or pushed anywhere, and no prompt or reply is sent to any service.
6. No sign-in is needed for the downloads. If one asks for a token or an agreement, stop and report.
7. Install nothing system-wide. llama.cpp is an unzipped folder. Do not build anything from source without asking.
8. Stop only processes that you started, by their process id.

## 1. Folder and record

```
mkdir I:\scandal-disputation-models
cd /d I:\scandal-disputation-models
git clone --depth 1 --filter=blob:none --sparse --branch claude/project-thread-x8joeb https://github.com/Imaginative-Universal/scandal-of-philosophy.git repo
git -C repo sparse-checkout set _records/open-weight-disputants _records/disputation-calibration
git -C repo log -1 --format=%H
```

Report the commit hash. The scripts are in `repo\_records\open-weight-disputants` (called the record folder below). They need Python 3.8 or later and nothing else; the default Python on the machine will do.

## 2. The program

Download the newest release of llama.cpp for Windows with CUDA from `https://github.com/ggml-org/llama.cpp/releases` (the `llama-...-bin-win-cuda-...-x64.zip` asset and the matching `cudart-...` asset) and unzip both into `I:\scandal-disputation-models\llama`. Record the release tag.

## 3. The models

```
hf download meta-models/Muse-Glimmer-1.5-30B-GGUF Muse-Glimmer-1.5-30B-INT4-Q4_K.gguf --local-dir I:\scandal-disputation-models\models\glimmer
hf download unsloth/Qwen4-35B-A3B-GGUF --include "UD-Q4_K_XL/*" --local-dir I:\scandal-disputation-models\models\qwen4
```

Check that the three files have exactly the sizes given in `models.json`. Do not download the vision or draft files.

## 4. One model at a time

For Glimmer first, then Qwen4:

1. Check the card (rule 4), then ask ComfyUI to unload (rule 3) and confirm with `nvidia-smi` that about 30 GB are free.
2. Start the server and note its process id.

   Glimmer:
   ```
   llama\llama-server.exe -m models\glimmer\Muse-Glimmer-1.5-30B-INT4-Q4_K.gguf -ngl 999 -fa on --jinja -c 65536 -np 1 --host 127.0.0.1 --port 8080
   ```
   Qwen4 (the second file is found by itself; `-ot` keeps its lookup table in ordinary memory):
   ```
   llama\llama-server.exe -m models\qwen4\UD-Q4_K_XL\Qwen4-35B-A3B-UD-Q4_K_XL-00001-of-00002.gguf -ngl 999 -fa on --jinja -c 65536 -np 1 -ot per_layer_token_embd=CPU --host 127.0.0.1 --port 8080
   ```
   If the model does not fit with this context, lower `-ngl` until it does before lowering `-c`, and record what you used.
3. In the record folder: `python local.py glimmer probe` (or `qwen4`). It must print `probe passed`, and the number of reasoning words should differ between the settings. If every setting reasons the same amount, the server is ignoring the setting: find out from the server's log and the model's chat template how the setting is passed, change only `effort_fields` in `models.json`, and record the change. If the reply text contains the model's reasoning, fix that with the server's options before going on.
4. `python stage1.py glimmer all`. It takes one call at a time and can be started again after an interruption. If it stops with a server error, fix the server and start the same command again.
5. `python score_open.py glimmer` and keep the printed tables.
6. Stop the server by its process id.

With Qwen4 still loaded after its own run, also run `python stage1.py qwen4 rule glimmer high-s1`. Then, if time allows, load Glimmer once more for `python stage1.py glimmer rule qwen4 high-s1`, and run `score_open.py` again for both.

If Glimmer does not load or writes nonsense under the released llama.cpp, use the fallbacks of `protocol.md` in their order and record which one ran. For Meta's `muse-inference`, make a `uv` environment inside the folder, check that its server offers the chat-completions protocol on `127.0.0.1`, and put its address in `models.json`.

If one model's run passes six hours, let the current part finish, stop, and report.

## 5. Report

Send back: the commit hash, the llama.cpp tag, the exact server commands, the probe output, the tables printed by `score_open.py` for both models, tokens a second and total time from `calls.jsonl`, and every point at which you departed from these steps or from the protocol. Leave all files where they are: `out\`, `calls.jsonl` and `scores-*.json` in the record folder are read from the cloud afterward. Leave ComfyUI running as you found it.
