; ============================================================================
; Function: sub_FFF54111
; Address:  0xFFF54111 - 0xFFF544D3 (size=962 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5B33F (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5C9FF (sub_FFF5C7D2) [Code_Near_Call]
; Callees (11):
;   -> 0xFFF7BAA9 (sub_FFF7BAA9) [Code_Near_Call]
;   -> 0xFFF7B834 (sub_FFF7B834) [Code_Near_Call]
;   -> 0xFFF7BBF0 (sub_FFF7BBF0) [Code_Near_Call]
;   -> 0xFFF7B83B (sub_FFF7B83B) [Code_Near_Call]
;   -> 0xFFF7BD59 (sub_FFF7BD59) [Code_Near_Call]
;   -> 0xFFF7B729 (sub_FFF7B729) [Code_Near_Call]
;   -> 0xFFF7B389 (sub_FFF7B389) [Code_Near_Call]
;   -> 0xFFF7B4D3 (sub_FFF7B4D3) [Code_Near_Call]
;   -> 0xFFF7ADB7 (sub_FFF7ADB7) [Code_Near_Call]
;   -> 0xFFF7AFB4 (sub_FFF7AFB4) [Code_Near_Call]
;   -> 0xFFF7BB78 (sub_FFF7BB78) [Code_Near_Call]
; ============================================================================

sub_FFF54111:
  ; XREF IN: 0xFFF5B33F(Code_Near_Call), 0xFFF5C9FF(Code_Near_Call)
  FFF54111  6E6D              pushm   r6-r13
  FFF54113  720074FF          add     #-8Ch, sp, sp
  FFF54117  E42020            mov.l   [r2], 8Ch+var_C[sp]
  FFF5411A  ED3D01            mov.l   4[r3], r13
  FFF5411D  EF46              mov.l   r4, r6
  FFF5411F  EF1B              mov.l   r1, r11
  FFF54121  A829              mov.l   4[r2], r1
  FFF54123  EC34              mov.l   [r3], r4
  FFF54125  ED2A02            mov.l   8[r2], r10
  FFF54128  ED2903            mov.l   0Ch[r2], r9
  FFF5412B  ED0220            mov.l   8Ch+var_C[sp], r2
  FFF5412E  EF3C              mov.l   r3, r12
  FFF54130  ED3802            mov.l   8[r3], r8
  FFF54133  A8BF              mov.l   0Ch[r3], r7
  FFF54135  EFD3              mov.l   r13, r3
  FFF54137  E70121            mov.l   r1, 8Ch+var_8[sp]
  FFF5413A  E70422            mov.l   r4, 8Ch+var_4[sp]
  FFF5413D  056C7902          bsr.a   sub_FFF7BAA9  ; XREF OUT: 0xFFF7BAA9:sub_FFF7BAA9
  FFF54141  6101              cmp     #0, r1
  FFF54143  2026              beq.b   loc_FFF54169  ; XREF OUT: 0xFFF54169:loc_FFF54169
  FFF54145  EFA2              mov.l   r10, r2
  FFF54147  EF91              mov.l   r9, r1
  FFF54149  EF84              mov.l   r8, r4
  FFF5414B  EF73              mov.l   r7, r3
  FFF5414D  055C7902          bsr.a   sub_FFF7BAA9  ; XREF OUT: 0xFFF7BAA9:sub_FFF7BAA9
  FFF54151  6101              cmp     #0, r1
  FFF54153  2016              beq.b   loc_FFF54169  ; XREF OUT: 0xFFF54169:loc_FFF54169
  FFF54155  6605              mov.l   #0, r5
  FFF54157  E3B5              mov.l   r5, [r11]
  FFF54159  E7B501            mov.l   r5, 4[r11]
  FFF5415C  F9B2020000F0BF    mov.l   #-40100000h, 8[r11]
  FFF54163  E7B503            mov.l   r5, 0Ch[r11]
  FFF54166  3F6D2B            rtsd    #0ACh, r6-r13
loc_FFF54169:
  ; XREF IN: 0xFFF54143(Code_Near_Jump), 0xFFF54153(Code_Near_Jump)
  FFF54169  6126              cmp     #2, r6
  FFF5416B  17                beq.s   loc_FFF54172  ; XREF OUT: 0xFFF54172:loc_FFF54172
  FFF5416C  6116              cmp     #1, r6
  FFF5416E  202F              beq.b   loc_FFF5419D  ; XREF OUT: 0xFFF5419D:loc_FFF5419D
  FFF54170  2E58              bra.b   loc_FFF541C8  ; XREF OUT: 0xFFF541C8:loc_FFF541C8
loc_FFF54172:
  ; XREF IN: 0xFFF5416B(Code_Near_Jump)
  FFF54172  F80267F6AE40      mov.l   #40AEF667h, 8Ch+var_8C[sp]
  FFF54178  F9020196438B6C    mov.l   #6C8B4396h, 8Ch+var_88[sp]
  FFF5417F  F90202D3DBAE40    mov.l   #40AEDBD3h, 8Ch+var_84[sp]
  FFF54186  F9020317D9CEF7    mov.l   #-83126E9h, 8Ch+var_80[sp]
  FFF5418D  F902041EE9AE40    mov.l   #40AEE91Eh, 8Ch+var_7C[sp]
  FFF54194  F90205EE7C3F35    mov.l   #353F7CEEh, 8Ch+var_78[sp]
  FFF5419B  2E56              bra.b   loc_FFF541F1  ; XREF OUT: 0xFFF541F1:loc_FFF541F1
loc_FFF5419D:
  ; XREF IN: 0xFFF5416E(Code_Near_Jump)
  FFF5419D  F802D7E7AA40      mov.l   #40AAE7D7h, 8Ch+var_8C[sp]
  FFF541A3  F90201A4703D0A    mov.l   #0A3D70A4h, 8Ch+var_88[sp]
  FFF541AA  F90202BED0AA40    mov.l   #40AAD0BEh, 8Ch+var_84[sp]
  FFF541B1  F90203D122DBF9    mov.l   #-624DD2Fh, 8Ch+var_80[sp]
  FFF541B8  F902044BDCAA40    mov.l   #40AADC4Bh, 8Ch+var_7C[sp]
  FFF541BF  F9020506819543    mov.l   #43958106h, 8Ch+var_78[sp]
  FFF541C6  2E2B              bra.b   loc_FFF541F1  ; XREF OUT: 0xFFF541F1:loc_FFF541F1
loc_FFF541C8:
  ; XREF IN: 0xFFF54170(Code_Near_Jump)
  FFF541C8  F80223EAB840      mov.l   #40B8EA23h, 8Ch+var_8C[sp]
  FFF541CE  F90201713D0AD7    mov.l   #-28F5C28Fh, 8Ch+var_88[sp]
  FFF541D5  F90202C1D4B840    mov.l   #40B8D4C1h, 8Ch+var_84[sp]
  FFF541DC  F902037B14AE47    mov.l   #47AE147Bh, 8Ch+var_80[sp]
  FFF541E3  F9020472DFB840    mov.l   #40B8DF72h, 8Ch+var_7C[sp]
  FFF541EA  F902059CC420B0    mov.l   #-4FDF3B64h, 8Ch+var_78[sp]
loc_FFF541F1:
  ; XREF IN: 0xFFF5419B(Code_Near_Jump), 0xFFF541C6(Code_Near_Jump)
  FFF541F1  EFA2              mov.l   r10, r2
  FFF541F3  EF91              mov.l   r9, r1
  FFF541F5  EF84              mov.l   r8, r4
  FFF541F7  EF73              mov.l   r7, r3
  FFF541F9  053B7602          bsr.a   sub_FFF7B834  ; XREF OUT: 0xFFF7B834:sub_FFF7B834
  FFF541FD  A182              mov.l   r2, 8Ch+var_74[sp]
  FFF541FF  A189              mov.l   r1, 8Ch+var_70[sp]
  FFF54201  EF24              mov.l   r2, r4
  FFF54203  EF13              mov.l   r1, r3
  FFF54205  6601              mov.l   #0, r1
  FFF54207  FB220018C540      mov.l   #40C51800h, r2
  FFF5420D  05E37902          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF54211  6101              cmp     #0, r1
  FFF54213  2016              beq.b   loc_FFF54229  ; XREF OUT: 0xFFF54229:loc_FFF54229
  FFF54215  A982              mov.l   8Ch+var_74[sp], r2
  FFF54217  A989              mov.l   8Ch+var_70[sp], r1
  FFF54219  6603              mov.l   #0, r3
  FFF5421B  FB420018D5C0      mov.l   #-3F2AE800h, r4
  FFF54221  051A7602          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF54225  A182              mov.l   r2, 8Ch+var_74[sp]
  FFF54227  A189              mov.l   r1, 8Ch+var_70[sp]
loc_FFF54229:
  ; XREF IN: 0xFFF54213(Code_Near_Jump)
  FFF54229  A982              mov.l   8Ch+var_74[sp], r2
  FFF5422B  A989              mov.l   8Ch+var_70[sp], r1
  FFF5422D  6603              mov.l   #0, r3
  FFF5422F  FB420018C5C0      mov.l   #-3F3AE800h, r4
  FFF54235  05BB7902          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF54239  6101              cmp     #0, r1
  FFF5423B  2016              beq.b   loc_FFF54251  ; XREF OUT: 0xFFF54251:loc_FFF54251
  FFF5423D  A982              mov.l   8Ch+var_74[sp], r2
  FFF5423F  A989              mov.l   8Ch+var_70[sp], r1
  FFF54241  6603              mov.l   #0, r3
  FFF54243  FB420018D540      mov.l   #40D51800h, r4
  FFF54249  05F27502          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF5424D  A182              mov.l   r2, 8Ch+var_74[sp]
  FFF5424F  A189              mov.l   r1, 8Ch+var_70[sp]
loc_FFF54251:
  ; XREF IN: 0xFFF5423B(Code_Near_Jump)
  FFF54251  ED0222            mov.l   8Ch+var_4[sp], r2
  FFF54254  FB3250455254      mov.l   #54524550h, r3
  FFF5425A  FB42FB210940      mov.l   #400921FBh, r4
  FFF54260  EFD1              mov.l   r13, r1
  FFF54262  05F77A02          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF54266  6603              mov.l   #0, r3
  FFF54268  FB420018C540      mov.l   #40C51800h, r4
  FFF5426E  05BB7402          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF54272  A202              mov.l   r2, 8Ch+var_6C[sp]
  FFF54274  A209              mov.l   r1, 8Ch+var_68[sp]
  FFF54276  ED0220            mov.l   8Ch+var_C[sp], r2
  FFF54279  ED0121            mov.l   8Ch+var_8[sp], r1
  FFF5427C  FB3250455254      mov.l   #54524550h, r3
  FFF54282  FB42FB210940      mov.l   #400921FBh, r4
  FFF54288  05D17A02          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF5428C  6603              mov.l   #0, r3
  FFF5428E  FB420018C540      mov.l   #40C51800h, r4
  FFF54294  05957402          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF54298  A282              mov.l   r2, 8Ch+var_64[sp]
  FFF5429A  A289              mov.l   r1, 8Ch+var_60[sp]
  FFF5429C  A982              mov.l   8Ch+var_74[sp], r2
  FFF5429E  A989              mov.l   8Ch+var_70[sp], r1
  FFF542A0  FB3250455254      mov.l   #54524550h, r3
  FFF542A6  FB42FB210940      mov.l   #400921FBh, r4
  FFF542AC  05AD7A02          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF542B0  6603              mov.l   #0, r3
  FFF542B2  FB420018C540      mov.l   #40C51800h, r4
  FFF542B8  05717402          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF542BC  A182              mov.l   r2, 8Ch+var_74[sp]
  FFF542BE  A189              mov.l   r1, 8Ch+var_70[sp]
  FFF542C0  AA02              mov.l   8Ch+var_6C[sp], r2
  FFF542C2  AA09              mov.l   8Ch+var_68[sp], r1
  FFF542C4  05C57002          bsr.a   sub_FFF7B389  ; XREF OUT: 0xFFF7B389:sub_FFF7B389
  FFF542C8  A302              mov.l   r2, 8Ch+var_5C[sp]
  FFF542CA  A309              mov.l   r1, 8Ch+var_58[sp]
  FFF542CC  AA02              mov.l   8Ch+var_6C[sp], r2
  FFF542CE  AA09              mov.l   8Ch+var_68[sp], r1
  FFF542D0  05037202          bsr.a   sub_FFF7B4D3  ; XREF OUT: 0xFFF7B4D3:sub_FFF7B4D3
  FFF542D4  A382              mov.l   r2, 8Ch+var_54[sp]
  FFF542D6  A389              mov.l   r1, 8Ch+var_50[sp]
  FFF542D8  AA82              mov.l   8Ch+var_64[sp], r2
  FFF542DA  AA89              mov.l   8Ch+var_60[sp], r1
  FFF542DC  05AD7002          bsr.a   sub_FFF7B389  ; XREF OUT: 0xFFF7B389:sub_FFF7B389
  FFF542E0  A402              mov.l   r2, 8Ch+var_4C[sp]
  FFF542E2  A409              mov.l   r1, 8Ch+var_48[sp]
  FFF542E4  AA82              mov.l   8Ch+var_64[sp], r2
  FFF542E6  AA89              mov.l   8Ch+var_60[sp], r1
  FFF542E8  05EB7102          bsr.a   sub_FFF7B4D3  ; XREF OUT: 0xFFF7B4D3:sub_FFF7B4D3
  FFF542EC  A482              mov.l   r2, 8Ch+var_44[sp]
  FFF542EE  A489              mov.l   r1, 8Ch+var_40[sp]
  FFF542F0  A982              mov.l   8Ch+var_74[sp], r2
  FFF542F2  A989              mov.l   8Ch+var_70[sp], r1
  FFF542F4  05957002          bsr.a   sub_FFF7B389  ; XREF OUT: 0xFFF7B389:sub_FFF7B389
  FFF542F8  A502              mov.l   r2, 8Ch+var_3C[sp]
  FFF542FA  A509              mov.l   r1, 8Ch+var_38[sp]
  FFF542FC  AB82              mov.l   8Ch+var_54[sp], r2
  FFF542FE  AB89              mov.l   8Ch+var_50[sp], r1
  FFF54300  AC84              mov.l   8Ch+var_44[sp], r4
  FFF54302  AC8B              mov.l   8Ch+var_40[sp], r3
  FFF54304  05557A02          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF54308  EF17              mov.l   r1, r7
  FFF5430A  EF26              mov.l   r2, r6
  FFF5430C  AB02              mov.l   8Ch+var_5C[sp], r2
  FFF5430E  AB09              mov.l   8Ch+var_58[sp], r1
  FFF54310  AC04              mov.l   8Ch+var_4C[sp], r4
  FFF54312  AC0B              mov.l   8Ch+var_48[sp], r3
  FFF54314  05457A02          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF54318  AD04              mov.l   8Ch+var_3C[sp], r4
  FFF5431A  AD0B              mov.l   8Ch+var_38[sp], r3
  FFF5431C  053D7A02          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF54320  EF13              mov.l   r1, r3
  FFF54322  EF24              mov.l   r2, r4
  FFF54324  EF62              mov.l   r6, r2
  FFF54326  EF71              mov.l   r7, r1
  FFF54328  05137502          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF5432C  058B6A02          bsr.a   sub_FFF7ADB7  ; XREF OUT: 0xFFF7ADB7:sub_FFF7ADB7
  FFF54330  ECC7              mov.l   [r12], r7
  FFF54332  EDC601            mov.l   4[r12], r6
  FFF54335  A582              mov.l   r2, 8Ch+var_34[sp]
  FFF54337  A589              mov.l   r1, 8Ch+var_30[sp]
  FFF54339  6601              mov.l   #0, r1
  FFF5433B  FB22001895C0      mov.l   #-3F6AE800h, r2
  FFF54341  EF74              mov.l   r7, r4
  FFF54343  EF63              mov.l   r6, r3
  FFF54345  05AB7802          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF54349  6101              cmp     #0, r1
  FFF5434B  201E              beq.b   loc_FFF54369  ; XREF OUT: 0xFFF54369:loc_FFF54369
  FFF5434D  6603              mov.l   #0, r3
  FFF5434F  FB4200189540      mov.l   #40951800h, r4
  FFF54355  EF72              mov.l   r7, r2
  FFF54357  EF61              mov.l   r6, r1
  FFF54359  05977802          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF5435D  6101              cmp     #0, r1
  FFF5435F  12                beq.s   loc_FFF54369  ; XREF OUT: 0xFFF54369:loc_FFF54369
  FFF54360  E40018            mov.l   8Ch+var_8C[sp], 8Ch+var_2C[sp]
  FFF54363  E5000119          mov.l   8Ch+var_88[sp], 8Ch+var_28[sp]
  FFF54367  2E3A              bra.b   loc_FFF543A1  ; XREF OUT: 0xFFF543A1:loc_FFF543A1
loc_FFF54369:
  ; XREF IN: 0xFFF5434B(Code_Near_Jump), 0xFFF5435F(Code_Near_Jump)
  FFF54369  6603              mov.l   #0, r3
  FFF5436B  FB4200A4AFC0      mov.l   #-3F505C00h, r4
  FFF54371  EF72              mov.l   r7, r2
  FFF54373  EF61              mov.l   r6, r1
  FFF54375  057B7802          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF54379  6101              cmp     #0, r1
  FFF5437B  211E              bne.b   loc_FFF54399  ; XREF OUT: 0xFFF54399:loc_FFF54399
  FFF5437D  6601              mov.l   #0, r1
  FFF5437F  FB2200A4AF40      mov.l   #40AFA400h, r2
  FFF54385  EF74              mov.l   r7, r4
  FFF54387  EF63              mov.l   r6, r3
  FFF54389  05677802          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF5438D  6101              cmp     #0, r1
  FFF5438F  1A                bne.s   loc_FFF54399  ; XREF OUT: 0xFFF54399:loc_FFF54399
  FFF54390  E5000418          mov.l   8Ch+var_7C[sp], 8Ch+var_2C[sp]
  FFF54394  E5000519          mov.l   8Ch+var_78[sp], 8Ch+var_28[sp]
  FFF54398  09                bra.s   loc_FFF543A1  ; XREF OUT: 0xFFF543A1:loc_FFF543A1
loc_FFF54399:
  ; XREF IN: 0xFFF5437B(Code_Near_Jump), 0xFFF5438F(Code_Near_Jump)
  FFF54399  E5000218          mov.l   8Ch+var_84[sp], 8Ch+var_2C[sp]
  FFF5439D  E5000319          mov.l   8Ch+var_80[sp], 8Ch+var_28[sp]
loc_FFF543A1:
  ; XREF IN: 0xFFF54367(Code_Near_Jump), 0xFFF54398(Code_Near_Jump)
  FFF543A1  AE02              mov.l   8Ch+var_2C[sp], r2
  FFF543A3  AE09              mov.l   8Ch+var_28[sp], r1
  FFF543A5  AD84              mov.l   8Ch+var_34[sp], r4
  FFF543A7  AD8B              mov.l   8Ch+var_30[sp], r3
  FFF543A9  05B07902          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF543AD  E3B2              mov.l   r2, [r11]
  FFF543AF  E7B101            mov.l   r1, 4[r11]
  FFF543B2  A982              mov.l   8Ch+var_74[sp], r2
  FFF543B4  A989              mov.l   8Ch+var_70[sp], r1
  FFF543B6  051D7102          bsr.a   sub_FFF7B4D3  ; XREF OUT: 0xFFF7B4D3:sub_FFF7B4D3
  FFF543BA  A682              mov.l   r2, 8Ch+var_24[sp]
  FFF543BC  A689              mov.l   r1, 8Ch+var_20[sp]
  FFF543BE  AC02              mov.l   8Ch+var_4C[sp], r2
  FFF543C0  AC09              mov.l   8Ch+var_48[sp], r1
  FFF543C2  AE84              mov.l   8Ch+var_24[sp], r4
  FFF543C4  AE8B              mov.l   8Ch+var_20[sp], r3
  FFF543C6  05937902          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF543CA  A702              mov.l   r2, 8Ch+var_1C[sp]
  FFF543CC  A709              mov.l   r1, 8Ch+var_18[sp]
  FFF543CE  AB02              mov.l   8Ch+var_5C[sp], r2
  FFF543D0  AB09              mov.l   8Ch+var_58[sp], r1
  FFF543D2  AC84              mov.l   8Ch+var_44[sp], r4
  FFF543D4  AC8B              mov.l   8Ch+var_40[sp], r3
  FFF543D6  05837902          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF543DA  EF17              mov.l   r1, r7
  FFF543DC  EF26              mov.l   r2, r6
  FFF543DE  AB82              mov.l   8Ch+var_54[sp], r2
  FFF543E0  AB89              mov.l   8Ch+var_50[sp], r1
  FFF543E2  AC04              mov.l   8Ch+var_4C[sp], r4
  FFF543E4  AC0B              mov.l   8Ch+var_48[sp], r3
  FFF543E6  05737902          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF543EA  AD04              mov.l   8Ch+var_3C[sp], r4
  FFF543EC  AD0B              mov.l   8Ch+var_38[sp], r3
  FFF543EE  056B7902          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF543F2  EF13              mov.l   r1, r3
  FFF543F4  EF24              mov.l   r2, r4
  FFF543F6  EF62              mov.l   r6, r2
  FFF543F8  EF71              mov.l   r7, r1
  FFF543FA  053A7402          bsr.a   sub_FFF7B834  ; XREF OUT: 0xFFF7B834:sub_FFF7B834
  FFF543FE  A789              mov.l   r1, 8Ch+var_10[sp]
  FFF54400  EF13              mov.l   r1, r3
  FFF54402  6601              mov.l   #0, r1
  FFF54404  A782              mov.l   r2, 8Ch+var_14[sp]
  FFF54406  EF24              mov.l   r2, r4
  FFF54408  EF12              mov.l   r1, r2
  FFF5440A  059F7602          bsr.a   sub_FFF7BAA9  ; XREF OUT: 0xFFF7BAA9:sub_FFF7BAA9
  FFF5440E  6101              cmp     #0, r1
  FFF54410  2026              beq.b   locret_FFF54436  ; XREF OUT: 0xFFF54436:locret_FFF54436
  FFF54412  AF02              mov.l   8Ch+var_1C[sp], r2
  FFF54414  AF09              mov.l   8Ch+var_18[sp], r1
  FFF54416  6603              mov.l   #0, r3
  FFF54418  EF34              mov.l   r3, r4
  FFF5441A  05D67702          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF5441E  6101              cmp     #0, r1
  FFF54420  11                beq.s   loc_FFF54429  ; XREF OUT: 0xFFF54429:loc_FFF54429
  FFF54421  F9B202008056C0    mov.l   #-3FA98000h, 8[r11]
  FFF54428  08                bra.s   loc_FFF54430  ; XREF OUT: 0xFFF54430:loc_FFF54430
loc_FFF54429:
  ; XREF IN: 0xFFF54420(Code_Near_Jump)
  FFF54429  F9B20200805640    mov.l   #40568000h, 8[r11]
loc_FFF54430:
  ; XREF IN: 0xFFF54428(Code_Near_Jump)
  FFF54430  F9B60300          mov.l   #0, 0Ch[r11]
  FFF54434  2E34              bra.b   locret_FFF54468  ; XREF OUT: 0xFFF54468:locret_FFF54468
locret_FFF54436:
  ; XREF IN: 0xFFF54410(Code_Near_Jump)
  FFF54436  AF02              mov.l   8Ch+var_1C[sp], r2
  FFF54438  AF09              mov.l   8Ch+var_18[sp], r1
  FFF5443A  AF84              mov.l   8Ch+var_14[sp], r4
  FFF5443C  AF8B              mov.l   8Ch+var_10[sp], r3
  FFF5443E  05EB7202          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF54442  05726B02          bsr.a   sub_FFF7AFB4  ; XREF OUT: 0xFFF7AFB4:sub_FFF7AFB4
  FFF54446  6603              mov.l   #0, r3
  FFF54448  FB4200806640      mov.l   #40668000h, r4
  FFF5444E  050B7902          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF54452  FB3250455254      mov.l   #54524550h, r3
  FFF54458  FB42FB210940      mov.l   #400921FBh, r4
  FFF5445E  05CB7202          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF54462  E7B202            mov.l   r2, 8[r11]
  FFF54465  E7B103            mov.l   r1, 0Ch[r11]
locret_FFF54468:
  ; XREF IN: 0xFFF54434(Code_Near_Jump)
  FFF54468  AF82              mov.l   8Ch+var_14[sp], r2
  FFF5446A  AF89              mov.l   8Ch+var_10[sp], r1
  FFF5446C  6603              mov.l   #0, r3
  FFF5446E  EF34              mov.l   r3, r4
  FFF54470  EDB702            mov.l   8[r11], r7
  FFF54473  EDB603            mov.l   0Ch[r11], r6
  FFF54476  057A7702          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF5447A  6101              cmp     #0, r1
  FFF5447C  200C              beq.b   locret_FFF54488  ; XREF OUT: 0xFFF54488:locret_FFF54488
  FFF5447E  6603              mov.l   #0, r3
  FFF54480  FB4200806640      mov.l   #40668000h, r4
  FFF54486  2E1A              bra.b   loc_FFF544A0  ; XREF OUT: 0xFFF544A0:loc_FFF544A0
locret_FFF54488:
  ; XREF IN: 0xFFF5447C(Code_Near_Jump)
  FFF54488  AF02              mov.l   8Ch+var_1C[sp], r2
  FFF5448A  AF09              mov.l   8Ch+var_18[sp], r1
  FFF5448C  6603              mov.l   #0, r3
  FFF5448E  EF34              mov.l   r3, r4
  FFF54490  05607702          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF54494  6101              cmp     #0, r1
  FFF54496  201B              beq.b   loc_FFF544B1  ; XREF OUT: 0xFFF544B1:loc_FFF544B1
  FFF54498  6603              mov.l   #0, r3
  FFF5449A  FB4200807640      mov.l   #40768000h, r4
loc_FFF544A0:
  ; XREF IN: 0xFFF54486(Code_Near_Jump)
  FFF544A0  EF72              mov.l   r7, r2
  FFF544A2  EF61              mov.l   r6, r1
  FFF544A4  05977302          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF544A8  E7B202            mov.l   r2, 8[r11]
  FFF544AB  E7B103            mov.l   r1, 0Ch[r11]
  FFF544AE  3F6D2B            rtsd    #0ACh, r6-r13
loc_FFF544B1:
  ; XREF IN: 0xFFF54496(Code_Near_Jump)
  FFF544B1  FB1233333333      mov.l   #33333333h, r1
  FFF544B7  FB22337F7640      mov.l   #40767F33h, r2
  FFF544BD  EF74              mov.l   r7, r4
  FFF544BF  EF63              mov.l   r6, r3
  FFF544C1  05B77602          bsr.a   sub_FFF7BB78  ; XREF OUT: 0xFFF7BB78:sub_FFF7BB78
  FFF544C5  6101              cmp     #0, r1
  FFF544C7  11                beq.s   loc_FFF544D0  ; XREF OUT: 0xFFF544D0:loc_FFF544D0
  FFF544C8  F9B60200          mov.l   #0, 8[r11]
  FFF544CC  F9B60300          mov.l   #0, 0Ch[r11]
loc_FFF544D0:
  ; XREF IN: 0xFFF544C7(Code_Near_Jump)
  FFF544D0  3F6D2B            rtsd    #0ACh, r6-r13
