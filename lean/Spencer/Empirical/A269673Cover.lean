import Spencer.Empirical.CubicCover
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel000
import Spencer.Empirical.A269673Panel001
import Spencer.Empirical.A269673Panel002
import Spencer.Empirical.A269673Panel003
import Spencer.Empirical.A269673Panel004
import Spencer.Empirical.A269673Panel005
import Spencer.Empirical.A269673Panel006
import Spencer.Empirical.A269673Panel007
import Spencer.Empirical.A269673Panel008
import Spencer.Empirical.A269673Panel009
import Spencer.Empirical.A269673Panel010
import Spencer.Empirical.A269673Panel011
import Spencer.Empirical.A269673Panel012
import Spencer.Empirical.A269673Panel013
import Spencer.Empirical.A269673Panel014
import Spencer.Empirical.A269673Panel015
import Spencer.Empirical.A269673Panel016
import Spencer.Empirical.A269673Panel017
import Spencer.Empirical.A269673Panel018
import Spencer.Empirical.A269673Panel019
import Spencer.Empirical.A269673Panel020
import Spencer.Empirical.A269673Panel021
import Spencer.Empirical.A269673Panel022
import Spencer.Empirical.A269673Panel023
import Spencer.Empirical.A269673Panel024
import Spencer.Empirical.A269673Panel025
import Spencer.Empirical.A269673Panel026
import Spencer.Empirical.A269673Panel027
import Spencer.Empirical.A269673Panel028
import Spencer.Empirical.A269673Panel029
import Spencer.Empirical.A269673Panel030
import Spencer.Empirical.A269673Panel031
import Spencer.Empirical.A269673Panel032
import Spencer.Empirical.A269673Panel033
import Spencer.Empirical.A269673Panel034
import Spencer.Empirical.A269673Panel035
import Spencer.Empirical.A269673Panel036
import Spencer.Empirical.A269673Panel037
import Spencer.Empirical.A269673Panel038
import Spencer.Empirical.A269673Panel039
import Spencer.Empirical.A269673Panel040
import Spencer.Empirical.A269673Panel041

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 12000000
set_option maxRecDepth 16384

structure CertifiedPrices : Prop where
  p000 : chart.good P000
  p001 : chart.good P001
  p002 : chart.good P002
  p003 : chart.good P003
  p004 : chart.good P004
  p005 : chart.good P005
  p006 : chart.good P006
  p007 : chart.good P007
  p008 : chart.good P008
  p009 : chart.good P009
  p010 : chart.good P010
  p011 : chart.good P011
  p012 : chart.good P012
  p013 : chart.good P013
  p014 : chart.good P014
  p015 : chart.good P015
  p016 : chart.good P016
  p017 : chart.good P017
  p018 : chart.good P018
  p019 : chart.good P019
  p020 : chart.good P020
  p021 : chart.good P021
  p022 : chart.good P022
  p023 : chart.good P023
  p024 : chart.good P024
  p025 : chart.good P025
  p026 : chart.good P026
  p027 : chart.good P027
  p028 : chart.good P028
  p029 : chart.good P029
  p030 : chart.good P030
  p031 : chart.good P031
  p032 : chart.good P032
  p033 : chart.good P033
  p034 : chart.good P034
  p035 : chart.good P035
  p036 : chart.good P036
  p037 : chart.good P037
  p038 : chart.good P038
  p039 : chart.good P039
  p040 : chart.good P040
  p041 : chart.good P041
  p042 : chart.good P042
  p043 : chart.good P043
  p044 : chart.good P044
  p045 : chart.good P045
  p046 : chart.good P046
  p047 : chart.good P047
  p048 : chart.good P048
  p049 : chart.good P049
  p050 : chart.good P050
  p051 : chart.good P051
  p052 : chart.good P052
  p053 : chart.good P053
  p054 : chart.good P054
  p055 : chart.good P055
  p056 : chart.good P056
  p057 : chart.good P057
  p058 : chart.good P058
  p059 : chart.good P059
  p060 : chart.good P060
  p061 : chart.good P061
  p062 : chart.good P062
  p063 : chart.good P063
  p064 : chart.good P064
  p065 : chart.good P065
  p066 : chart.good P066
  p067 : chart.good P067
  p068 : chart.good P068
  p069 : chart.good P069
  p070 : chart.good P070
  p071 : chart.good P071
  p072 : chart.good P072
  p073 : chart.good P073
  p074 : chart.good P074
  p075 : chart.good P075
  p076 : chart.good P076
  p077 : chart.good P077
  p078 : chart.good P078
  p079 : chart.good P079
  p080 : chart.good P080
  p081 : chart.good P081
  p082 : chart.good P082
  p083 : chart.good P083
  p084 : chart.good P084
  p085 : chart.good P085
  p086 : chart.good P086
  p087 : chart.good P087
  p088 : chart.good P088
  p089 : chart.good P089
  p090 : chart.good P090
  p091 : chart.good P091
  p092 : chart.good P092
  p093 : chart.good P093
  p094 : chart.good P094
  p095 : chart.good P095
  p096 : chart.good P096
  p097 : chart.good P097
  p098 : chart.good P098
  p099 : chart.good P099
  p100 : chart.good P100
  p101 : chart.good P101
  p102 : chart.good P102
  p103 : chart.good P103
  p104 : chart.good P104
  p105 : chart.good P105
  p106 : chart.good P106
  p107 : chart.good P107
  p108 : chart.good P108
  p109 : chart.good P109
  p110 : chart.good P110
  p111 : chart.good P111
  p112 : chart.good P112
  p113 : chart.good P113
  p114 : chart.good P114
  p115 : chart.good P115
  p116 : chart.good P116
  p117 : chart.good P117
  p118 : chart.good P118
  p119 : chart.good P119
  p120 : chart.good P120
  p121 : chart.good P121
  p122 : chart.good P122
  p123 : chart.good P123
  p124 : chart.good P124
  p125 : chart.good P125
  p126 : chart.good P126
  p127 : chart.good P127
  p128 : chart.good P128
  p129 : chart.good P129
  p130 : chart.good P130
  p131 : chart.good P131
  p132 : chart.good P132
  p133 : chart.good P133
  p134 : chart.good P134
  p135 : chart.good P135
  p136 : chart.good P136
  p137 : chart.good P137
  p138 : chart.good P138
  p139 : chart.good P139
  p140 : chart.good P140
  p141 : chart.good P141
  p142 : chart.good P142
  p143 : chart.good P143
  p144 : chart.good P144
  p145 : chart.good P145
  p146 : chart.good P146
  p147 : chart.good P147
  p148 : chart.good P148
  p149 : chart.good P149
  p150 : chart.good P150
  p151 : chart.good P151
  p152 : chart.good P152
  p153 : chart.good P153
  p154 : chart.good P154
  p155 : chart.good P155
  p156 : chart.good P156
  p157 : chart.good P157
  p158 : chart.good P158
  p159 : chart.good P159
  p160 : chart.good P160
  p161 : chart.good P161
  p162 : chart.good P162
  p163 : chart.good P163
  p164 : chart.good P164
  p165 : chart.good P165
  p166 : chart.good P166
  p167 : chart.good P167
  p168 : chart.good P168
  p169 : chart.good P169
  p170 : chart.good P170
  p171 : chart.good P171
  p172 : chart.good P172
  p173 : chart.good P173
  p174 : chart.good P174
  p175 : chart.good P175
  p176 : chart.good P176
  p177 : chart.good P177
  p178 : chart.good P178
  p179 : chart.good P179
  p180 : chart.good P180
  p181 : chart.good P181
  p182 : chart.good P182
  p183 : chart.good P183
  p184 : chart.good P184
  p185 : chart.good P185
  p186 : chart.good P186
  p187 : chart.good P187
  p188 : chart.good P188
  p189 : chart.good P189
  p190 : chart.good P190
  p191 : chart.good P191
  p192 : chart.good P192
  p193 : chart.good P193
  p194 : chart.good P194
  p195 : chart.good P195
  p196 : chart.good P196
  p197 : chart.good P197
  p198 : chart.good P198
  p199 : chart.good P199
  p200 : chart.good P200
  p201 : chart.good P201
  p202 : chart.good P202
  p203 : chart.good P203
  p204 : chart.good P204
  p205 : chart.good P205
  p206 : chart.good P206
  p207 : chart.good P207
  p208 : chart.good P208
  p209 : chart.good P209
  p210 : chart.good P210
  p211 : chart.good P211
  p212 : chart.good P212
  p213 : chart.good P213
  p214 : chart.good P214
  p215 : chart.good P215
  p216 : chart.good P216
  p217 : chart.good P217
  p218 : chart.good P218
  p219 : chart.good P219
  p220 : chart.good P220
  p221 : chart.good P221
  p222 : chart.good P222
  p223 : chart.good P223
  p224 : chart.good P224
  p225 : chart.good P225
  p226 : chart.good P226
  p227 : chart.good P227
  p228 : chart.good P228
  p229 : chart.good P229
  p230 : chart.good P230
  p231 : chart.good P231
  p232 : chart.good P232
  p233 : chart.good P233
  p234 : chart.good P234
  p235 : chart.good P235
  p236 : chart.good P236
  p237 : chart.good P237
  p238 : chart.good P238
  p239 : chart.good P239
  p240 : chart.good P240
  p241 : chart.good P241
  p242 : chart.good P242
  p243 : chart.good P243
  p244 : chart.good P244
  p245 : chart.good P245
  p246 : chart.good P246
  p247 : chart.good P247
  p248 : chart.good P248
  p249 : chart.good P249
  p250 : chart.good P250
  p251 : chart.good P251
  p252 : chart.good P252
  p253 : chart.good P253
  p254 : chart.good P254
  p255 : chart.good P255
  p256 : chart.good P256
  p257 : chart.good P257
  p258 : chart.good P258
  p259 : chart.good P259
  p260 : chart.good P260
  p261 : chart.good P261
  p262 : chart.good P262
  p263 : chart.good P263
  p264 : chart.good P264
  p265 : chart.good P265
  p266 : chart.good P266
  p267 : chart.good P267
  p268 : chart.good P268
  p269 : chart.good P269
  p270 : chart.good P270
  p271 : chart.good P271
  p272 : chart.good P272
  p273 : chart.good P273
  p274 : chart.good P274
  p275 : chart.good P275
  p276 : chart.good P276
  p277 : chart.good P277
  p278 : chart.good P278
  p279 : chart.good P279
  p280 : chart.good P280
  p281 : chart.good P281
  p282 : chart.good P282
  p283 : chart.good P283
  p284 : chart.good P284
  p285 : chart.good P285
  p286 : chart.good P286
  p287 : chart.good P287
  p288 : chart.good P288
  p289 : chart.good P289
  p290 : chart.good P290
  p291 : chart.good P291
  p292 : chart.good P292
  p293 : chart.good P293
  p294 : chart.good P294
  p295 : chart.good P295
  p296 : chart.good P296
  p297 : chart.good P297
  p298 : chart.good P298
  p299 : chart.good P299
  p300 : chart.good P300
  p301 : chart.good P301
  p302 : chart.good P302
  p303 : chart.good P303
  p304 : chart.good P304
  p305 : chart.good P305
  p306 : chart.good P306
  p307 : chart.good P307
  p308 : chart.good P308
  p309 : chart.good P309
  p310 : chart.good P310
  p311 : chart.good P311
  p312 : chart.good P312
  p313 : chart.good P313
  p314 : chart.good P314
  p315 : chart.good P315
  p316 : chart.good P316
  p317 : chart.good P317
  p318 : chart.good P318
  p319 : chart.good P319
  p320 : chart.good P320
  p321 : chart.good P321
  p322 : chart.good P322
  p323 : chart.good P323
  p324 : chart.good P324
  p325 : chart.good P325
  p326 : chart.good P326
  p327 : chart.good P327
  p328 : chart.good P328
  p329 : chart.good P329
  p330 : chart.good P330

