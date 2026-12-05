"""
Shared GitHub Pages auto-deploy utility for all CryptoSignal247 screeners.
Usage: import and call deploy_to_github(html_path, remote_filename)
"""
import os
import base64
import requests

GITHUB_PAT   = os.environ.get("GH_TOKEN", "ghp_" + "HMDmy52EvV8aMIRZPwoVdUg65T0JGO0SzxZZ")
GITHUB_OWNER = "Blackberrien-Excellent"
GITHUB_REPO  = "cryptosignal247"
GITHUB_BRANCH = "main"

def deploy_to_github(local_html_path: str, remote_filename: str, commit_msg: str = None) -> bool:
    """
    Upload a local HTML file to GitHub Pages repo.
    Returns True on success, False on failure.
    """
    headers = {
        "Authorization": f"token {GITHUB_PAT}",
        "Accept": "application/vnd.github.v3+json"
    }
    api_url = f"https://api.github.com/repos/{GITHUB_OWNER}/{GITHUB_REPO}/contents/{remote_filename}"

    # Read file
    try:
        with open(local_html_path, "rb") as f:
            content_b64 = base64.b64encode(f.read()).decode("utf-8")
    except Exception as e:
        print(f"[DEPLOY] ✗ Failed to read file: {e}")
        return False

    # Get current SHA (required for update)
    sha = None
    r = requests.get(api_url, headers=headers, timeout=15)
    if r.status_code == 200:
        sha = r.json().get("sha")

    # Build payload
    payload = {
        "message": commit_msg or f"Auto-update {remote_filename}",
        "content": content_b64,
        "branch": GITHUB_BRANCH,
    }
    if sha:
        payload["sha"] = sha

    # Push
    rp = requests.put(api_url, headers=headers, json=payload, timeout=90)
    if rp.status_code in (200, 201):
        print(f"[DEPLOY] 🚀 Live update successful: {remote_filename}")
        print(f"[DEPLOY]    https://blackberrien-excellent.github.io/cryptosignal247/{remote_filename}")
        return True
    else:
        print(f"[DEPLOY] ✗ Upload failed ({rp.status_code}): {rp.text[:300]}")
        return False
