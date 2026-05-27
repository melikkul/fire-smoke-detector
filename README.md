# Fire/Smoke Early Warning System

Vision-based fire and smoke detection using a fine-tuned YOLOv8 model, served
through a REST API with real-time alert logic. Trained on D-Fire with optional
FASDD_CV extension. Software-only — no hardware sensor integration.

**Status:** early development

---

## Quickstart

```bash
make install   # installs dev tooling (uv sync --group dev)
make check     # ruff lint + mypy type-check + pytest
```

## Tech Stack

- Python 3.11+, uv
- PyTorch, Ultralytics YOLOv8
- FastAPI, Uvicorn, Pydantic v2, SQLAlchemy 2
- OpenCV, Albumentations
- Weights & Biases (experiment tracking)
- Docker, Docker Compose

## Roadmap

- [x] Bootstrap (skeleton + tooling)
- [ ] Dataset pipeline (D-Fire ingest + augmentation)
- [ ] Baseline training (YOLOv8m, W&B logging)
- [ ] Inference API (FastAPI + alert engine)
- [ ] Dashboard (React + Vite)

## License

MIT — see [LICENSE](LICENSE).
