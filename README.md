# Scoop bucket

[md-export](https://md-export.jdc-projects.dev) for Windows, with [Scoop](https://scoop.sh):

```powershell
scoop bucket add jdc-projects https://github.com/jdc-projects/scoop-bucket
scoop install jdc-projects/md-export
```

`scoop update`, then `scoop update md-export` updates it, and `scoop uninstall md-export` removes it.

Each release of md-export [writes the manifest](https://github.com/jdc-projects/md-export/blob/trunk/scripts/scoop.mjs), so changes belong there. So do [issues](https://github.com/jdc-projects/md-export/issues).
