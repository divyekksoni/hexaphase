# Publishing Hexaphase (maintainer guide)

`template/` is the single source of truth. Everything users install comes from it:

| Channel | Gets the template from |
|---|---|
| `install.sh` / `install.ps1` | The `main` branch archive on GitHub (live as soon as `main` changes) |
| `npx hexaphase` | `packages/npm/template/` (copied at publish time) |
| `pip install hexaphase` | `packages/pip/src/hexaphase/template/` (copied at publish time) |
| GitHub Release | `hexaphase-template.zip`, made by hand from `template/` |

The two package copies are generated and git-ignored. Never edit them directly.

## Release steps

1. **Edit `template/`** and add the change to `CHANGELOG.md`.
2. **Sync the package copies:**
   ```sh
   sh scripts/sync-templates.sh
   ```
3. **Bump the version** to the same number in all three places:
   - `packages/npm/package.json` → `"version"`
   - `packages/pip/pyproject.toml` → `version`
   - `packages/pip/src/hexaphase/__init__.py` → `__version__`
4. **Publish to npm:**
   ```sh
   cd packages/npm
   npm publish
   ```
5. **Publish to PyPI:**
   ```sh
   cd packages/pip
   python -m build && twine upload dist/*
   ```
   Then delete `dist/`, `build/` and `src/*.egg-info`.
6. **GitHub Release:** tag `vX.Y.Z` and attach a `hexaphase-template.zip` of the `template/` folder contents.

## Notes

- **npm and PyPI never accept the same version twice**, even after you delete or yank a release. If an upload goes wrong, bump the patch version and publish again.
- Before publishing, test locally: `npm pack` and install the `.tgz` in a temp folder; build the wheel and install it in a temp venv. Run `hexaphase init demo` and compare the result with `template/` (for example, with `diff -r template demo`).
- The pip package lists hidden files explicitly (`template/**/.*` in `pyproject.toml`), so `3-Design/decisions/.gitkeep` is included. Keep that pattern if you add other dotfiles.
