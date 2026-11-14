#!/usr/bin/bash

dcdoc io-read \
        --inputs index.js \
      dcdoc-parse \
        --blocks ~/Documents/dcdoc-zone/dcdoc/parse/lib/block/short.js \
        --quick-match ~/Documents/dcdoc-zone/dcdoc/parse/lib/quick-match.js \
      array-to-tree \
      render-tree \
        --registry ~/Documents/dcdoc-zone/dcdoc/short-block-tree/index.js \
        --type-template block-short BlockTree \
        --var baseLevel 1 \
      insert-into-template \
        --template docs/readme.template \
      body-to-stdout \
      > readme.md
