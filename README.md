LTCGIModule
====

# このリポジトリについて

## 概要

これは [lilxyzw](https://github.com/lilxyzw) さんによって開発されたShader-CoreのLTCGIモジュールをフォークして改変したものです。

## 変更点

これはLTCGIのDiffuseをライトとして近似して処理するように変更したものです。
ただし、このままだとSpecularを重複して計算してしまうので、Lightの計算中はSpecular Mask Channelのマスクを0に上書きすることでNonToonのSpecularモジュールによる処理を無効化しています。
