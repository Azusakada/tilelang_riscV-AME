# Ztt v0.6 指令与页码

页码对应 Ztt v0.6（8d27acd）。有规范的同学可在本机对照原文。boscztt-v0.6.json 来自 OpenXiangShan/AME_llvm 的 d51ccae5a8430cf11c91f5c1a562307e8fd3faf1，作者 BOSC & ICT, CAS；路径 llvm/test/CodeGen/RISCV/boscztt/Inputs/boscztt-v0.6.json。查阅完整规范和编码不等于通过执行验证。

49　ame.acquire rd, rs1
50　ame.release
51　agettyp rd, ad
52　asettyp ad, rs1
53　mabs.ew md, ms1
54　mabsdiff.ew md, ms1, ms2
55　mabsdiff.ew.x md, rs1, ms2
56　madd.ew md, ms1, ms2
57　madd.ew.x md, rs1, ms2
58　mand.ew md, ms1, ms2
59　mand.ew.x md, rs1, ms2
60　mandnot.ew md, ms1, ms2
61　mandnot.ew.x md, rs1, ms2
62　mcmovge.ew md, ms1, ms2
63　mcmovlt.ew md, ms1, ms2
64　mcmpge.ew md, ms1, ms2
65　mcmpge.ew.x md, rs1, ms2
66　mcmplt.ew md, ms1, ms2
67　mcmplt.ew.x md, rs1, ms2
68　mcolbcast.ew.x md, rs1, ms2
69　mcolgather.ew md, ms1, ms2
70　mcolid.ew md
71　mcolshift.ew.x md, rs1, ms2
72　mcolunzip.ew ms1, ms2
73　mcolzip.ew ms1, ms2
74　mconv.ew md, ms1
75　mbcast.m.x md, rs1, rs2
76　mcos.ew md, ms1
77　mexp2.ew md, ms1
78　mfrintm.ew md, ms1
79　mfrintn.ew md, ms1
80　mfrintp.ew md, ms1
81　mfrintz.ew md, ms1
82　mgettyp rd, ms1
83　mhdiff.ew md, ms1, ms2
84　mhdiff.ew.x md, rs1, ms2
85　mldexp.ew md, ms1, ms2
86　mldexp.ew.x md, rs1, ms2
87　mldexpacc.ew md, ms1, ms2
88　mldexpacc.ew.x md, rs1, ms2
89　mlog2.ew md, ms1
90　mlog2sub.ew md, ms1, ms2
91　mlog2sub.ew.x md, rs1, ms2
92　mls.1r md, rs1
93　mls.cm md, rs1
94　mls.rm md, rs1
95　mls.st md, (rs1), rs2
96　mls.tst md, (rs1), rs2
97　mmax.ew md, ms1, ms2
98　mmax.ew.x md, rs1, ms2
99　mmean.ew md, ms1, ms2
100　mmean.ew.x md, rs1, ms2
101　mmin.ew md, ms1, ms2
102　mmin.ew.x md, rs1, ms2
103　mmov.m.a md, acc
104　mmov.a.m acc, ms
105　mmov.m.m md, ms
106　mmove8.m.x md, rs2, rs1
107　mmove16.m.x md, rs2, rs1
108　mmove32.m.x md, rs2, rs1
109　mmove64.m.x md, rs2, rs1
110　mmove8.x.m rd, ms2, rs1
111　mmove16.x.m rd, ms2, rs1
112　mmove32.x.m rd, ms2, rs1
113　mmove64.x.m rd, ms2, rs1
114　mmul.ew md, ms1, ms2
115　mmul.ew.x md, rs1, ms2
116　mmulacc.2d acc, ms1, ms2
117　mmulacc.ew md, ms1, ms2
118　mmulacc.ew.x md, rs1, ms2
119　mmulaccneg.2d acc, ms1, ms2
120　mmulaccneg.ew md, ms1, ms2
121　mmulaccneg.ew.x md, rs1, ms2
122　mmuladd.ew md, ms1, ms2
123　mmuladd.ew.x md, rs1, ms2
124　mmulatacc.2d acc, ms1, ms2
125　mmulataccneg.2d acc, ms1, ms2
126　mmulbtacc.2d acc, ms1, ms2
127　mmulbtaccneg.2d acc, ms1, ms2
128　mmulneg.ew md, ms1, ms2
129　mmulneg.ew.x md, rs1, ms2
130　mmulsub.ew md, ms1, ms2
131　mmulsub.ew.x md, rs1, ms2
132　mor.ew md, ms1, ms2
133　mor.ew.x md, rs1, ms2
134　mornot.ew md, ms1, ms2
135　mornot.ew.x md, rs1, ms2
136　mpack.ew.x md, rs1, ms2
137　mprefixadd.col md, ms1
138　mprefixadd.row md, ms1
139　mprefixmax.col md, ms1
140　mprefixmax.row md, ms1
141　mrdexp.ew md, ms1, ms2
142　mrdexpacc.ew md, ms1, ms2
143　mrec.ew md, ms1
144　mreduceadd.col md, ms1
145　mreduceadd.row md, ms1
146　mreducemax.col md, ms1
147　mreducemax.row md, ms1
148　mreducemin.col md, ms1
149　mreducemin.row md, ms1
150　mrowbcast.ew.x md, rs1, ms2
151　mrowgather.ew md, ms1, ms2
152　mrowid.ew md
153　mrowshift.ew.x md, rs1, ms2
154　mrowunzip.ew ms1, ms2
155　mrowzip.ew ms1, ms2
156　mrsqrt.ew md, ms1
157　mrowscatadd.ew md, ms1, ms2
158　mcolscatadd.ew md, ms1, ms2
159　mrowscatmax.ew md, ms1, ms2
160　mcolscatmax.ew md, ms1, ms2
161　mselge.ew md, ms1, ms2
162　msellt.ew md, ms1, ms2
163　msettyp md, rs1
164　msin.ew md, ms1
165　msll.ew md, ms1, ms2
166　msll.ew.x md, rs1, ms2
167　msqrt.ew md, ms1
168　msra.ew md, ms1, ms2
169　msra.ew.x md, rs1, ms2
170　msrl.ew md, ms1, ms2
171　msrl.ew.x md, rs1, ms2
172　mss.1r ms1, rs1
173　mss.cm ms1, rs1
174　mss.rm ms1, rs1
175　mss.st ms1, (rs1), rs2
176　mss.tst ms1, (rs1), rs2
177　msub.ew md, ms1, ms2
178　msub.ew.x md, rs1, ms2
179　msublog2.ew md, ms1, ms2
180　msublog2.ew.x md, rs1, ms2
181　mtanh.ew md, ms1
182　munpack.ew.x md, rs1, ms2
183　mxor.ew md, ms1, ms2
184　mxor.ew.x md, rs1, ms2
185　mzero.2d.acc acc
186　mzero.2d.m md
