"""Assemble a clean host-only Godot project; never copy test profiles or the client."""
import shutil
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
CORE = """BotMonteCarloStrategy Card Deck FourPlayerSchedule Game LocalMatchHost
MatchCommand MatchStateSnapshot Player RewardCatalog Round ScoreCalculator
ThreePlayerSchedule Trick TwoPlayerSchedule WidePlayerSchedule""".split()
SERVER = "AccountStore MatchStore ServerBotTurn WebSocketGameServer".split()


def stage(out: Path, include_tests: bool) -> None:
    out = out.resolve()
    if out.is_relative_to(ROOT):
        raise SystemExit("Use a new directory outside the game checkout.")
    out.mkdir(parents=True, exist_ok=False)
    for name in ("project.godot", "Host.tscn", "Host.gd", "export_presets.cfg"):
        shutil.copyfile(HERE / name, out / name)
    for folder, modules in (("core", CORE), ("server", SERVER)):
        for name in modules:
            rel = Path("Scripts", folder, name + ".gd")
            (out / rel).parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(ROOT / rel, out / rel)
    for folder, filename in (("Soundboard", "soundpad_manifest.gd"),
                             ("PublicSoundboard", "public_soundpad_manifest.gd")):
        rel = Path("Assets", folder, filename)
        (out / rel).parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(ROOT / rel, out / rel)
    if include_tests:
        (out / "tests").mkdir()
        shutil.copyfile(HERE / "Probe.gd", out / "tests" / "Probe.gd")
        rel = Path("Scripts/core/RemoteEnetMatch.gd")
        shutil.copyfile(ROOT / rel, out / rel)


if __name__ == "__main__":
    if len(sys.argv) not in (2, 3) or (len(sys.argv) == 3 and sys.argv[2] != "--test"):
        raise SystemExit("stage.py OUTPUT [--test]")
    stage(Path(sys.argv[1]), len(sys.argv) == 3)
