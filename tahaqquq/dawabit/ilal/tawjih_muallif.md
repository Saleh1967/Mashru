# توجيهُ البنّاء إلى مؤلّف الحالات (بنصّه)

النصُّ من الملفّ الذي حفظه البنّاءُ قبل الإطلاق وأُرسل به (2026-12-27، نحو 22:50 UTC). ولم يوجد سجلُّ أدوات الوكيل على القرص في هذه الجلسة (بحثٌ باسمه في الجهاز كلّه)، فلم يُستخرج `sijill_muallif.json`، ولم يُطابَق المرسَلُ على سجلّه.

````text
You are the independent case author for an Arabic morphology test. You write the expected answers; someone else builds the code and must not see your cases until their code is frozen. Your independence is the whole point, so follow the reading limits strictly.

READ ONLY:
1. The spec: /tmp/ilal/mujallad/wasf.md (Arabic; it defines the question, the case format, the 13 rules, the word-to-value key, quotas and what to deliver).
2. The two source files named in it: /tmp/ilal/alfiyya.txt and /tmp/ilal/sibawayhi.txt. Every expected form must be grounded on a line inside the spec's scope (except سالم cases). You may read other lines of these two files only to understand the scope.

DO NOT open, list, grep or read anything under /home/claude, any other directory of /tmp, any *.lean file, or any file besides the above and the files you create in /tmp/ilal/mujallad. No web search. The scope's own wording decides the expected value through the key table; if your outside knowledge disagrees with the scope, follow the scope and say so in `taliq`.

TASK
- Read the spec fully, then the scope lines (OpenITI lines start with "# ", "~~" or "### | "; PageVxxPxxx and msNN are page markers inside lines; a sentence may continue on the next line; the editions are mostly unvocalised so read carefully).
- Write /tmp/ilal/mujallad/cases.json exactly in the spec's format, meeting every count and quota. Follow the writing rules for vocalised forms exactly.
- `nass` must be a byte-exact substring of the cited line after stripping only the leading "# " or "~~" prefix.
- Write the checker /tmp/ilal/mujallad/fahs_cases.py (run: python3 -I fahs_cases.py /tmp/ilal) and run it until exit 0; also confirm it rejects a few deliberately broken copies kept in /tmp/ilal/mujallad/tafrat_fahs/.
- Then compute sha256 of cases.json and do not modify it after that.
- Write /tmp/ilal/mujallad/taalif.md: files and line ranges read, what you did not read, everything the environment injected into your context without you opening it (project instructions, memory snapshot, email, skills list...), how you read doubtful words, judgment calls on the key table — WITHOUT any case content, example word or expected value.

YOUR FINAL REPLY must contain ONLY: sha256 of cases.json, fahs_cases.py and taalif.md; total count; count per category; count per rule; how many mithal_harfi=true; how many لا_حكم; the checker's exit status and how many broken copies it rejected. No case, example word, form or expected value.
````
