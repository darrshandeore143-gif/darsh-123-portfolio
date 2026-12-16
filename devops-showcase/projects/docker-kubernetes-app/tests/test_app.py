import os
import sys
import unittest

sys.path.insert(0, os.path.join(os.path.dirname(__file__), ".."))
import app  # noqa: E402


class TestHealthPayload(unittest.TestCase):
    def test_status_ok(self):
        payload = app.health_payload()
        self.assertEqual(payload["status"], "ok")

    def test_has_identity_fields(self):
        payload = app.health_payload()
        for field in ("app", "version", "environment", "uptime_seconds", "hostname"):
            self.assertIn(field, payload)

    def test_uptime_non_negative(self):
        self.assertGreaterEqual(app.health_payload()["uptime_seconds"], 0)


if __name__ == "__main__":
    unittest.main()
