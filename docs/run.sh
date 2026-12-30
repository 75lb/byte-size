#!/usr/bin/bash

# A new doc generation tool is coming soon. Until then, this generation command is local and EXPERIMENTAL.

dcdoc io-read \
        --text-files index.js \
      parse spec \
        --match-list ~/Documents/dcdoc-zone/dcdoc/parse/lib/match-result.js \
        --match-list-export JsTilde \
        --block ~/Documents/dcdoc-zone/dcdoc/short/lib/block.js \
        --block-export BlockShortTree \
      array-to-tree \
      render-tree \
        --registry ~/Documents/dcdoc-zone/dcdoc/short/lib/md-template.js \
        --type-template short BlockTree \
        --var baseLevel 1 \
      insert-into-template \
        --template docs/readme.template \
      body-to-stdout \
      > readme.md

# dcdoc io-read \
#         --text-files index.js \
#       parse spec \
#         --match-list ~/Documents/dcdoc-zone/dcdoc/parse/lib/match-result.js \
#         --match-list-export JsTilde \
#         --block ~/Documents/dcdoc-zone/dcdoc/short/lib/block.js \
#         --block-export BlockShortTree \
#       array-to-tree \
#       render-tree \
#         --registry ~/Documents/dcdoc-zone/dcdoc/short/lib/md-template.js \
#         --type-template short BlockTree \
#         --var baseLevel 1 \
#       body-to-stdout \
#       > readme.md
