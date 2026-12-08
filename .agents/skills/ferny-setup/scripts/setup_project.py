"""Preview or apply selected Ferny Codex project roles."""
import argparse
import os
import tempfile
from pathlib import Path

KIT = Path(__file__).resolve().parents[1]
ROLES = ("operator", "researcher", "builder")


def safe_path(project, relative):
    destination = project / relative
    if not destination.resolve().is_relative_to(project):
        raise ValueError(f"Path points outside the project: {relative}")
    for path in (destination, *destination.parents):
        if path == project:
            break
        if path.is_symlink():
            raise ValueError(f"Refusing to modify a linked path: {relative}")
    return destination


def read_bytes(path):
    return path.read_bytes() if path.exists() else b""


def joined(original, addition):
    separator = b""
    if original:
        separator = b"\n" if original.endswith(b"\n") else b"\n\n"
    return original + separator + addition.rstrip() + b"\n"


def project_changes(project, roles):
    templates = KIT / "templates"
    guidance = safe_path(project, "AGENTS.md")
    before = read_bytes(guidance)
    after = before
    for section in ("common", *roles):
        start = f"<!-- ferny-codex:{section} start -->".encode()
        end = f"<!-- ferny-codex:{section} end -->".encode()
        if (start in before) != (end in before):
            raise ValueError(f"Unpaired Ferny section marker for {section} in AGENTS.md")
        if start not in before:
            section_text = (templates / "roles" / f"{section}.md").read_bytes().strip()
            after = joined(after, b"\n".join((start, section_text, end)))
    ignore = safe_path(project, ".gitignore")
    existing_ignore = read_bytes(ignore)
    ignores_scratch = any(line.strip() in {b".tmp/", b"/.tmp/"} for line in existing_ignore.splitlines())
    changes = [
        (guidance, before, after),
        (ignore, existing_ignore, existing_ignore if ignores_scratch else joined(existing_ignore, b"/.tmp/")),
    ]
    sources = dict(
        (source.relative_to(templates / "common"), source)
        for source in sorted((templates / "common").rglob("*.md"))
    )
    if "researcher" in roles:
        sources[Path("docs/research/README.md")] = templates / "research.md"
    if "builder" in roles:
        sources[Path("docs/playbooks/bug-reports.md")] = templates / "bug-reports.md"
    for skill in sorted(KIT.parent.glob("ferny-*")):
        for source in sorted(skill.rglob("*")):
            if source.is_file() and source.suffix in {".md", ".py", ".yaml"}:
                relative = Path(".agents/skills") / source.relative_to(KIT.parent)
                sources[relative] = source
    for relative, source in sources.items():
        target = safe_path(project, relative)
        changes.append((target, None, source.read_bytes()))
    return changes


def apply_file(path, before, after):
    path.parent.mkdir(parents=True, exist_ok=True)
    if before is None or not path.exists():
        with path.open("xb") as output:
            output.write(after)
        return
    with tempfile.NamedTemporaryFile(dir=path.parent, prefix=f".{path.name}.", delete=False) as output:
        temporary = Path(output.name)
        output.write(after)
    try:
        temporary.chmod(path.stat().st_mode)
        if path.read_bytes() != before:
            raise ValueError(f"{path.name} changed during setup. Rerun the preview.")
        os.replace(temporary, path)
    finally:
        temporary.unlink(missing_ok=True)


def process(project, roles, apply):
    changes = project_changes(project, roles)
    for path, before, after in changes:
        if path.is_dir():
            raise ValueError(f"Expected a file at {path.relative_to(project)}")
        for parent in path.parents:
            if parent == project:
                break
            if parent.exists() and not parent.is_dir():
                raise ValueError(f"Expected a directory at {parent.relative_to(project)}")
    for path, before, after in changes:
        exists = path.exists()
        if exists and (before is None or before == after):
            action = "Kept" if apply else "Keep"
        else:
            action = ("Appended" if apply else "Append") if exists else ("Created" if apply else "Create")
            if apply:
                apply_file(path, before, after)
        print(f"{action}: {path.relative_to(project).as_posix()}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("project", type=Path)
    parser.add_argument("roles", nargs="+", choices=ROLES)
    parser.add_argument("--apply", action="store_true", help="Write changes. Default: preview only.")
    args = parser.parse_args()
    project = args.project.resolve()
    protected = {Path(project.anchor), Path.home().resolve()}
    protected.update((Path.home() / name).resolve() for name in ("Desktop", "Documents", "Downloads"))
    if project in protected or project.is_relative_to(KIT.parent):
        parser.error("Choose a dedicated project folder.")
    roles = tuple(role for role in ROLES if role in args.roles)
    try:
        if not args.apply:
            process(project, roles, apply=False)
            return
        project.mkdir(parents=True, exist_ok=True)
        lock = safe_path(project, ".ferny-setup.lock")
        try:
            with lock.open("x"):
                pass
        except FileExistsError as error:
            raise ValueError("Another setup is running or left a .ferny-setup.lock file.") from error
        try:
            process(project, roles, apply=True)
        finally:
            lock.unlink()
    except (OSError, ValueError) as error:
        parser.exit(1, f"Setup stopped: {error}\n")


if __name__ == "__main__":
    main()
