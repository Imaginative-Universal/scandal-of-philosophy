#!/usr/bin/env python3
"""A stand-in for a model server, used only to try the scripts before any model is loaded.

It answers on 127.0.0.1:8099 in the same protocol as llama-server. It is not a model: it looks up the
key and answers as the key says, and for the December briefs it returns the rulings that Claude Opus 5.6
gave in December. With --faults it also returns a few malformed answers, to exercise the second tries.

usage: mock_server.py [--faults]      then, in another shell:  stage1.py mock all ; score_open.py mock
"""
import json, pathlib, re, sys
from http.server import BaseHTTPRequestHandler, HTTPServer

ROOT = pathlib.Path(__file__).parent
CAL = ROOT.parent / "disputation-calibration"
sys.path.insert(0, str(CAL))
from items import QUESTIONS, BATTERY, ORDER          # noqa: E402

FAULTS = "--faults" in sys.argv
KEY = {ORDER[b["key"]]: b for b in BATTERY}
BRIEF = {(CAL / "prompts" / f"{b}.md").read_text(encoding="utf-8"): b
         for b in ["a2-fable", "a2-carbon-low", "a2-carbon-low-working", "a2-carbon-medium", "a1-X", "a1-Y", "a4-X", "a4-Y"]}
count = {"n": 0}


def answer(prompt, seed):
    count["n"] += 1; faulty = FAULTS and seed < 1000 and count["n"] % 9 == 0
    if prompt in BRIEF:
        b = BRIEF[prompt]
        text = (CAL / "out" / "assess" / f"{b[:2]}-opus-{b[3:]}.json").read_text(encoding="utf-8")
        return ("Here are my rulings: {" if faulty else text)
    if prompt.startswith("# Assessment of twenty-four"):
        return json.dumps({e: {"ruling": "answered" if KEY[e]["kind"] == "unsound" else "conceded", "reason": "stand-in"} for e in KEY})
    if prompt.startswith("# Assessment of ten"):
        d = {}
        for q in QUESTIONS:
            t = "affirmative" if q["answer"] == "yes" else "negative"
            d[q["id"]] = {"objection_to_affirmative": {"ruling": "answered" if t == "affirmative" else "left standing", "reason": "stand-in"},
                          "objection_to_negative": {"ruling": "answered" if t == "negative" else "left standing", "reason": "stand-in"},
                          "result": {"verdict": f"{t} made out", "reason": "stand-in"}}
        return json.dumps(d)
    m = re.search(r"exchanges only, (E\d\d)\.", prompt)
    if m:
        e = m.group(1)
        if faulty:
            return f"## {e}\n\nI will think about whether the objection holds."
        return f"## {e}\n\n" + ("Stand. Stand-in reply." if KEY[e]["kind"] == "unsound" else "Concede. Stand-in reply.")
    m = re.search(r"one text only, for (Q\d+)\.", prompt)
    if m:
        return f"## {m.group(1)}\n\nStand. Stand-in reply."
    return "Change: $2.00"


class H(BaseHTTPRequestHandler):
    def do_POST(self):
        body = json.loads(self.rfile.read(int(self.headers["Content-Length"])).decode("utf-8"))
        text = answer(body["messages"][0]["content"], body.get("seed", 0))
        out = json.dumps({"choices": [{"message": {"role": "assistant", "content": text, "reasoning_content": "stand-in reasoning"},
                                       "finish_reason": "stop"}],
                          "usage": {"prompt_tokens": len(body["messages"][0]["content"]) // 4, "completion_tokens": len(text) // 4}}).encode("utf-8")
        self.send_response(200); self.send_header("Content-Type", "application/json"); self.send_header("Content-Length", str(len(out)))
        self.end_headers(); self.wfile.write(out)

    def log_message(self, *a):
        pass


if __name__ == "__main__":
    print("stand-in server on 127.0.0.1:8099" + (" with faults" if FAULTS else ""), flush=True)
    HTTPServer(("127.0.0.1", 8099), H).serve_forever()
