# Scoop bucket

What [jdc-projects](https://github.com/jdc-projects) makes, for Windows with [Scoop](https://scoop.sh):

| Name | What it does |
| --- | --- |
| [`md-export`](https://md-export.jdc-projects.dev) | Converts Markdown to PDF, HTML or PNG |

Add the bucket once, then install what you want from it, such as `md-export`:

```powershell
scoop bucket add jdc-projects https://github.com/jdc-projects/scoop-bucket
scoop install jdc-projects/md-export
```

`scoop update`, then `scoop update md-export` updates it, and `scoop uninstall md-export` removes it.

## Changes and issues

Each project's releases write its manifest here, so changes and issues belong in that project. The manifest's first line says what writes it.

**To add a project**, put its manifest in `bucket`, a test of the same name in `tests`, and a line in the table above. To let its releases update it, give that project a deploy key of its own for this repository.
