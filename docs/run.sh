#!/usr/bin/bash

# A new doc generation tool is coming soon. Until then, this generation command is local and EXPERIMENTAL.

dcdoc io-read \
        --text-inputs index.js \
      parse \
        --blocks ~/Documents/dcdoc-zone/dcdoc/parse/lib/block/js/tilde-short.js \
        --quick-match ~/Documents/dcdoc-zone/dcdoc/parse/lib/quick-match.js \
      array-to-tree \
      render-tree \
        --registry ~/Documents/dcdoc-zone/dcdoc/short-block-tree/index.js \
        --type-template short BlockTree \
        --var baseLevel 1 \
      insert-into-template \
        --template docs/readme.template \
      body-to-stdout \
      > readme.md
