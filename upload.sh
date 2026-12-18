#!/bin/bash

message=${1:-"simple update"}

# 保留 resources/（Hugo 图片缓存），避免下次本地构建重新处理全部图片
rm -rf public*
git add -A
git commit -m "${message}"
git push origin main