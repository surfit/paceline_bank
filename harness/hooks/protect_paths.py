import json, sys
call = json.load(sys.stdin)
path = call.get("tool_input", {}).get("file_path", "")
for protected in ("/harness/", "/.github/", "/alembic/versions/"):
    if protected in path:
        print(f"Blocked: {path} is protected. Propose the change in your PR description instead.", file=sys.stderr)
        sys.exit(2)
sys.exit(0)