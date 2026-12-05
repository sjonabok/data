# sjonabok/data: every Sjónabók dataset repo (sjonabok/data-<id>) as a submodule
# at <id>/, pinned to one tested set of versions. The digitiser, the gallery site
# and the posters take this one repo (as their data/ submodule) instead of 50.
#
# make init       : fetch all datasets (depth 1; never --recursive: each dataset
#                   repo has the digitiser as its own submodule)
# make icelandic  : fetch only the ten Icelandic manuscripts
# make bump       : move every pin to its repo's latest main (commit after checking)
# make list       : each dataset and the commit it is pinned to

ICELANDIC = thjms1105 thjmsth-116 thjms2007-45 thjms1997-123 thjms2008-14 \
            thjms1960-60 thjms1985-235 thjms5898 thjms6950 natmus453

init:
	git submodule update --init --depth 1

icelandic:
	git submodule update --init --depth 1 $(ICELANDIC)

bump:
	git submodule update --init --remote
	git status --short

list:
	git submodule status

.PHONY: init icelandic bump list
