#!/bin/zsh
# 对照规范的断言检查：去除全部空白后匹配关键串
[ -f test.txt ] || { echo "先运行 build.sh"; exit 1; }

norm() { tr -d '[:space:]' < "$1"; }
T=$(norm test.txt)

pass=0; fail=0
check() {
  local name="$1" pat="$2"
  if print -r -- "$T" | grep -qF -- "$(print -r -- "$pat" | tr -d '[:space:]')"; then
    echo "  ✓ $name"; ((pass++))
  else
    echo "  ✗ $name  ← 期望包含：$pat"; ((fail++))
  fi
}

echo "【中文条目】"
check "著作（脚注含页码）"   "于润洋：《现代西方音乐哲学导论》，长沙：湖南教育出版社，2000年，第56页。"
check "译著·校订"           "杨燕迪校订"
check "译著·译者全列"       "顾连理、张洪岛、杨燕迪、汤亚汀译"
check "期刊"                 "黄翔鹏：《民间器乐曲实例分析与宫调定性》，《中国音乐学》1995年第3期，第10-11页。"
check "析出·载于"           "载于田联韬编《民族音乐论文集》"
check "古籍"                 "〔汉〕司马迁：《史记》，北京：中华书局，1974年，第782页。"
check "报纸·期/版"          "2002年11月21日第46期第3版"

echo "【英文条目】"
check "英文著作"            "CarlDahlhaus,TheIdeaofAbsoluteMusic.TheUniversityofChicagoPress,1978,p.12"
check "英文论文"            "Ethnomusicology,2003,47(2).pp.151-179"
check "词条·引号"           "“Violoncello”"
check "词条·in"             "“Violoncello”,inStanleySadie"

echo "【参考文献表：编号与分节】"
check "一级标题·中文"   "一、中文参考文献"
check "子类·著作"       "（一）著作"
check "子类·论文"       "（二）论文"
check "子类·古籍"       "（三）古籍"
check "子类·其他"       "（四）其他"
check "一级标题·外文"   "二、外（英）文参考文献"
check "编号·中文首条"   "1.于润洋"
check "编号·中文末条"   "8.刘强福"
check "编号·外文重新开始" "1.CarlDahlhaus"

echo "【电子文献】"
check "访问于"              "访问于2023年8月15日"

echo "【空类标题】"
if [ -f test-empty.txt ]; then
  TE=$(norm test-empty.txt)
  for pat in "（三）古籍" "（四）其他"; do
    if print -r -- "$TE" | grep -qF -- "$(print -r -- "$pat" | tr -d '[:space:]')"; then
      echo "  ✗ 空类「$pat」不应出现"; ((fail++))
    else
      echo "  ✓ 空类「$pat」未出现"; ((pass++))
    fi
  done
  if print -r -- "$TE" | grep -qF "一、中文参考文献"; then
    echo "  ✓ 非空类标题仍在"; ((pass++))
  else
    echo "  ✗ 非空类标题丢失"; ((fail++))
  fi
else
  echo "  - 跳过（未生成 test-empty.txt）"
fi

echo
echo "通过 $pass，失败 $fail"
[ "$fail" -eq 0 ]