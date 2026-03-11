# multi-fitting_by_LM-optimization

`gnuplot` の `fit`（Levenberg–Marquardt 法）を使って、
3 本の対称線方向データを同時フィットするための最小構成です。

## ファイル構成

- `multi-fitting.gp` : フィット関数定義・初期値設定・実行スクリプト
- `combined_data.txt` : 結合済みデータ（`x y yerr`）

## 前提

- `gnuplot` がインストール済みであること

## 実行方法

プロジェクトディレクトリで以下を実行します。

```bash
gnuplot multi-fitting.gp
```

## 何をしているか

`multi-fitting.gp` では、次の 3 区間を1つの関数 `F(x)` として扱います。

1. `(H,H,0)` 線: `G1(x)`
2. `(1/3+K,1/3-K,0)` 線: `G2(x)`
3. `(1/3,1/3,L)` 線: `G3(x)`

`F(x)` は `x` の値で `G1/G2/G3` を切り替える区分関数です。

- `x < 1` -> `G1(x)`
- `1 <= x < 3` -> `G2(x)`
- `x >= 3` -> `G3(x)`

フィット対象パラメータは以下です。

- `SJ1`
- `SJ2`

データ列指定は `u 1:2:3`（`x:y:yerr`）です。

## 出力

スクリプト実行時に以下を行います。

- `fit F(x) ... via SJ1,SJ2` でパラメータ最適化
- `plot F(x), datafile ... w yer` で関数と誤差棒付きデータを描画

## メモ

- ターミナルで `gnuplkot` のようにタイプミスすると実行できません。`gnuplot` を使ってください。
- 初期値は `multi-fitting.gp` 内の `SJ1`, `SJ2` を編集して調整できます。
