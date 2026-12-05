# Sjónabók data

All Sjónabók datasets in one place. Each dataset keeps its own repository
(`sjonabok/data-<id>`, with its own releases); this repository pins them
together as submodules at `<id>/`, so a project can say which version of
the whole corpus it used.

- 10 Icelandic manuscripts: `thjms1105`, `thjmsth-116`, `thjms2007-45`,
  `thjms1997-123`, `thjms2008-14`, `thjms1960-60`, `thjms1985-235`,
  `thjms5898`, `thjms6950`, `natmus453`
- 40 European pattern books and manuscripts (work in progress)

Used as the `data/` submodule of
[digitiser](https://github.com/sjonabok/digitiser),
[sjonabok.github.io](https://github.com/sjonabok/sjonabok.github.io) and the
posters.

```sh
git clone https://github.com/sjonabok/data.git
cd data
make init        # all datasets
make icelandic   # or only the ten Icelandic manuscripts
```

Never use `--recursive`: each dataset repository has the digitiser as a
submodule, and the digitiser has this repository.

When a dataset repository makes a release, `make bump`, check, and commit the
new pins here; then update the `data/` pin in the projects that use it.

## Licence

Originals are public domain. Charts are CC BY 4.0, Helga Ingimundardóttir,
Háskóli Íslands (HiDef Textiles); see each dataset repository's LICENSE.
