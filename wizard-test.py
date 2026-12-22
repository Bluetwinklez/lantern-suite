"""Clicks through the setup wizard on a throwaway machine and photographs every page.
Usage: wizard-test.py user | allusers   (never run it on a machine you use: it installs the apps)"""
import os, subprocess, sys, time
from PIL import ImageGrab
from pywinauto import Desktop
from pywinauto.keyboard import send_keys

ROOT = os.path.dirname(os.path.abspath(__file__))
SETUP = os.path.join(ROOT, "dist", "Lantern-Suite-Setup.exe")
SHOTS = os.path.join(ROOT, "shots")
os.makedirs(SHOTS, exist_ok=True)
count = 0


def shot(name):
    global count
    count += 1
    ImageGrab.grab().save(os.path.join(SHOTS, f"{sys.argv[1]}-{count:02d}-{name}.png"))
    print("shot", count, name, flush=True)


def window(cls, wait=60, needed=True):
    end = time.time() + wait
    while time.time() < end:
        found = Desktop(backend="win32").windows(class_name=cls, visible_only=True)
        if found:
            time.sleep(1)
            return found[0]
        time.sleep(0.5)
    if needed:
        shot("missing-" + cls.strip("#"))
        raise SystemExit("no window " + cls)


def parts(form, cls):
    return [c for c in form.descendants() if c.class_name() == cls and c.is_visible()]


def describe(form):
    for c in form.descendants():
        if c.is_visible() and c.window_text():
            print("   ", c.class_name(), "on" if c.is_enabled() else "off", repr(c.window_text()[:120]), flush=True)


def buttons(form):
    return sorted(parts(form, "TNewButton"), key=lambda b: b.rectangle().left)


def press(form, *labels):
    for b in buttons(form):
        text = b.window_text().replace("&", "").strip(" <>")
        if any(text.startswith(l) for l in labels):
            assert b.is_enabled(), text + " is disabled"
            b.click_input()
            time.sleep(1.5)
            return
    describe(form)
    shot("no-button")
    raise SystemExit("no button " + "/".join(labels))


NEXT = ("Next", "İleri", "Sonraki", "Install", "Kur")
BACK = ("Back", "Geri", "Önceki")
FINISH = ("Finish", "Bitir", "Son")


def tick(box, index):
    row = box.send_message(0x01A1, 0, 0)  # LB_GETITEMHEIGHT
    top = box.send_message(0x018E, 0, 0)  # LB_GETTOPINDEX
    box.click_input(coords=(12, (index - top) * row + row // 2))
    time.sleep(0.3)


def start(*args, mode="{ENTER}", language=None):
    subprocess.Popen([SETUP, *args])
    window("#32770")
    shot("mode")
    send_keys(mode)
    if language is not None:
        window("TSelectLanguageForm")
        shot("language")
        send_keys(language)
        time.sleep(0.5)
        shot("language-chosen")
        send_keys("{ENTER}")
    form = window("TWizardForm")
    describe(form)
    shot("licence")
    sorted(parts(form, "TNewRadioButton"), key=lambda r: r.rectangle().top)[0].click_input()
    press(form, *NEXT)
    describe(form)
    shot("apps")
    return form


def finish(form):
    time.sleep(3)
    shot("installing")
    end = time.time() + 900
    while time.time() < end and parts(form, "TNewProgressBar"):
        time.sleep(1)
    time.sleep(1)
    describe(form)
    shot("finished")
    press(form, *FINISH)


def user():
    form = start(language="t")
    box = parts(form, "TNewCheckListBox")[0]
    for i in range(9):
        tick(box, i)
    shot("nothing-ticked")
    press(form, *NEXT)
    message = window("#32770")
    shot("nothing-chosen")
    message.set_focus()
    send_keys("{ENTER}")
    time.sleep(1)
    tick(box, 0)
    tick(box, 1)
    shot("word-grid-ticked")
    press(form, *NEXT)
    describe(form)
    shot("ready")
    press(form, *NEXT)
    finish(form)
    root = os.path.join(os.environ["LOCALAPPDATA"], "Programs", "Lantern")
    installed = sorted(os.listdir(root))
    print("installed", installed, flush=True)
    assert installed == ["Lantern Grid", "Lantern Word"], installed

    word = subprocess.Popen([os.path.join(root, "Lantern Word", "lantern-word.exe")])
    time.sleep(8)
    form = start("/LANG=tr")
    form.set_focus()
    press(form, *NEXT)
    press(form, *NEXT)
    time.sleep(3)
    describe(form)
    shot("word-is-open")
    assert word.poll() is None, "Word was closed"
    subprocess.run(["taskkill", "/f", "/im", "lantern-word.exe"])
    time.sleep(2)
    press(form, *BACK)
    shot("after-back")
    press(form, *NEXT)
    finish(form)
    installed = os.listdir(root)
    print("installed", installed, flush=True)
    assert len(installed) == 9, installed


def allusers():
    form = start(mode="%a", language="")
    press(form, *NEXT)
    shot("ready")
    press(form, *NEXT)
    finish(form)
    found = [os.path.join(d, x) for d, _, f in os.walk(os.environ["ProgramFiles"]) for x in f
             if x.startswith("lantern-") and x.endswith("-cli.exe")]
    print("\n".join(found), flush=True)
    assert len(found) == 9, found


{"user": user, "allusers": allusers}[sys.argv[1]]()
