import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

REPO = Path(__file__).resolve().parents[1]


class AgentRigTests(unittest.TestCase):
    def test_v14_mechanism_audit_passes(self):
        proc = subprocess.run([sys.executable, str(REPO / "bin" / "mechanism-audit.py"), "--manifest", str(REPO / "mechanisms.example.json")], capture_output=True, text=True, check=True)
        self.assertIn("PASS V14", proc.stdout)

    def test_board_post_appends_atomic_utc_line(self):
        with tempfile.TemporaryDirectory() as td:
            env = {"PATH": "/usr/bin:/bin", "HOME": td, "AGENT_BOARD_DIR": td, "AGENT_HOST_LABEL": "devbox", "AGENT_HARNESS_LABEL": "codex"}
            subprocess.run(["bash", str(REPO / "board" / "board-post.sh"), "demo-proj", "start", "Testing flock board"], check=True, env=env)
            board = (Path(td) / "BOARD.md").read_text()
            self.assertIn("| devbox | codex | demo-proj | start | Testing flock board", board)

    def test_wrong_hub_preventer_suite(self):
        run_sh = REPO / "wrong-hub-preventer" / "test" / "run.sh"
        if run_sh.is_file():
            subprocess.run(["bash", str(run_sh)], check=True, stdout=subprocess.DEVNULL)
