"""Start script used by PyInstaller and for running from source.

Any failure to start is written to a crash log next to the app. In self-test
mode nothing is ever shown in a pop-up, so an unattended run cannot hang on
one; in normal mode the player gets one plain message naming the log file.
"""

import os
import sys
import time
import traceback


def _app_folder() -> str:
    if getattr(sys, "frozen", False):
        return os.path.dirname(os.path.abspath(sys.executable))
    return os.path.dirname(os.path.abspath(__file__))


def _write_crash(text: str) -> str:
    folder = os.path.join(_app_folder(), "work", "logs")
    path = os.path.join(folder, "crash.log")
    try:
        os.makedirs(folder, exist_ok=True)
        with open(path, "a", encoding="utf-8") as f:
            f.write(time.strftime("%Y-%m-%d %H:%M:%S") + " " + " ".join(sys.argv[1:]) + "\n" + text + "\n")
    except OSError:
        path = os.path.join(os.environ.get("TEMP", "."), "BattleCatsModder_crash.log")
        try:
            with open(path, "a", encoding="utf-8") as f:
                f.write(text + "\n")
        except OSError:
            pass
    return path


def _selftest_out() -> str | None:
    if "--selftest" in sys.argv:
        i = sys.argv.index("--selftest")
        if i + 1 < len(sys.argv):
            return sys.argv[i + 1]
        return "selftest_result.json"
    return None


if __name__ == "__main__":
    try:
        from modmaker.main import main

        code = main()
    except SystemExit as exc:
        code = exc.code if isinstance(exc.code, int) else 1
    except BaseException:
        text = traceback.format_exc()
        log_path = _write_crash(text)
        out = _selftest_out()
        if out is not None:
            import json

            try:
                with open(out, "w", encoding="utf-8") as f:
                    json.dump({"ok": False, "error": "the app failed to start", "trace": text[-3000:],
                               "crash_log": log_path, "steps": []}, f, indent=2)
            except OSError:
                pass
        else:
            try:
                import ctypes

                ctypes.windll.user32.MessageBoxW(
                    None, "Battle Cats Modder could not start.\n\nThe technical details were saved to:\n" + log_path,
                    "Battle Cats Modder", 0x10)
            except Exception:
                pass
        code = 2
    sys.exit(code)