theorem CertifiedPrices.prices (hcert : CertifiedPrices) :
    Wide.Prices lo (59/200) L Lp
    h hv hz hzz g gv gz gzz j jv jz jzz p pv pz pzz := by
  have col000 : chart.covered 10000 0 140 0 10000 :=
    (Chart.split_ξ (x:=6050) (Chart.split_ξ (x:=3500) (Chart.split_ξ (x:=1350) (Chart.leaf (P:=P000) hcert.p000)
    (Chart.split_ξ (x:=2550) (Chart.leaf (P:=P001) hcert.p001)
    (Chart.leaf (P:=P002) hcert.p002)))
    (Chart.split_ξ (x:=4840) (Chart.split_ξ (x:=4250) (Chart.leaf (P:=P003) hcert.p003)
    (Chart.leaf (P:=P004) hcert.p004))
    (Chart.split_ξ (x:=5400) (Chart.leaf (P:=P005) hcert.p005)
    (Chart.leaf (P:=P006) hcert.p006))))
    (Chart.split_ξ (x:=7900) (Chart.split_ξ (x:=7140) (Chart.split_ξ (x:=6650) (Chart.leaf (P:=P007) hcert.p007)
    (Chart.leaf (P:=P008) hcert.p008))
    (Chart.split_ξ (x:=7550) (Chart.leaf (P:=P009) hcert.p009)
    (Chart.leaf (P:=P010) hcert.p010)))
    (Chart.split_ξ (x:=8440) (Chart.split_ξ (x:=8180) (Chart.leaf (P:=P011) hcert.p011)
    (Chart.leaf (P:=P012) hcert.p012))
    (Chart.split_ξ (x:=9000) (Chart.leaf (P:=P013) hcert.p013)
    (Chart.leaf (P:=P014) hcert.p014)))))
  have col001 : chart.covered 10000 140 340 0 10000 :=
    (Chart.split_ξ (x:=6050) (Chart.split_ξ (x:=3500) (Chart.split_ξ (x:=1350) (Chart.leaf (P:=P015) hcert.p015)
    (Chart.split_ξ (x:=2550) (Chart.leaf (P:=P016) hcert.p016)
    (Chart.leaf (P:=P017) hcert.p017)))
    (Chart.split_ξ (x:=4840) (Chart.split_ξ (x:=4250) (Chart.leaf (P:=P018) hcert.p018)
    (Chart.leaf (P:=P019) hcert.p019))
    (Chart.split_ξ (x:=5400) (Chart.leaf (P:=P020) hcert.p020)
    (Chart.leaf (P:=P021) hcert.p021))))
    (Chart.split_ξ (x:=7900) (Chart.split_ξ (x:=7140) (Chart.split_ξ (x:=6650) (Chart.leaf (P:=P022) hcert.p022)
    (Chart.leaf (P:=P023) hcert.p023))
    (Chart.split_ξ (x:=7550) (Chart.leaf (P:=P024) hcert.p024)
    (Chart.leaf (P:=P025) hcert.p025)))
    (Chart.split_ξ (x:=8440) (Chart.split_ξ (x:=8180) (Chart.leaf (P:=P026) hcert.p026)
    (Chart.leaf (P:=P027) hcert.p027))
    (Chart.split_ξ (x:=9000) (Chart.leaf (P:=P028) hcert.p028)
    (Chart.leaf (P:=P029) hcert.p029)))))
  have col002 : chart.covered 10000 340 640 0 10000 :=
    (Chart.split_ξ (x:=6350) (Chart.split_ξ (x:=4250) (Chart.split_ξ (x:=2550) (Chart.split_ξ (x:=1350) (Chart.leaf (P:=P030) hcert.p030)
    (Chart.leaf (P:=P031) hcert.p031))
    (Chart.split_ξ (x:=3500) (Chart.leaf (P:=P032) hcert.p032)
    (Chart.leaf (P:=P033) hcert.p033)))
    (Chart.split_ξ (x:=5400) (Chart.split_ξ (x:=4840) (Chart.leaf (P:=P034) hcert.p034)
    (Chart.leaf (P:=P035) hcert.p035))
    (Chart.split_ξ (x:=6050) (Chart.leaf (P:=P036) hcert.p036)
    (Chart.leaf (P:=P037) hcert.p037))))
    (Chart.split_ξ (x:=7900) (Chart.split_ξ (x:=7140) (Chart.split_ξ (x:=6650) (Chart.leaf (P:=P038) hcert.p038)
    (Chart.leaf (P:=P039) hcert.p039))
    (Chart.split_ξ (x:=7550) (Chart.leaf (P:=P040) hcert.p040)
    (Chart.leaf (P:=P041) hcert.p041)))
    (Chart.split_ξ (x:=8440) (Chart.split_ξ (x:=8180) (Chart.leaf (P:=P042) hcert.p042)
    (Chart.leaf (P:=P043) hcert.p043))
    (Chart.split_ξ (x:=9000) (Chart.leaf (P:=P044) hcert.p044)
    (Chart.leaf (P:=P045) hcert.p045)))))
  have col003 : chart.covered 10000 640 1040 0 10000 :=
    (Chart.split_ξ (x:=6050) (Chart.split_ξ (x:=3500) (Chart.split_ξ (x:=1350) (Chart.leaf (P:=P046) hcert.p046)
    (Chart.split_ξ (x:=2550) (Chart.leaf (P:=P047) hcert.p047)
    (Chart.leaf (P:=P048) hcert.p048)))
    (Chart.split_ξ (x:=4840) (Chart.split_ξ (x:=4250) (Chart.leaf (P:=P049) hcert.p049)
    (Chart.leaf (P:=P050) hcert.p050))
    (Chart.split_ξ (x:=5400) (Chart.leaf (P:=P051) hcert.p051)
    (Chart.leaf (P:=P052) hcert.p052))))
    (Chart.split_ξ (x:=7900) (Chart.split_ξ (x:=7140) (Chart.split_ξ (x:=6650) (Chart.leaf (P:=P053) hcert.p053)
    (Chart.leaf (P:=P054) hcert.p054))
    (Chart.split_ξ (x:=7550) (Chart.leaf (P:=P055) hcert.p055)
    (Chart.leaf (P:=P056) hcert.p056)))
    (Chart.split_ξ (x:=8440) (Chart.split_ξ (x:=8180) (Chart.leaf (P:=P057) hcert.p057)
    (Chart.leaf (P:=P058) hcert.p058))
    (Chart.split_ξ (x:=9000) (Chart.leaf (P:=P059) hcert.p059)
    (Chart.leaf (P:=P060) hcert.p060)))))
  have col004 : chart.covered 10000 1040 1500 0 10000 :=
    (Chart.split_ξ (x:=6050) (Chart.split_ξ (x:=3500) (Chart.split_ξ (x:=1350) (Chart.leaf (P:=P061) hcert.p061)
    (Chart.split_ξ (x:=2550) (Chart.leaf (P:=P062) hcert.p062)
    (Chart.leaf (P:=P063) hcert.p063)))
    (Chart.split_ξ (x:=4840) (Chart.split_ξ (x:=4250) (Chart.leaf (P:=P064) hcert.p064)
    (Chart.leaf (P:=P065) hcert.p065))
    (Chart.split_ξ (x:=5400) (Chart.leaf (P:=P066) hcert.p066)
    (Chart.leaf (P:=P067) hcert.p067))))
    (Chart.split_ξ (x:=7900) (Chart.split_ξ (x:=7140) (Chart.split_ξ (x:=6650) (Chart.leaf (P:=P068) hcert.p068)
    (Chart.leaf (P:=P069) hcert.p069))
    (Chart.split_ξ (x:=7550) (Chart.leaf (P:=P070) hcert.p070)
    (Chart.leaf (P:=P071) hcert.p071)))
    (Chart.split_ξ (x:=8440) (Chart.split_ξ (x:=8180) (Chart.leaf (P:=P072) hcert.p072)
    (Chart.leaf (P:=P073) hcert.p073))
    (Chart.split_ξ (x:=9000) (Chart.leaf (P:=P074) hcert.p074)
    (Chart.leaf (P:=P075) hcert.p075)))))
  have col005 : chart.covered 10000 1500 2100 0 10000 :=
    (Chart.split_ξ (x:=6050) (Chart.split_ξ (x:=3500) (Chart.split_ξ (x:=1350) (Chart.leaf (P:=P076) hcert.p076)
    (Chart.split_ξ (x:=2550) (Chart.leaf (P:=P077) hcert.p077)
    (Chart.leaf (P:=P078) hcert.p078)))
    (Chart.split_ξ (x:=4840) (Chart.split_ξ (x:=4250) (Chart.leaf (P:=P079) hcert.p079)
    (Chart.leaf (P:=P080) hcert.p080))
    (Chart.split_ξ (x:=5400) (Chart.leaf (P:=P081) hcert.p081)
    (Chart.leaf (P:=P082) hcert.p082))))
    (Chart.split_ξ (x:=7900) (Chart.split_ξ (x:=7140) (Chart.split_ξ (x:=6650) (Chart.leaf (P:=P083) hcert.p083)
    (Chart.leaf (P:=P084) hcert.p084))
    (Chart.split_ξ (x:=7550) (Chart.leaf (P:=P085) hcert.p085)
    (Chart.leaf (P:=P086) hcert.p086)))
    (Chart.split_ξ (x:=8440) (Chart.split_ξ (x:=8180) (Chart.leaf (P:=P087) hcert.p087)
    (Chart.leaf (P:=P088) hcert.p088))
    (Chart.split_ξ (x:=9000) (Chart.leaf (P:=P089) hcert.p089)
    (Chart.leaf (P:=P090) hcert.p090)))))
  have col006 : chart.covered 10000 2100 2475 0 10000 :=
    (Chart.split_ξ (x:=5400) (Chart.split_ξ (x:=3262) (Chart.split_ξ (x:=2550) (Chart.split_ξ (x:=1350) (Chart.clip (P:=P091) (a:=2100) (b:=2475) hcert.p091 (by decide))
    (Chart.clip (P:=P092) (a:=2100) (b:=2475) hcert.p092 (by decide)))
    (Chart.split_ξ (x:=3025) (Chart.leaf (P:=P093) hcert.p093)
    (Chart.leaf (P:=P096) hcert.p096)))
    (Chart.split_ξ (x:=4250) (Chart.split_ξ (x:=3500) (Chart.leaf (P:=P097) hcert.p097)
    (Chart.clip (P:=P100) (a:=2100) (b:=2475) hcert.p100 (by decide)))
    (Chart.split_ξ (x:=4840) (Chart.clip (P:=P101) (a:=2100) (b:=2475) hcert.p101 (by decide))
    (Chart.clip (P:=P102) (a:=2100) (b:=2475) hcert.p102 (by decide)))))
    (Chart.split_ξ (x:=7550) (Chart.split_ξ (x:=6650) (Chart.split_ξ (x:=6050) (Chart.clip (P:=P103) (a:=2100) (b:=2475) hcert.p103 (by decide))
    (Chart.clip (P:=P104) (a:=2100) (b:=2475) hcert.p104 (by decide)))
    (Chart.split_ξ (x:=7140) (Chart.clip (P:=P105) (a:=2100) (b:=2475) hcert.p105 (by decide))
    (Chart.clip (P:=P106) (a:=2100) (b:=2475) hcert.p106 (by decide))))
    (Chart.split_ξ (x:=8180) (Chart.split_ξ (x:=7900) (Chart.clip (P:=P107) (a:=2100) (b:=2475) hcert.p107 (by decide))
    (Chart.clip (P:=P108) (a:=2100) (b:=2475) hcert.p108 (by decide)))
    (Chart.split_ξ (x:=8440) (Chart.clip (P:=P109) (a:=2100) (b:=2475) hcert.p109 (by decide))
    (Chart.split_ξ (x:=9000) (Chart.clip (P:=P110) (a:=2100) (b:=2475) hcert.p110 (by decide))
    (Chart.clip (P:=P111) (a:=2100) (b:=2475) hcert.p111 (by decide)))))))
  have col007 : chart.covered 10000 2475 2850 0 10000 :=
    (Chart.split_ξ (x:=5400) (Chart.split_ξ (x:=3025) (Chart.split_ξ (x:=2550) (Chart.split_ξ (x:=1350) (Chart.clip (P:=P091) (a:=2475) (b:=2850) hcert.p091 (by decide))
    (Chart.clip (P:=P092) (a:=2475) (b:=2850) hcert.p092 (by decide)))
    (Chart.split_ξ (x:=2787) (Chart.leaf (P:=P094) hcert.p094)
    (Chart.leaf (P:=P095) hcert.p095)))
    (Chart.split_ξ (x:=3500) (Chart.split_ξ (x:=3262) (Chart.leaf (P:=P098) hcert.p098)
    (Chart.leaf (P:=P099) hcert.p099))
    (Chart.split_ξ (x:=4250) (Chart.clip (P:=P100) (a:=2475) (b:=2850) hcert.p100 (by decide))
    (Chart.split_ξ (x:=4840) (Chart.clip (P:=P101) (a:=2475) (b:=2850) hcert.p101 (by decide))
    (Chart.clip (P:=P102) (a:=2475) (b:=2850) hcert.p102 (by decide))))))
    (Chart.split_ξ (x:=7550) (Chart.split_ξ (x:=6650) (Chart.split_ξ (x:=6050) (Chart.clip (P:=P103) (a:=2475) (b:=2850) hcert.p103 (by decide))
    (Chart.clip (P:=P104) (a:=2475) (b:=2850) hcert.p104 (by decide)))
    (Chart.split_ξ (x:=7140) (Chart.clip (P:=P105) (a:=2475) (b:=2850) hcert.p105 (by decide))
    (Chart.clip (P:=P106) (a:=2475) (b:=2850) hcert.p106 (by decide))))
    (Chart.split_ξ (x:=8180) (Chart.split_ξ (x:=7900) (Chart.clip (P:=P107) (a:=2475) (b:=2850) hcert.p107 (by decide))
    (Chart.clip (P:=P108) (a:=2475) (b:=2850) hcert.p108 (by decide)))
    (Chart.split_ξ (x:=8440) (Chart.clip (P:=P109) (a:=2475) (b:=2850) hcert.p109 (by decide))
    (Chart.split_ξ (x:=9000) (Chart.clip (P:=P110) (a:=2475) (b:=2850) hcert.p110 (by decide))
    (Chart.clip (P:=P111) (a:=2475) (b:=2850) hcert.p111 (by decide)))))))
  have col008 : chart.covered 10000 2850 3250 0 10000 :=
    (Chart.split_ξ (x:=6050) (Chart.split_ξ (x:=3500) (Chart.split_ξ (x:=1350) (Chart.clip (P:=P112) (a:=2850) (b:=3250) hcert.p112 (by decide))
    (Chart.split_ξ (x:=2550) (Chart.clip (P:=P113) (a:=2850) (b:=3250) hcert.p113 (by decide))
    (Chart.clip (P:=P114) (a:=2850) (b:=3250) hcert.p114 (by decide))))
    (Chart.split_ξ (x:=4840) (Chart.split_ξ (x:=4250) (Chart.clip (P:=P115) (a:=2850) (b:=3250) hcert.p115 (by decide))
    (Chart.clip (P:=P116) (a:=2850) (b:=3250) hcert.p116 (by decide)))
    (Chart.split_ξ (x:=5400) (Chart.clip (P:=P117) (a:=2850) (b:=3250) hcert.p117 (by decide))
    (Chart.clip (P:=P118) (a:=2850) (b:=3250) hcert.p118 (by decide)))))
    (Chart.split_ξ (x:=7470) (Chart.split_ξ (x:=6650) (Chart.clip (P:=P119) (a:=2850) (b:=3250) hcert.p119 (by decide))
    (Chart.split_ξ (x:=7140) (Chart.clip (P:=P120) (a:=2850) (b:=3250) hcert.p120 (by decide))
    (Chart.leaf (P:=P121) hcert.p121)))
    (Chart.split_ξ (x:=8200) (Chart.split_ξ (x:=7800) (Chart.leaf (P:=P122) hcert.p122)
    (Chart.leaf (P:=P125) hcert.p125))
    (Chart.split_ξ (x:=8600) (Chart.leaf (P:=P126) hcert.p126)
    (Chart.clip (P:=P130) (a:=2850) (b:=3250) hcert.p130 (by decide))))))
  have col009 : chart.covered 10000 3250 3450 0 10000 :=
    (Chart.split_ξ (x:=6050) (Chart.split_ξ (x:=3500) (Chart.split_ξ (x:=1350) (Chart.clip (P:=P112) (a:=3250) (b:=3450) hcert.p112 (by decide))
    (Chart.split_ξ (x:=2550) (Chart.clip (P:=P113) (a:=3250) (b:=3450) hcert.p113 (by decide))
    (Chart.clip (P:=P114) (a:=3250) (b:=3450) hcert.p114 (by decide))))
    (Chart.split_ξ (x:=4840) (Chart.split_ξ (x:=4250) (Chart.clip (P:=P115) (a:=3250) (b:=3450) hcert.p115 (by decide))
    (Chart.clip (P:=P116) (a:=3250) (b:=3450) hcert.p116 (by decide)))
    (Chart.split_ξ (x:=5400) (Chart.clip (P:=P117) (a:=3250) (b:=3450) hcert.p117 (by decide))
    (Chart.clip (P:=P118) (a:=3250) (b:=3450) hcert.p118 (by decide)))))
    (Chart.split_ξ (x:=7470) (Chart.split_ξ (x:=6650) (Chart.clip (P:=P119) (a:=3250) (b:=3450) hcert.p119 (by decide))
    (Chart.split_ξ (x:=7140) (Chart.clip (P:=P120) (a:=3250) (b:=3450) hcert.p120 (by decide))
    (Chart.clip (P:=P123) (a:=3250) (b:=3450) hcert.p123 (by decide))))
    (Chart.split_ξ (x:=8200) (Chart.split_ξ (x:=7800) (Chart.clip (P:=P124) (a:=3250) (b:=3450) hcert.p124 (by decide))
    (Chart.leaf (P:=P127) hcert.p127))
    (Chart.split_ξ (x:=8600) (Chart.clip (P:=P129) (a:=3250) (b:=3450) hcert.p129 (by decide))
    (Chart.clip (P:=P130) (a:=3250) (b:=3450) hcert.p130 (by decide))))))
  have col010 : chart.covered 10000 3450 3650 0 10000 :=
    (Chart.split_ξ (x:=6050) (Chart.split_ξ (x:=3500) (Chart.split_ξ (x:=1350) (Chart.clip (P:=P112) (a:=3450) (b:=3650) hcert.p112 (by decide))
    (Chart.split_ξ (x:=2550) (Chart.clip (P:=P113) (a:=3450) (b:=3650) hcert.p113 (by decide))
    (Chart.clip (P:=P114) (a:=3450) (b:=3650) hcert.p114 (by decide))))
    (Chart.split_ξ (x:=4840) (Chart.split_ξ (x:=4250) (Chart.clip (P:=P115) (a:=3450) (b:=3650) hcert.p115 (by decide))
    (Chart.clip (P:=P116) (a:=3450) (b:=3650) hcert.p116 (by decide)))
    (Chart.split_ξ (x:=5400) (Chart.clip (P:=P117) (a:=3450) (b:=3650) hcert.p117 (by decide))
    (Chart.clip (P:=P118) (a:=3450) (b:=3650) hcert.p118 (by decide)))))
    (Chart.split_ξ (x:=7470) (Chart.split_ξ (x:=6650) (Chart.clip (P:=P119) (a:=3450) (b:=3650) hcert.p119 (by decide))
    (Chart.split_ξ (x:=7140) (Chart.clip (P:=P120) (a:=3450) (b:=3650) hcert.p120 (by decide))
    (Chart.clip (P:=P123) (a:=3450) (b:=3650) hcert.p123 (by decide))))
    (Chart.split_ξ (x:=8200) (Chart.split_ξ (x:=7800) (Chart.clip (P:=P124) (a:=3450) (b:=3650) hcert.p124 (by decide))
    (Chart.leaf (P:=P128) hcert.p128))
    (Chart.split_ξ (x:=8600) (Chart.clip (P:=P129) (a:=3450) (b:=3650) hcert.p129 (by decide))
    (Chart.clip (P:=P130) (a:=3450) (b:=3650) hcert.p130 (by decide))))))
  have col011 : chart.covered 10000 3650 4050 0 10000 :=
    (Chart.split_ξ (x:=6050) (Chart.split_ξ (x:=3500) (Chart.split_ξ (x:=1350) (Chart.clip (P:=P131) (a:=3650) (b:=4050) hcert.p131 (by decide))
    (Chart.split_ξ (x:=2550) (Chart.clip (P:=P132) (a:=3650) (b:=4050) hcert.p132 (by decide))
    (Chart.clip (P:=P133) (a:=3650) (b:=4050) hcert.p133 (by decide))))
    (Chart.split_ξ (x:=4840) (Chart.split_ξ (x:=4250) (Chart.clip (P:=P134) (a:=3650) (b:=4050) hcert.p134 (by decide))
    (Chart.clip (P:=P135) (a:=3650) (b:=4050) hcert.p135 (by decide)))
    (Chart.split_ξ (x:=5400) (Chart.clip (P:=P136) (a:=3650) (b:=4050) hcert.p136 (by decide))
    (Chart.clip (P:=P137) (a:=3650) (b:=4050) hcert.p137 (by decide)))))
    (Chart.split_ξ (x:=7470) (Chart.split_ξ (x:=6650) (Chart.clip (P:=P138) (a:=3650) (b:=4050) hcert.p138 (by decide))
    (Chart.split_ξ (x:=7140) (Chart.clip (P:=P139) (a:=3650) (b:=4050) hcert.p139 (by decide))
    (Chart.leaf (P:=P140) hcert.p140)))
    (Chart.split_ξ (x:=8200) (Chart.split_ξ (x:=7800) (Chart.leaf (P:=P141) hcert.p141)
    (Chart.leaf (P:=P144) hcert.p144))
    (Chart.split_ξ (x:=8600) (Chart.leaf (P:=P145) hcert.p145)
    (Chart.clip (P:=P151) (a:=3650) (b:=4050) hcert.p151 (by decide))))))
  have col012 : chart.covered 10000 4050 4250 0 10000 :=
    (Chart.split_ξ (x:=6050) (Chart.split_ξ (x:=3500) (Chart.split_ξ (x:=1350) (Chart.clip (P:=P131) (a:=4050) (b:=4250) hcert.p131 (by decide))
    (Chart.split_ξ (x:=2550) (Chart.clip (P:=P132) (a:=4050) (b:=4250) hcert.p132 (by decide))
    (Chart.clip (P:=P133) (a:=4050) (b:=4250) hcert.p133 (by decide))))
    (Chart.split_ξ (x:=4840) (Chart.split_ξ (x:=4250) (Chart.clip (P:=P134) (a:=4050) (b:=4250) hcert.p134 (by decide))
    (Chart.clip (P:=P135) (a:=4050) (b:=4250) hcert.p135 (by decide)))
    (Chart.split_ξ (x:=5400) (Chart.clip (P:=P136) (a:=4050) (b:=4250) hcert.p136 (by decide))
    (Chart.clip (P:=P137) (a:=4050) (b:=4250) hcert.p137 (by decide)))))
    (Chart.split_ξ (x:=7800) (Chart.split_ξ (x:=7140) (Chart.split_ξ (x:=6650) (Chart.clip (P:=P138) (a:=4050) (b:=4250) hcert.p138 (by decide))
    (Chart.clip (P:=P139) (a:=4050) (b:=4250) hcert.p139 (by decide)))
    (Chart.split_ξ (x:=7470) (Chart.clip (P:=P142) (a:=4050) (b:=4250) hcert.p142 (by decide))
    (Chart.clip (P:=P143) (a:=4050) (b:=4250) hcert.p143 (by decide))))
    (Chart.split_ξ (x:=8200) (Chart.split_ξ (x:=8000) (Chart.leaf (P:=P146) hcert.p146)
    (Chart.leaf (P:=P147) hcert.p147))
    (Chart.split_ξ (x:=8600) (Chart.clip (P:=P150) (a:=4050) (b:=4250) hcert.p150 (by decide))
    (Chart.clip (P:=P151) (a:=4050) (b:=4250) hcert.p151 (by decide))))))
  have col013 : chart.covered 10000 4250 4450 0 10000 :=
    (Chart.split_ξ (x:=6050) (Chart.split_ξ (x:=3500) (Chart.split_ξ (x:=1350) (Chart.clip (P:=P131) (a:=4250) (b:=4450) hcert.p131 (by decide))
    (Chart.split_ξ (x:=2550) (Chart.clip (P:=P132) (a:=4250) (b:=4450) hcert.p132 (by decide))
    (Chart.clip (P:=P133) (a:=4250) (b:=4450) hcert.p133 (by decide))))
    (Chart.split_ξ (x:=4840) (Chart.split_ξ (x:=4250) (Chart.clip (P:=P134) (a:=4250) (b:=4450) hcert.p134 (by decide))
    (Chart.clip (P:=P135) (a:=4250) (b:=4450) hcert.p135 (by decide)))
    (Chart.split_ξ (x:=5400) (Chart.clip (P:=P136) (a:=4250) (b:=4450) hcert.p136 (by decide))
    (Chart.clip (P:=P137) (a:=4250) (b:=4450) hcert.p137 (by decide)))))
    (Chart.split_ξ (x:=7800) (Chart.split_ξ (x:=7140) (Chart.split_ξ (x:=6650) (Chart.clip (P:=P138) (a:=4250) (b:=4450) hcert.p138 (by decide))
    (Chart.clip (P:=P139) (a:=4250) (b:=4450) hcert.p139 (by decide)))
    (Chart.split_ξ (x:=7470) (Chart.clip (P:=P142) (a:=4250) (b:=4450) hcert.p142 (by decide))
    (Chart.clip (P:=P143) (a:=4250) (b:=4450) hcert.p143 (by decide))))
    (Chart.split_ξ (x:=8200) (Chart.split_ξ (x:=8000) (Chart.leaf (P:=P148) hcert.p148)
    (Chart.leaf (P:=P149) hcert.p149))
    (Chart.split_ξ (x:=8600) (Chart.clip (P:=P150) (a:=4250) (b:=4450) hcert.p150 (by decide))
    (Chart.clip (P:=P151) (a:=4250) (b:=4450) hcert.p151 (by decide))))))
  have col014 : chart.covered 10000 4450 4650 0 10000 :=
    (Chart.split_ξ (x:=6050) (Chart.split_ξ (x:=3500) (Chart.split_ξ (x:=1350) (Chart.clip (P:=P152) (a:=4450) (b:=4650) hcert.p152 (by decide))
    (Chart.split_ξ (x:=2550) (Chart.clip (P:=P153) (a:=4450) (b:=4650) hcert.p153 (by decide))
    (Chart.clip (P:=P154) (a:=4450) (b:=4650) hcert.p154 (by decide))))
    (Chart.split_ξ (x:=4840) (Chart.split_ξ (x:=4250) (Chart.clip (P:=P155) (a:=4450) (b:=4650) hcert.p155 (by decide))
    (Chart.clip (P:=P156) (a:=4450) (b:=4650) hcert.p156 (by decide)))
    (Chart.split_ξ (x:=5400) (Chart.clip (P:=P157) (a:=4450) (b:=4650) hcert.p157 (by decide))
    (Chart.clip (P:=P158) (a:=4450) (b:=4650) hcert.p158 (by decide)))))
    (Chart.split_ξ (x:=7800) (Chart.split_ξ (x:=6650) (Chart.clip (P:=P159) (a:=4450) (b:=4650) hcert.p159 (by decide))
    (Chart.split_ξ (x:=7140) (Chart.clip (P:=P160) (a:=4450) (b:=4650) hcert.p160 (by decide))
    (Chart.clip (P:=P161) (a:=4450) (b:=4650) hcert.p161 (by decide))))
    (Chart.split_ξ (x:=8200) (Chart.split_ξ (x:=8000) (Chart.leaf (P:=P163) hcert.p163)
    (Chart.leaf (P:=P164) hcert.p164))
    (Chart.split_ξ (x:=8600) (Chart.clip (P:=P167) (a:=4450) (b:=4650) hcert.p167 (by decide))
    (Chart.clip (P:=P173) (a:=4450) (b:=4650) hcert.p173 (by decide))))))
  have col015 : chart.covered 10000 4650 4850 0 10000 :=
    (Chart.split_ξ (x:=6050) (Chart.split_ξ (x:=3500) (Chart.split_ξ (x:=1350) (Chart.clip (P:=P152) (a:=4650) (b:=4850) hcert.p152 (by decide))
    (Chart.split_ξ (x:=2550) (Chart.clip (P:=P153) (a:=4650) (b:=4850) hcert.p153 (by decide))
    (Chart.clip (P:=P154) (a:=4650) (b:=4850) hcert.p154 (by decide))))
    (Chart.split_ξ (x:=4840) (Chart.split_ξ (x:=4250) (Chart.clip (P:=P155) (a:=4650) (b:=4850) hcert.p155 (by decide))
    (Chart.clip (P:=P156) (a:=4650) (b:=4850) hcert.p156 (by decide)))
    (Chart.split_ξ (x:=5400) (Chart.clip (P:=P157) (a:=4650) (b:=4850) hcert.p157 (by decide))
    (Chart.clip (P:=P158) (a:=4650) (b:=4850) hcert.p158 (by decide)))))
    (Chart.split_ξ (x:=7800) (Chart.split_ξ (x:=6650) (Chart.clip (P:=P159) (a:=4650) (b:=4850) hcert.p159 (by decide))
    (Chart.split_ξ (x:=7140) (Chart.clip (P:=P160) (a:=4650) (b:=4850) hcert.p160 (by decide))
    (Chart.clip (P:=P161) (a:=4650) (b:=4850) hcert.p161 (by decide))))
    (Chart.split_ξ (x:=8200) (Chart.split_ξ (x:=8000) (Chart.leaf (P:=P165) hcert.p165)
    (Chart.leaf (P:=P166) hcert.p166))
    (Chart.split_ξ (x:=8600) (Chart.clip (P:=P167) (a:=4650) (b:=4850) hcert.p167 (by decide))
    (Chart.clip (P:=P173) (a:=4650) (b:=4850) hcert.p173 (by decide))))))
  have col016 : chart.covered 10000 4850 5050 0 10000 :=
    (Chart.split_ξ (x:=6050) (Chart.split_ξ (x:=3500) (Chart.split_ξ (x:=1350) (Chart.clip (P:=P152) (a:=4850) (b:=5050) hcert.p152 (by decide))
    (Chart.split_ξ (x:=2550) (Chart.clip (P:=P153) (a:=4850) (b:=5050) hcert.p153 (by decide))
    (Chart.clip (P:=P154) (a:=4850) (b:=5050) hcert.p154 (by decide))))
    (Chart.split_ξ (x:=4840) (Chart.split_ξ (x:=4250) (Chart.clip (P:=P155) (a:=4850) (b:=5050) hcert.p155 (by decide))
    (Chart.clip (P:=P156) (a:=4850) (b:=5050) hcert.p156 (by decide)))
    (Chart.split_ξ (x:=5400) (Chart.clip (P:=P157) (a:=4850) (b:=5050) hcert.p157 (by decide))
    (Chart.clip (P:=P158) (a:=4850) (b:=5050) hcert.p158 (by decide)))))
    (Chart.split_ξ (x:=7800) (Chart.split_ξ (x:=6650) (Chart.clip (P:=P159) (a:=4850) (b:=5050) hcert.p159 (by decide))
    (Chart.split_ξ (x:=7140) (Chart.clip (P:=P160) (a:=4850) (b:=5050) hcert.p160 (by decide))
    (Chart.clip (P:=P162) (a:=4850) (b:=5050) hcert.p162 (by decide))))
    (Chart.split_ξ (x:=8200) (Chart.split_ξ (x:=8000) (Chart.leaf (P:=P168) hcert.p168)
    (Chart.leaf (P:=P169) hcert.p169))
    (Chart.split_ξ (x:=8600) (Chart.clip (P:=P172) (a:=4850) (b:=5050) hcert.p172 (by decide))
    (Chart.clip (P:=P173) (a:=4850) (b:=5050) hcert.p173 (by decide))))))
  have col017 : chart.covered 10000 5050 5250 0 10000 :=
    (Chart.split_ξ (x:=6050) (Chart.split_ξ (x:=3500) (Chart.split_ξ (x:=1350) (Chart.clip (P:=P152) (a:=5050) (b:=5250) hcert.p152 (by decide))
    (Chart.split_ξ (x:=2550) (Chart.clip (P:=P153) (a:=5050) (b:=5250) hcert.p153 (by decide))
    (Chart.clip (P:=P154) (a:=5050) (b:=5250) hcert.p154 (by decide))))
    (Chart.split_ξ (x:=4840) (Chart.split_ξ (x:=4250) (Chart.clip (P:=P155) (a:=5050) (b:=5250) hcert.p155 (by decide))
    (Chart.clip (P:=P156) (a:=5050) (b:=5250) hcert.p156 (by decide)))
    (Chart.split_ξ (x:=5400) (Chart.clip (P:=P157) (a:=5050) (b:=5250) hcert.p157 (by decide))
    (Chart.clip (P:=P158) (a:=5050) (b:=5250) hcert.p158 (by decide)))))
    (Chart.split_ξ (x:=7800) (Chart.split_ξ (x:=6650) (Chart.clip (P:=P159) (a:=5050) (b:=5250) hcert.p159 (by decide))
    (Chart.split_ξ (x:=7140) (Chart.clip (P:=P160) (a:=5050) (b:=5250) hcert.p160 (by decide))
    (Chart.clip (P:=P162) (a:=5050) (b:=5250) hcert.p162 (by decide))))
    (Chart.split_ξ (x:=8200) (Chart.split_ξ (x:=8000) (Chart.leaf (P:=P170) hcert.p170)
    (Chart.leaf (P:=P171) hcert.p171))
    (Chart.split_ξ (x:=8600) (Chart.clip (P:=P172) (a:=5050) (b:=5250) hcert.p172 (by decide))
    (Chart.clip (P:=P173) (a:=5050) (b:=5250) hcert.p173 (by decide))))))
  have col018 : chart.covered 10000 5250 5437 0 10000 :=
    (Chart.split_ξ (x:=6050) (Chart.split_ξ (x:=3500) (Chart.split_ξ (x:=1350) (Chart.clip (P:=P174) (a:=5250) (b:=5437) hcert.p174 (by decide))
    (Chart.split_ξ (x:=2550) (Chart.clip (P:=P175) (a:=5250) (b:=5437) hcert.p175 (by decide))
    (Chart.clip (P:=P176) (a:=5250) (b:=5437) hcert.p176 (by decide))))
    (Chart.split_ξ (x:=4840) (Chart.split_ξ (x:=4250) (Chart.clip (P:=P177) (a:=5250) (b:=5437) hcert.p177 (by decide))
    (Chart.clip (P:=P178) (a:=5250) (b:=5437) hcert.p178 (by decide)))
    (Chart.split_ξ (x:=5400) (Chart.clip (P:=P179) (a:=5250) (b:=5437) hcert.p179 (by decide))
    (Chart.clip (P:=P180) (a:=5250) (b:=5437) hcert.p180 (by decide)))))
    (Chart.split_ξ (x:=7800) (Chart.split_ξ (x:=6650) (Chart.clip (P:=P181) (a:=5250) (b:=5437) hcert.p181 (by decide))
    (Chart.split_ξ (x:=7140) (Chart.clip (P:=P182) (a:=5250) (b:=5437) hcert.p182 (by decide))
    (Chart.clip (P:=P183) (a:=5250) (b:=5437) hcert.p183 (by decide))))
    (Chart.split_ξ (x:=8200) (Chart.split_ξ (x:=8000) (Chart.leaf (P:=P186) hcert.p186)
    (Chart.leaf (P:=P187) hcert.p187))
    (Chart.split_ξ (x:=8600) (Chart.clip (P:=P190) (a:=5250) (b:=5437) hcert.p190 (by decide))
    (Chart.clip (P:=P192) (a:=5250) (b:=5437) hcert.p192 (by decide))))))
  have col019 : chart.covered 10000 5437 5625 0 10000 :=
    (Chart.split_ξ (x:=6050) (Chart.split_ξ (x:=3500) (Chart.split_ξ (x:=1350) (Chart.clip (P:=P174) (a:=5437) (b:=5625) hcert.p174 (by decide))
    (Chart.split_ξ (x:=2550) (Chart.clip (P:=P175) (a:=5437) (b:=5625) hcert.p175 (by decide))
    (Chart.clip (P:=P176) (a:=5437) (b:=5625) hcert.p176 (by decide))))
    (Chart.split_ξ (x:=4840) (Chart.split_ξ (x:=4250) (Chart.clip (P:=P177) (a:=5437) (b:=5625) hcert.p177 (by decide))
    (Chart.clip (P:=P178) (a:=5437) (b:=5625) hcert.p178 (by decide)))
    (Chart.split_ξ (x:=5400) (Chart.clip (P:=P179) (a:=5437) (b:=5625) hcert.p179 (by decide))
    (Chart.clip (P:=P180) (a:=5437) (b:=5625) hcert.p180 (by decide)))))
    (Chart.split_ξ (x:=7800) (Chart.split_ξ (x:=6650) (Chart.clip (P:=P181) (a:=5437) (b:=5625) hcert.p181 (by decide))
    (Chart.split_ξ (x:=7140) (Chart.clip (P:=P182) (a:=5437) (b:=5625) hcert.p182 (by decide))
    (Chart.clip (P:=P183) (a:=5437) (b:=5625) hcert.p183 (by decide))))
    (Chart.split_ξ (x:=8200) (Chart.split_ξ (x:=8000) (Chart.leaf (P:=P188) hcert.p188)
    (Chart.leaf (P:=P189) hcert.p189))
    (Chart.split_ξ (x:=8600) (Chart.clip (P:=P190) (a:=5437) (b:=5625) hcert.p190 (by decide))
    (Chart.clip (P:=P192) (a:=5437) (b:=5625) hcert.p192 (by decide))))))
  have col020 : chart.covered 10000 5625 6000 0 10000 :=
    (Chart.split_ξ (x:=5400) (Chart.split_ξ (x:=3500) (Chart.split_ξ (x:=1350) (Chart.clip (P:=P174) (a:=5625) (b:=6000) hcert.p174 (by decide))
    (Chart.split_ξ (x:=2550) (Chart.clip (P:=P175) (a:=5625) (b:=6000) hcert.p175 (by decide))
    (Chart.clip (P:=P176) (a:=5625) (b:=6000) hcert.p176 (by decide))))
    (Chart.split_ξ (x:=4250) (Chart.clip (P:=P177) (a:=5625) (b:=6000) hcert.p177 (by decide))
    (Chart.split_ξ (x:=4840) (Chart.clip (P:=P178) (a:=5625) (b:=6000) hcert.p178 (by decide))
    (Chart.clip (P:=P179) (a:=5625) (b:=6000) hcert.p179 (by decide)))))
    (Chart.split_ξ (x:=7140) (Chart.split_ξ (x:=6050) (Chart.clip (P:=P180) (a:=5625) (b:=6000) hcert.p180 (by decide))
    (Chart.split_ξ (x:=6650) (Chart.clip (P:=P181) (a:=5625) (b:=6000) hcert.p181 (by decide))
    (Chart.clip (P:=P182) (a:=5625) (b:=6000) hcert.p182 (by decide))))
    (Chart.split_ξ (x:=7800) (Chart.split_ξ (x:=7470) (Chart.leaf (P:=P184) hcert.p184)
    (Chart.leaf (P:=P185) hcert.p185))
    (Chart.split_ξ (x:=8600) (Chart.leaf (P:=P191) hcert.p191)
    (Chart.clip (P:=P192) (a:=5625) (b:=6000) hcert.p192 (by decide))))))
  have col021 : chart.covered 10000 6000 6175 0 10000 :=
    (Chart.split_ξ (x:=5400) (Chart.split_ξ (x:=3500) (Chart.split_ξ (x:=1350) (Chart.clip (P:=P193) (a:=6000) (b:=6175) hcert.p193 (by decide))
    (Chart.split_ξ (x:=2550) (Chart.clip (P:=P194) (a:=6000) (b:=6175) hcert.p194 (by decide))
    (Chart.clip (P:=P195) (a:=6000) (b:=6175) hcert.p195 (by decide))))
    (Chart.split_ξ (x:=4250) (Chart.clip (P:=P196) (a:=6000) (b:=6175) hcert.p196 (by decide))
    (Chart.split_ξ (x:=4840) (Chart.clip (P:=P197) (a:=6000) (b:=6175) hcert.p197 (by decide))
    (Chart.clip (P:=P198) (a:=6000) (b:=6175) hcert.p198 (by decide)))))
    (Chart.split_ξ (x:=7140) (Chart.split_ξ (x:=6050) (Chart.clip (P:=P199) (a:=6000) (b:=6175) hcert.p199 (by decide))
    (Chart.split_ξ (x:=6650) (Chart.clip (P:=P200) (a:=6000) (b:=6175) hcert.p200 (by decide))
    (Chart.clip (P:=P202) (a:=6000) (b:=6175) hcert.p202 (by decide))))
    (Chart.split_ξ (x:=7800) (Chart.split_ξ (x:=7470) (Chart.clip (P:=P204) (a:=6000) (b:=6175) hcert.p204 (by decide))
    (Chart.leaf (P:=P205) hcert.p205))
    (Chart.split_ξ (x:=8600) (Chart.clip (P:=P211) (a:=6000) (b:=6175) hcert.p211 (by decide))
    (Chart.clip (P:=P212) (a:=6000) (b:=6175) hcert.p212 (by decide))))))
  have col022 : chart.covered 10000 6175 6350 0 10000 :=
    (Chart.split_ξ (x:=5400) (Chart.split_ξ (x:=3500) (Chart.split_ξ (x:=1350) (Chart.clip (P:=P193) (a:=6175) (b:=6350) hcert.p193 (by decide))
    (Chart.split_ξ (x:=2550) (Chart.clip (P:=P194) (a:=6175) (b:=6350) hcert.p194 (by decide))
    (Chart.clip (P:=P195) (a:=6175) (b:=6350) hcert.p195 (by decide))))
    (Chart.split_ξ (x:=4250) (Chart.clip (P:=P196) (a:=6175) (b:=6350) hcert.p196 (by decide))
    (Chart.split_ξ (x:=4840) (Chart.clip (P:=P197) (a:=6175) (b:=6350) hcert.p197 (by decide))
    (Chart.clip (P:=P198) (a:=6175) (b:=6350) hcert.p198 (by decide)))))
    (Chart.split_ξ (x:=7140) (Chart.split_ξ (x:=6050) (Chart.clip (P:=P199) (a:=6175) (b:=6350) hcert.p199 (by decide))
    (Chart.split_ξ (x:=6650) (Chart.clip (P:=P200) (a:=6175) (b:=6350) hcert.p200 (by decide))
    (Chart.clip (P:=P202) (a:=6175) (b:=6350) hcert.p202 (by decide))))
    (Chart.split_ξ (x:=7800) (Chart.split_ξ (x:=7470) (Chart.clip (P:=P204) (a:=6175) (b:=6350) hcert.p204 (by decide))
    (Chart.leaf (P:=P206) hcert.p206))
    (Chart.split_ξ (x:=8600) (Chart.clip (P:=P211) (a:=6175) (b:=6350) hcert.p211 (by decide))
    (Chart.clip (P:=P212) (a:=6175) (b:=6350) hcert.p212 (by decide))))))
  have col023 : chart.covered 10000 6350 6525 0 10000 :=
    (Chart.split_ξ (x:=6050) (Chart.split_ξ (x:=3500) (Chart.split_ξ (x:=1350) (Chart.clip (P:=P193) (a:=6350) (b:=6525) hcert.p193 (by decide))
    (Chart.split_ξ (x:=2550) (Chart.clip (P:=P194) (a:=6350) (b:=6525) hcert.p194 (by decide))
    (Chart.clip (P:=P195) (a:=6350) (b:=6525) hcert.p195 (by decide))))
    (Chart.split_ξ (x:=4840) (Chart.split_ξ (x:=4250) (Chart.clip (P:=P196) (a:=6350) (b:=6525) hcert.p196 (by decide))
    (Chart.clip (P:=P197) (a:=6350) (b:=6525) hcert.p197 (by decide)))
    (Chart.split_ξ (x:=5400) (Chart.clip (P:=P198) (a:=6350) (b:=6525) hcert.p198 (by decide))
    (Chart.clip (P:=P199) (a:=6350) (b:=6525) hcert.p199 (by decide)))))
    (Chart.split_ξ (x:=7470) (Chart.split_ξ (x:=6650) (Chart.clip (P:=P201) (a:=6350) (b:=6525) hcert.p201 (by decide))
    (Chart.split_ξ (x:=7140) (Chart.clip (P:=P203) (a:=6350) (b:=6525) hcert.p203 (by decide))
    (Chart.clip (P:=P207) (a:=6350) (b:=6525) hcert.p207 (by decide))))
    (Chart.split_ξ (x:=7800) (Chart.split_ξ (x:=7635) (Chart.leaf (P:=P208) hcert.p208)
    (Chart.leaf (P:=P209) hcert.p209))
    (Chart.split_ξ (x:=8600) (Chart.clip (P:=P211) (a:=6350) (b:=6525) hcert.p211 (by decide))
    (Chart.clip (P:=P212) (a:=6350) (b:=6525) hcert.p212 (by decide))))))
  have col024 : chart.covered 10000 6525 6700 0 10000 :=
    (Chart.split_ξ (x:=5400) (Chart.split_ξ (x:=3500) (Chart.split_ξ (x:=1350) (Chart.clip (P:=P193) (a:=6525) (b:=6700) hcert.p193 (by decide))
    (Chart.split_ξ (x:=2550) (Chart.clip (P:=P194) (a:=6525) (b:=6700) hcert.p194 (by decide))
    (Chart.clip (P:=P195) (a:=6525) (b:=6700) hcert.p195 (by decide))))
    (Chart.split_ξ (x:=4250) (Chart.clip (P:=P196) (a:=6525) (b:=6700) hcert.p196 (by decide))
    (Chart.split_ξ (x:=4840) (Chart.clip (P:=P197) (a:=6525) (b:=6700) hcert.p197 (by decide))
    (Chart.clip (P:=P198) (a:=6525) (b:=6700) hcert.p198 (by decide)))))
    (Chart.split_ξ (x:=7140) (Chart.split_ξ (x:=6050) (Chart.clip (P:=P199) (a:=6525) (b:=6700) hcert.p199 (by decide))
    (Chart.split_ξ (x:=6650) (Chart.clip (P:=P201) (a:=6525) (b:=6700) hcert.p201 (by decide))
    (Chart.clip (P:=P203) (a:=6525) (b:=6700) hcert.p203 (by decide))))
    (Chart.split_ξ (x:=7800) (Chart.split_ξ (x:=7470) (Chart.clip (P:=P207) (a:=6525) (b:=6700) hcert.p207 (by decide))
    (Chart.leaf (P:=P210) hcert.p210))
    (Chart.split_ξ (x:=8600) (Chart.clip (P:=P211) (a:=6525) (b:=6700) hcert.p211 (by decide))
    (Chart.clip (P:=P212) (a:=6525) (b:=6700) hcert.p212 (by decide))))))
  have col025 : chart.covered 10000 6700 7025 0 10000 :=
    (Chart.split_ξ (x:=4840) (Chart.split_ξ (x:=2550) (Chart.split_ξ (x:=675) (Chart.clip (P:=P213) (a:=6700) (b:=7025) hcert.p213 (by decide))
    (Chart.split_ξ (x:=1350) (Chart.clip (P:=P214) (a:=6700) (b:=7025) hcert.p214 (by decide))
    (Chart.clip (P:=P215) (a:=6700) (b:=7025) hcert.p215 (by decide))))
    (Chart.split_ξ (x:=3500) (Chart.clip (P:=P216) (a:=6700) (b:=7025) hcert.p216 (by decide))
    (Chart.split_ξ (x:=4250) (Chart.leaf (P:=P217) hcert.p217)
    (Chart.leaf (P:=P219) hcert.p219))))
    (Chart.split_ξ (x:=6650) (Chart.split_ξ (x:=5400) (Chart.clip (P:=P221) (a:=6700) (b:=7025) hcert.p221 (by decide))
    (Chart.split_ξ (x:=6050) (Chart.leaf (P:=P222) hcert.p222)
    (Chart.leaf (P:=P224) hcert.p224)))
    (Chart.split_ξ (x:=7800) (Chart.split_ξ (x:=7140) (Chart.leaf (P:=P226) hcert.p226)
    (Chart.leaf (P:=P228) hcert.p228))
    (Chart.split_ξ (x:=8600) (Chart.clip (P:=P230) (a:=6700) (b:=7025) hcert.p230 (by decide))
    (Chart.clip (P:=P231) (a:=6700) (b:=7025) hcert.p231 (by decide))))))
  have col026 : chart.covered 10000 7025 7350 0 10000 :=
    (Chart.split_ξ (x:=4840) (Chart.split_ξ (x:=2550) (Chart.split_ξ (x:=675) (Chart.clip (P:=P213) (a:=7025) (b:=7350) hcert.p213 (by decide))
    (Chart.split_ξ (x:=1350) (Chart.clip (P:=P214) (a:=7025) (b:=7350) hcert.p214 (by decide))
    (Chart.clip (P:=P215) (a:=7025) (b:=7350) hcert.p215 (by decide))))
    (Chart.split_ξ (x:=3500) (Chart.clip (P:=P216) (a:=7025) (b:=7350) hcert.p216 (by decide))
    (Chart.split_ξ (x:=4250) (Chart.leaf (P:=P218) hcert.p218)
    (Chart.leaf (P:=P220) hcert.p220))))
    (Chart.split_ξ (x:=6650) (Chart.split_ξ (x:=5400) (Chart.clip (P:=P221) (a:=7025) (b:=7350) hcert.p221 (by decide))
    (Chart.split_ξ (x:=6050) (Chart.leaf (P:=P223) hcert.p223)
    (Chart.leaf (P:=P225) hcert.p225)))
    (Chart.split_ξ (x:=7800) (Chart.split_ξ (x:=7140) (Chart.leaf (P:=P227) hcert.p227)
    (Chart.leaf (P:=P229) hcert.p229))
    (Chart.split_ξ (x:=8600) (Chart.clip (P:=P230) (a:=7025) (b:=7350) hcert.p230 (by decide))
    (Chart.clip (P:=P231) (a:=7025) (b:=7350) hcert.p231 (by decide))))))
  have col027 : chart.covered 10000 7350 7625 0 10000 :=
    (Chart.split_ξ (x:=4840) (Chart.split_ξ (x:=2550) (Chart.split_ξ (x:=675) (Chart.clip (P:=P232) (a:=7350) (b:=7625) hcert.p232 (by decide))
    (Chart.split_ξ (x:=1350) (Chart.leaf (P:=P233) hcert.p233)
    (Chart.clip (P:=P235) (a:=7350) (b:=7625) hcert.p235 (by decide))))
    (Chart.split_ξ (x:=3500) (Chart.clip (P:=P236) (a:=7350) (b:=7625) hcert.p236 (by decide))
    (Chart.split_ξ (x:=4250) (Chart.clip (P:=P237) (a:=7350) (b:=7625) hcert.p237 (by decide))
    (Chart.clip (P:=P238) (a:=7350) (b:=7625) hcert.p238 (by decide)))))
    (Chart.split_ξ (x:=6650) (Chart.split_ξ (x:=5400) (Chart.clip (P:=P239) (a:=7350) (b:=7625) hcert.p239 (by decide))
    (Chart.split_ξ (x:=6050) (Chart.clip (P:=P240) (a:=7350) (b:=7625) hcert.p240 (by decide))
    (Chart.clip (P:=P241) (a:=7350) (b:=7625) hcert.p241 (by decide))))
    (Chart.split_ξ (x:=7800) (Chart.split_ξ (x:=7140) (Chart.clip (P:=P242) (a:=7350) (b:=7625) hcert.p242 (by decide))
    (Chart.clip (P:=P243) (a:=7350) (b:=7625) hcert.p243 (by decide)))
    (Chart.split_ξ (x:=8600) (Chart.clip (P:=P244) (a:=7350) (b:=7625) hcert.p244 (by decide))
    (Chart.clip (P:=P245) (a:=7350) (b:=7625) hcert.p245 (by decide))))))
  have col028 : chart.covered 10000 7625 7900 0 10000 :=
    (Chart.split_ξ (x:=4840) (Chart.split_ξ (x:=2550) (Chart.split_ξ (x:=675) (Chart.clip (P:=P232) (a:=7625) (b:=7900) hcert.p232 (by decide))
    (Chart.split_ξ (x:=1350) (Chart.leaf (P:=P234) hcert.p234)
    (Chart.clip (P:=P235) (a:=7625) (b:=7900) hcert.p235 (by decide))))
    (Chart.split_ξ (x:=3500) (Chart.clip (P:=P236) (a:=7625) (b:=7900) hcert.p236 (by decide))
    (Chart.split_ξ (x:=4250) (Chart.clip (P:=P237) (a:=7625) (b:=7900) hcert.p237 (by decide))
    (Chart.clip (P:=P238) (a:=7625) (b:=7900) hcert.p238 (by decide)))))
    (Chart.split_ξ (x:=6650) (Chart.split_ξ (x:=5400) (Chart.clip (P:=P239) (a:=7625) (b:=7900) hcert.p239 (by decide))
    (Chart.split_ξ (x:=6050) (Chart.clip (P:=P240) (a:=7625) (b:=7900) hcert.p240 (by decide))
    (Chart.clip (P:=P241) (a:=7625) (b:=7900) hcert.p241 (by decide))))
    (Chart.split_ξ (x:=7800) (Chart.split_ξ (x:=7140) (Chart.clip (P:=P242) (a:=7625) (b:=7900) hcert.p242 (by decide))
    (Chart.clip (P:=P243) (a:=7625) (b:=7900) hcert.p243 (by decide)))
    (Chart.split_ξ (x:=8600) (Chart.clip (P:=P244) (a:=7625) (b:=7900) hcert.p244 (by decide))
    (Chart.clip (P:=P245) (a:=7625) (b:=7900) hcert.p245 (by decide))))))
  have col029 : chart.covered 10000 7900 8400 0 10000 :=
    (Chart.split_ξ (x:=4840) (Chart.split_ξ (x:=2550) (Chart.split_ξ (x:=675) (Chart.leaf (P:=P246) hcert.p246)
    (Chart.split_ξ (x:=1350) (Chart.leaf (P:=P247) hcert.p247)
    (Chart.leaf (P:=P248) hcert.p248)))
    (Chart.split_ξ (x:=3500) (Chart.leaf (P:=P249) hcert.p249)
    (Chart.split_ξ (x:=4250) (Chart.leaf (P:=P250) hcert.p250)
    (Chart.leaf (P:=P251) hcert.p251))))
    (Chart.split_ξ (x:=6650) (Chart.split_ξ (x:=5400) (Chart.leaf (P:=P252) hcert.p252)
    (Chart.split_ξ (x:=6050) (Chart.leaf (P:=P253) hcert.p253)
    (Chart.leaf (P:=P254) hcert.p254)))
    (Chart.split_ξ (x:=7800) (Chart.split_ξ (x:=7140) (Chart.leaf (P:=P255) hcert.p255)
    (Chart.leaf (P:=P256) hcert.p256))
    (Chart.split_ξ (x:=8600) (Chart.leaf (P:=P257) hcert.p257)
    (Chart.leaf (P:=P258) hcert.p258)))))
  have col030 : chart.covered 10000 8400 8850 0 10000 :=
    (Chart.split_ξ (x:=5400) (Chart.split_ξ (x:=3500) (Chart.split_ξ (x:=1350) (Chart.leaf (P:=P259) hcert.p259)
    (Chart.split_ξ (x:=2550) (Chart.leaf (P:=P260) hcert.p260)
    (Chart.leaf (P:=P261) hcert.p261)))
    (Chart.split_ξ (x:=4250) (Chart.leaf (P:=P262) hcert.p262)
    (Chart.split_ξ (x:=4840) (Chart.leaf (P:=P263) hcert.p263)
    (Chart.leaf (P:=P264) hcert.p264))))
    (Chart.split_ξ (x:=7140) (Chart.split_ξ (x:=6050) (Chart.leaf (P:=P265) hcert.p265)
    (Chart.split_ξ (x:=6650) (Chart.leaf (P:=P266) hcert.p266)
    (Chart.leaf (P:=P267) hcert.p267)))
    (Chart.split_ξ (x:=7800) (Chart.leaf (P:=P268) hcert.p268)
    (Chart.split_ξ (x:=8600) (Chart.leaf (P:=P269) hcert.p269)
    (Chart.leaf (P:=P270) hcert.p270)))))
  have col031 : chart.covered 10000 8850 9240 0 10000 :=
    (Chart.split_ξ (x:=5400) (Chart.split_ξ (x:=3500) (Chart.split_ξ (x:=1350) (Chart.leaf (P:=P271) hcert.p271)
    (Chart.split_ξ (x:=2550) (Chart.leaf (P:=P272) hcert.p272)
    (Chart.leaf (P:=P273) hcert.p273)))
    (Chart.split_ξ (x:=4250) (Chart.leaf (P:=P274) hcert.p274)
    (Chart.split_ξ (x:=4840) (Chart.leaf (P:=P275) hcert.p275)
    (Chart.leaf (P:=P276) hcert.p276))))
    (Chart.split_ξ (x:=7140) (Chart.split_ξ (x:=6050) (Chart.leaf (P:=P277) hcert.p277)
    (Chart.split_ξ (x:=6650) (Chart.leaf (P:=P278) hcert.p278)
    (Chart.leaf (P:=P279) hcert.p279)))
    (Chart.split_ξ (x:=7800) (Chart.leaf (P:=P280) hcert.p280)
    (Chart.split_ξ (x:=8600) (Chart.leaf (P:=P281) hcert.p281)
    (Chart.leaf (P:=P282) hcert.p282)))))
  have col032 : chart.covered 10000 9240 9560 0 10000 :=
    (Chart.split_ξ (x:=5400) (Chart.split_ξ (x:=3500) (Chart.split_ξ (x:=1350) (Chart.leaf (P:=P283) hcert.p283)
    (Chart.split_ξ (x:=2550) (Chart.leaf (P:=P284) hcert.p284)
    (Chart.leaf (P:=P285) hcert.p285)))
    (Chart.split_ξ (x:=4250) (Chart.leaf (P:=P286) hcert.p286)
    (Chart.split_ξ (x:=4840) (Chart.leaf (P:=P287) hcert.p287)
    (Chart.leaf (P:=P288) hcert.p288))))
    (Chart.split_ξ (x:=7140) (Chart.split_ξ (x:=6050) (Chart.leaf (P:=P289) hcert.p289)
    (Chart.split_ξ (x:=6650) (Chart.leaf (P:=P290) hcert.p290)
    (Chart.leaf (P:=P291) hcert.p291)))
    (Chart.split_ξ (x:=7800) (Chart.leaf (P:=P292) hcert.p292)
    (Chart.split_ξ (x:=8600) (Chart.leaf (P:=P293) hcert.p293)
    (Chart.leaf (P:=P294) hcert.p294)))))
  have col033 : chart.covered 10000 9560 9800 0 10000 :=
    (Chart.split_ξ (x:=5400) (Chart.split_ξ (x:=3500) (Chart.split_ξ (x:=1350) (Chart.leaf (P:=P295) hcert.p295)
    (Chart.split_ξ (x:=2550) (Chart.leaf (P:=P296) hcert.p296)
    (Chart.leaf (P:=P297) hcert.p297)))
    (Chart.split_ξ (x:=4250) (Chart.leaf (P:=P298) hcert.p298)
    (Chart.split_ξ (x:=4840) (Chart.leaf (P:=P299) hcert.p299)
    (Chart.leaf (P:=P300) hcert.p300))))
    (Chart.split_ξ (x:=7140) (Chart.split_ξ (x:=6050) (Chart.leaf (P:=P301) hcert.p301)
    (Chart.split_ξ (x:=6650) (Chart.leaf (P:=P302) hcert.p302)
    (Chart.leaf (P:=P303) hcert.p303)))
    (Chart.split_ξ (x:=7800) (Chart.leaf (P:=P304) hcert.p304)
    (Chart.split_ξ (x:=8600) (Chart.leaf (P:=P305) hcert.p305)
    (Chart.leaf (P:=P306) hcert.p306)))))
  have col034 : chart.covered 10000 9800 9930 0 10000 :=
    (Chart.split_ξ (x:=5400) (Chart.split_ξ (x:=3500) (Chart.split_ξ (x:=1350) (Chart.leaf (P:=P307) hcert.p307)
    (Chart.split_ξ (x:=2550) (Chart.leaf (P:=P308) hcert.p308)
    (Chart.leaf (P:=P309) hcert.p309)))
    (Chart.split_ξ (x:=4250) (Chart.leaf (P:=P310) hcert.p310)
    (Chart.split_ξ (x:=4840) (Chart.leaf (P:=P311) hcert.p311)
    (Chart.leaf (P:=P312) hcert.p312))))
    (Chart.split_ξ (x:=7140) (Chart.split_ξ (x:=6050) (Chart.leaf (P:=P313) hcert.p313)
    (Chart.split_ξ (x:=6650) (Chart.leaf (P:=P314) hcert.p314)
    (Chart.leaf (P:=P315) hcert.p315)))
    (Chart.split_ξ (x:=7800) (Chart.leaf (P:=P316) hcert.p316)
    (Chart.split_ξ (x:=8600) (Chart.leaf (P:=P317) hcert.p317)
    (Chart.leaf (P:=P318) hcert.p318)))))
  have col035 : chart.covered 10000 9930 10000 0 10000 :=
    (Chart.split_ξ (x:=5400) (Chart.split_ξ (x:=3500) (Chart.split_ξ (x:=1350) (Chart.leaf (P:=P319) hcert.p319)
    (Chart.split_ξ (x:=2550) (Chart.leaf (P:=P320) hcert.p320)
    (Chart.leaf (P:=P321) hcert.p321)))
    (Chart.split_ξ (x:=4250) (Chart.leaf (P:=P322) hcert.p322)
    (Chart.split_ξ (x:=4840) (Chart.leaf (P:=P323) hcert.p323)
    (Chart.leaf (P:=P324) hcert.p324))))
    (Chart.split_ξ (x:=7140) (Chart.split_ξ (x:=6050) (Chart.leaf (P:=P325) hcert.p325)
    (Chart.split_ξ (x:=6650) (Chart.leaf (P:=P326) hcert.p326)
    (Chart.leaf (P:=P327) hcert.p327)))
    (Chart.split_ξ (x:=7800) (Chart.leaf (P:=P328) hcert.p328)
    (Chart.split_ξ (x:=8600) (Chart.leaf (P:=P329) hcert.p329)
    (Chart.leaf (P:=P330) hcert.p330)))))
  have all_boxes : chart.covered 10000 0 10000 0 10000 :=
    (Chart.split_u (x:=5250) (Chart.split_u (x:=3250) (Chart.split_u (x:=1040) (Chart.split_u (x:=340) (Chart.split_u (x:=140) col000
    col001)
    (Chart.split_u (x:=640) col002
    col003))
    (Chart.split_u (x:=2100) (Chart.split_u (x:=1500) col004
    col005)
    (Chart.split_u (x:=2475) col006
    (Chart.split_u (x:=2850) col007
    col008))))
    (Chart.split_u (x:=4250) (Chart.split_u (x:=3650) (Chart.split_u (x:=3450) col009
    col010)
    (Chart.split_u (x:=4050) col011
    col012))
    (Chart.split_u (x:=4650) (Chart.split_u (x:=4450) col013
    col014)
    (Chart.split_u (x:=4850) col015
    (Chart.split_u (x:=5050) col016
    col017)))))
    (Chart.split_u (x:=7350) (Chart.split_u (x:=6175) (Chart.split_u (x:=5625) (Chart.split_u (x:=5437) col018
    col019)
    (Chart.split_u (x:=6000) col020
    col021))
    (Chart.split_u (x:=6525) (Chart.split_u (x:=6350) col022
    col023)
    (Chart.split_u (x:=6700) col024
    (Chart.split_u (x:=7025) col025
    col026))))
    (Chart.split_u (x:=8850) (Chart.split_u (x:=7900) (Chart.split_u (x:=7625) col027
    col028)
    (Chart.split_u (x:=8400) col029
    col030))
    (Chart.split_u (x:=9560) (Chart.split_u (x:=9240) col031
    col032)
    (Chart.split_u (x:=9800) col033
    (Chart.split_u (x:=9930) col034
    col035))))))
  exact Chart.finish all_boxes (by decide)

end Spencer.Empirical.A269673
