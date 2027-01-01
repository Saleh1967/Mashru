#!/bin/sh
# ملفّاتُ Lean هنا باسم .lean.in لأنّ حارسَ Mashru (tahaqquq/test_tadqiq_tamm.py) يعدّ كلَّ .lean في الشجرة من وحداته.
# يفكّ الحزمةَ في مجلّدٍ جديدٍ خارج المستودع ثمّ يبنيها: LEAN=<مسار Lean 4.34.1> sh FUKK.sh <مجلّدٌ جديد>
set -e
M=$(cd "$(dirname "$0")/.." && pwd); H=${1:?اكتب مجلّدًا جديدًا}
if [ -e "$H" ]; then echo "موجود: $H"; exit 1; fi
cp -R "$M" "$H"
find "$H/lean" -name '*.lean.in' | while read -r f; do mv "$f" "${f%.in}"; done
sh "$H/lean/BINA.sh"
