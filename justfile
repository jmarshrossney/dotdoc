# This project's recipes. `copier update` never writes this file; the recipes it
# maintains are in `template.just`, imported below. A recipe here with the name
# of one there replaces it, and then no longer receives template changes.
#
# To add a step without replacing a recipe, redefine its hook:
#   pre-docs: generate     runs `generate` before `docs` builds
#   pre-release: check     runs `check` before `release` tags

import 'template.just'

# Redraw the README's images from the example on the documentation's home page.
[group('docs')]
readme-images:
  python scripts/readme_images.py
