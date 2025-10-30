# Economic Site

A small Python web app with HTML templates (see `templates/index.html`). Includes a `Dockerfile` and `requirements.txt` for easy setup.

## Getting Started

### Local (Python)
1. Create a virtual environment and activate it
   - Windows PowerShell: `python -m venv .venv; . .venv/Scripts/Activate.ps1`
2. Install dependencies
   - `pip install -r requirements.txt`
3. Run the app
   - `python main.py`

### With Docker
- Build: `docker build -t economic-site .`
- Run: `docker run -p 8000:8000 economic-site`

## Project Structure
- `main.py` — app entrypoint
- `templates/` — HTML templates (e.g., `index.html`)
- `requirements.txt` — Python dependencies
- `Dockerfile` — container build

## License
Specify a license if needed (e.g., MIT).
