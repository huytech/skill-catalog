import json
import sys

if len(sys.argv) < 2:
    print("Usage: python assert-response.py '{\"ok\":true}'")
    sys.exit(1)

payload = json.loads(sys.argv[1])
assert isinstance(payload, dict), "Payload must be object"
assert "ok" in payload, "Missing key: ok"
print("Response assertion passed")
