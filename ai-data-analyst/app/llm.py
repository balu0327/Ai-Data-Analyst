"""Local model served by llama.cpp's llama-server (OpenAI-style API on 127.0.0.1).

Nothing leaves the PC. Start the model with start-model.ps1 (or see README).
Any local server with the same /v1/chat/completions API also works (set ADA_LLM_URL).
"""
from __future__ import annotations

import json
import os
import urllib.error
import urllib.request

LLM_URL = os.environ.get("ADA_LLM_URL", "http://127.0.0.1:8081")
MODEL = os.environ.get("ADA_MODEL", "qwen2.5-coder-7b-instruct-q4_k_m")


class LLMError(Exception):
    pass


def chat(messages: list[dict], max_tokens: int = 600, temperature: float = 0.0, seed: int = 7) -> str:
    body = {"model": MODEL, "messages": messages, "temperature": temperature, "seed": seed, "max_tokens": max_tokens}
    req = urllib.request.Request(
        f"{LLM_URL}/v1/chat/completions", data=json.dumps(body).encode(), headers={"Content-Type": "application/json"}
    )
    try:
        with urllib.request.urlopen(req, timeout=180) as r:
            return json.loads(r.read())["choices"][0]["message"]["content"]
    except urllib.error.HTTPError as e:
        raise LLMError(f"Model server error {e.code}: {e.read().decode(errors='replace')[:300]}") from e
    except urllib.error.URLError as e:
        raise LLMError(f"The local model is not running at {LLM_URL}. Start it with start-model.ps1. ({e.reason})") from e


def status() -> dict:
    try:
        with urllib.request.urlopen(f"{LLM_URL}/health", timeout=3) as r:
            ok = json.loads(r.read()).get("status") == "ok"
        return {"ok": ok, "model": MODEL}
    except Exception as e:  # noqa: BLE001
        return {"ok": False, "model": MODEL, "error": str(e)}
