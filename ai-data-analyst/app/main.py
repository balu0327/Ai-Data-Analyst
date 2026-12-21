"""Web server: upload files, ask questions. Run: python -m uvicorn app.main:app --port 8765"""
from __future__ import annotations

import shutil
import tempfile
from pathlib import Path

from fastapi import FastAPI, File, Form, HTTPException, UploadFile
from fastapi.responses import FileResponse
from fastapi.staticfiles import StaticFiles
from pydantic import BaseModel

from . import analyst, llm, store, voice

MAX_UPLOAD_MB = 100
MAX_AUDIO_MB = 10
STATIC = Path(__file__).parent / "static"

app = FastAPI(title="AI Data Analyst")
voice.warm_up()
app.mount("/static", StaticFiles(directory=STATIC), name="static")


@app.get("/")
def index():
    return FileResponse(STATIC / "index.html")


@app.get("/api/status")
def status():
    return llm.status()


@app.get("/api/datasets")
def datasets():
    return store.list_datasets()


@app.get("/api/datasets/{ds_id}")
def dataset(ds_id: str):
    try:
        return store.load_meta(ds_id)
    except KeyError:
        raise HTTPException(404, "Dataset not found")


@app.delete("/api/datasets/{ds_id}")
def remove_dataset(ds_id: str):
    try:
        store.delete_dataset(ds_id)
    except KeyError:
        raise HTTPException(404, "Dataset not found")
    return {"ok": True}


@app.post("/api/transcribe")
def transcribe(audio: UploadFile = File(...), dataset: str | None = Form(None)):
    """Voice question -> text, with Whisper running locally."""
    if not voice.available():
        raise HTTPException(503, "Voice needs faster-whisper: pip install faster-whisper")
    tmp = Path(tempfile.mkdtemp(prefix="ada-voice-"))
    try:
        dest = tmp / "question.webm"
        with dest.open("wb") as out:
            shutil.copyfileobj(audio.file, out)
        if dest.stat().st_size > MAX_AUDIO_MB * 1024 * 1024:
            raise HTTPException(413, "Recording is too long")
        try:
            return voice.transcribe(str(dest), _vocabulary(dataset))
        except Exception as e:  # noqa: BLE001  undecodable audio
            raise HTTPException(400, f"Could not read the recording: {e}")
    finally:
        shutil.rmtree(tmp, ignore_errors=True)


def _vocabulary(ds_id: str | None) -> str:
    """Table and column names of the open dataset, in plain words, to help speech recognition."""
    try:
        meta = store.load_meta(ds_id) if ds_id else None
    except KeyError:
        return ""
    if not meta:
        return ""
    words = []
    for t in meta["tables"]:
        words += [t["table"], *t.get("columns", {})]
    seen = dict.fromkeys(w.replace("_", " ") for w in words)
    return ", ".join(list(seen)[:80])


@app.post("/api/datasets")
def upload(files: list[UploadFile] = File(...), name: str | None = Form(None)):
    tmp = Path(tempfile.mkdtemp(prefix="ada-"))
    try:
        saved = []
        for f in files:
            dest = tmp / Path(f.filename or "data.csv").name
            with dest.open("wb") as out:
                shutil.copyfileobj(f.file, out)
            if dest.stat().st_size > MAX_UPLOAD_MB * 1024 * 1024:
                raise HTTPException(413, f"{f.filename} is larger than {MAX_UPLOAD_MB} MB")
            saved.append((f.filename or dest.name, dest))
        try:
            meta = store.create_dataset(saved, name)
        except ValueError as e:
            raise HTTPException(400, str(e))
        except Exception as e:  # noqa: BLE001  unreadable file
            raise HTTPException(400, f"Could not read the file: {e}")
        return meta
    finally:
        shutil.rmtree(tmp, ignore_errors=True)


class Question(BaseModel):
    dataset: str
    question: str
    history: list[dict] = []


@app.post("/api/ask")
def ask(q: Question):
    if not q.question.strip():
        raise HTTPException(400, "Ask a question first")
    try:
        return analyst.ask(q.dataset, q.question.strip()[:500], q.history)
    except KeyError:
        raise HTTPException(404, "Dataset not found")
    except llm.LLMError as e:
        raise HTTPException(503, str(e))
