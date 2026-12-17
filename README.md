# UltraWebGrid から WebDataGrid への移行 〜 JavaScript での行削除

WebDataGrid で、JavaScript による行削除をコミットまで行うサンプルです。
JavaScript で行を削除しただけでは、一括更新の変更が確定しません。
ボタンのクリックで、先頭行の削除と、`commit()` によるコミットを続けて呼んでいます。

詳しい解説は、KB 記事「[UltraWebGrid から WebDataGrid への移行 〜 JavaScript での行削除](https://kb.jp.infragistics.com/?p=2369)」を参照してください。

## ポイント

- [Default.aspx](RowDeletingExample(Client-side)/Default.aspx): `DeleteFirstRow` 関数で、`RowDeleting` ビヘイビアーの `deleteRows` を呼んだあと、`EditingCore` の `commit()` を呼んでいます。`BatchUpdating` を有効にした `EditingCore` に、`RowAdding` と `RowDeleting` を設定しています。
- [App_Data/Nwind.mdb](RowDeletingExample(Client-side)/App_Data/Nwind.mdb): `SqlDataSource` が参照する Access のデータベースです。

## 実行方法

Visual Studio でソリューション `RowDeletingExample(Client-side).sln` を開いて実行してください。
ターゲットフレームワークは .NET Framework 4.5 です。Infragistics の ASP.NET コントロール (バージョン 19.2) がインストールされている必要があります。

作成時点の版のまま保存してあります。

## ライセンス

このリポジトリは Unlicense で公開されています。詳細は [LICENSE](LICENSE) を参照してください。
