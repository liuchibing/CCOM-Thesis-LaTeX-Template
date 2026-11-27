import re, sys
def norm(s): return re.sub(r'\s+', '', s)
T = norm(open('test.txt', encoding='utf-8').read())
checks = [
 ("著作（脚注含页码）", "于润洋：《现代西方音乐哲学导论》，长沙：湖南教育出版社，2000年，第56页。"),
 ("期刊", "黄翔鹏：《民间器乐曲实例分析与宫调定性》，《中国音乐学》1995年第3期，第10-11页。"),
 ("英文著作", "CarlDahlhaus,TheIdeaofAbsoluteMusic.TheUniversityofChicagoPress,1978,p.12"),
 ("词条·in", "“Violoncello”,inStanleySadie"),
 ("编号·中文首条", "1.于润洋"),
 ("编号·中文末条", "8.刘强福"),
 ("编号·外文重新开始", "1.CarlDahlhaus"),
 ("一级标题·中文", "一、中文参考文献"),
 ("一级标题·外文", "二、外（英）文参考文献"),
]
fail = 0
for name, pat in checks:
    ok = norm(pat) in T
    print(("  ✓ " if ok else "  ✗ ") + name + ("" if ok else "  ← 未找到：" + pat))
    fail += (not ok)
TE = norm(open('test-empty.txt', encoding='utf-8').read())
for pat in ("（三）古籍", "（四）其他"):
    ok = pat not in TE
    print(("  ✓ " if ok else "  ✗ ") + "空类「{}」未出现".format(pat))
    fail += (not ok)
ok = "一、中文参考文献" in TE
print(("  ✓ " if ok else "  ✗ ") + "非空类标题仍在")
fail += (not ok)
print("\n失败 {}".format(fail))
sys.exit(fail)
