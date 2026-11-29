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
check "译著·国籍标注"       "〔美〕保罗·亨利·朗"
check "译著·国籍不误加译者" "、张洪岛、杨燕迪、汤亚汀译"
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

echo "【全文引用 fullcite】"
check "正文整条·中文（与脚注同格式）" \
      "于润洋：《现代西方音乐哲学导论》，长沙：湖南教育出版社，2000年，第60页。"
check "正文整条·外文"       "1978,p.13"
# \fullcite 应随文出现，不落入脚注区（允许折行，故连带下一行）
if grep -A1 -F "正文整条引用" test.txt | tr -d '[:space:]' | grep -qF "第60页。"; then
  echo "  ✓ 正文整条·随文输出"; ((pass++))
else
  echo "  ✗ 正文整条·未随文输出（可能落在脚注中）"; ((fail++))
fi

echo "【知网导出条目】"
if [ -f test-cnki.txt ]; then
  TC=$(norm test-cnki.txt)
  check() {  # 覆盖为针对知网用例的检查
    local name="$1" pat="$2"
    if print -r -- "$TC" | grep -qF -- "$(print -r -- "$pat" | tr -d '[:space:]')"; then
      echo "  ✓ $name"; ((pass++))
    else
      echo "  ✗ $name  ← 期望包含：$pat"; ((fail++))
    fi
  }
  check "硕士论文·school 转培养单位" \
        "周婧怡：《姚晨“新文人音乐”创作技法研究》，硕士学位论文，江西师范大学，2023年。"
  check "博士论文·address" \
        "李明：《中国传统音乐的美学范畴研究》，博士学位论文，北京：中央音乐学院，2020年。"
  check "期刊·journal 转刊名" \
        "王耀华：《中国传统音乐研究三题》，《音乐研究》2019年第2期，第5-12页。"
  check "著作" \
        "袁静芳：《民族器乐》，北京：人民音乐出版社，1987年。"
  check "题名多组直引号" \
        "赵敏：《从“五四”到“新时期”的音乐思潮》，硕士学位论文，上海音乐学院，2018年。"
  check "中英混排·只转中文引号" \
        "的界定与“音乐”》，硕士学位论文，中国音乐学院，2015年。"
  check "题名开头直引号" \
        "钱伟：《“非遗”保护的思考》，硕士学位论文，南京艺术学院，2021年。"
  check "编号·跨小类连续" "2.周婧怡"
  check "编号·外文独立"   "1.JohnSmith"
  if print -r -- "$TC" | grep -qF "The“Absolute”MusicProblem"; then
    echo "  ✗ 外文题名直引号被误改"; ((fail++))
  else
    echo "  ✓ 外文题名直引号未被改动"; ((pass++))
  fi
  unset -f check
else
  echo "  - 跳过（未生成 test-cnki.txt）"
fi

echo "【题名内书名号】"
if [ -f test-bookmarks.txt ]; then
  TB=$(norm test-bookmarks.txt)
  check() {  # 覆盖为针对书名号用例的检查
    local name="$1" pat="$2"
    if print -r -- "$TB" | grep -qF -- "$(print -r -- "$pat" | tr -d '[:space:]')"; then
      echo "  ✓ $name"; ((pass++))
    else
      echo "  ✗ $name  ← 期望包含：$pat"; ((fail++))
    fi
  }
  check "文章题名·内层书名号" \
        "李吉提：《姚晨〈秋怀〉中的极繁主义》，《音乐研究》2022年第3期，第20-25页。"
  check "题名·两处书名号" \
        "高为杰：《从〈秋怀〉到〈雅歌〉》，《人民音乐》2019年第5期，第10-12页。"
  check "著作题名·内层书名号" \
        "张大可：《〈史记〉研究》，北京：中华书局，2000年。"
  if print -r -- "$TB" | grep -qF "《姚晨《秋怀》"; then
    echo "  ✗ 内层书名号未改为单书名号"; ((fail++))
  else
    echo "  ✓ 内层书名号未叠加为双书名号"; ((pass++))
  fi
  unset -f check
else
  echo "  - 跳过（未生成 test-bookmarks.txt）"
fi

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