"""Speech to text on this PC with Whisper (faster-whisper, CPU, int8). Audio never leaves the machine.

The model (base.en, ~145 MB) is fetched from Hugging Face once and cached; set ADA_WHISPER_MODEL to change it.
"""
from __future__ import annotations

import os
import threading
import time

MODEL_NAME = os.environ.get("ADA_WHISPER_MODEL", "base.en")
_model = None
_lock = threading.Lock()


def available() -> bool:
    try:
        import faster_whisper  # noqa: F401
        return True
    except ImportError:
        return False


def _get():
    global _model
    with _lock:
        if _model is None:
            from faster_whisper import WhisperModel
            _model = WhisperModel(MODEL_NAME, device="cpu", compute_type="int8")
        return _model


def warm_up() -> None:
    """Load the model in the background so the first voice question is quick."""
    if available():
        threading.Thread(target=_get, daemon=True).start()


def transcribe(path: str, vocabulary: str = "") -> dict:
    """vocabulary: table and column names, given to Whisper as context so data words are recognised."""
    t0 = time.monotonic()
    prompt = f"A question about business data. Words that may appear: {vocabulary}." if vocabulary else None
    segments, _ = _get().transcribe(path, language="en", beam_size=1, vad_filter=True, initial_prompt=prompt)
    text = " ".join(s.text.strip() for s in segments).strip()
    return {"text": text, "seconds": round(time.monotonic() - t0, 1)}
