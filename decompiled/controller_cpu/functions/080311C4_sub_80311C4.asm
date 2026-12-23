; ============================================================================
; Function: sub_80311C4
; Address:  0x080311C4 - 0x080313FC (size=568 bytes, chunks=1)
; Callers (1):
;   <- 0x080643BE (sub_80643B8) [Code_Near_Call]
; Callees (7):
;   -> 0x0803310C (sub_803310C) [Code_Near_Call]
;   -> 0x08001E54 (sub_8001E54) [Code_Near_Call]
;   -> 0x08001E1E (sub_8001E1E) [Code_Near_Call]
;   -> 0x08001D58 (sub_8001D54) [Code_Near_Call]
;   -> 0x08001E58 (sub_8001E58) [Code_Near_Call]
;   -> 0x08001E3E (sub_8001E3E) [Code_Near_Call]
;   -> 0x080313FC (sub_80313FC) [Code_Near_Call]
; ============================================================================

sub_80311C4:
  ; XREF IN: 0x080643BE(Code_Near_Call)
  080311C4  70B5              PUSH    {R4-R6,LR}
  080311C6  84B0              SUB     SP, SP, #0x10
  080311C8  4FF44861          MOV.W   R1, #0xC80
  080311CC  E348              LDR     R0, =unk_20000008  ; XREF OUT: 0x0803155C:off_803155C, 0x20000008:unk_20000008
  080311CE  01F09DFF          BL      sub_803310C  ; XREF OUT: 0x0803310C:sub_803310C
  080311D2  E348              LDR     R0, =byte_20001FAE  ; XREF OUT: 0x08031560:off_8031560, 0x20001FAE:byte_20001FAE
  080311D4  FF21              MOVS    R1, #0xFF
  080311D6  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001FAE:byte_20001FAE
  080311D8  E24C              LDR     R4, =GPIOD_CRL  ; XREF OUT: 0x08031564:off_8031564, 0x40011400:GPIOD_CRL
  080311DA  2021              MOVS    R1, #0x20 ; ' '
  080311DC  2046              MOV     R0, R4
  080311DE  D0F739FE          BL      sub_8001E54  ; XREF OUT: 0x08001E54:sub_8001E54
  080311E2  1420              MOVS    R0, #0x14
loc_80311E4:
  ; XREF IN: 0x080311FE(Code_Near_Jump)
  080311E4  0021              MOVS    R1, #0
  080311E6  02E0              B       loc_80311EE  ; XREF OUT: 0x080311EE:loc_80311EE
loc_80311E8:
  ; XREF IN: 0x080311FA(Code_Near_Jump)
  080311E8  BDF80410          LDRH.W  R1, [SP,#0x20+var_1C]
  080311EC  491C              ADDS    R1, R1, #1
loc_80311EE:
  ; XREF IN: 0x080311E6(Code_Near_Jump)
  080311EE  ADF80410          STRH.W  R1, [SP,#0x20+var_1C]
  080311F2  BDF80410          LDRH.W  R1, [SP,#0x20+var_1C]
  080311F6  B1F5FA6F          CMP.W   R1, #0x7D0
  080311FA  F5D3              BCC     loc_80311E8  ; XREF OUT: 0x080311E8:loc_80311E8
  080311FC  401E              SUBS    R0, R0, #1
  080311FE  F1D1              BNE     loc_80311E4  ; XREF OUT: 0x080311E4:loc_80311E4
  08031200  D94D              LDR     R5, =word_20001FAA  ; XREF OUT: 0x08031568:off_8031568, 0x20001FAA:word_20001FAA
  08031202  0020              MOVS    R0, #0
  08031204  2880              STRH    R0, [R5]  ; XREF OUT: 0x20001FAA:word_20001FAA
  08031206  4FF47F46          MOV.W   R6, #0xFF00
loc_803120A:
  ; XREF IN: 0x0803126E(Code_Near_Jump)
  0803120A  00A8              ADD     R0, SP, #0x20+var_20
  0803120C  D0F707FE          BL      sub_8001E1E  ; XREF OUT: 0x08001E1E:sub_8001E1E
  08031210  ADF80060          STRH.W  R6, [SP,#0x20+var_20]
  08031214  00A9              ADD     R1, SP, #0x20+var_20
  08031216  2046              MOV     R0, R4
  08031218  D0F79EFD          BL      loc_8001D58  ; XREF OUT: 0x08001D58:loc_8001D58
  0803121C  0821              MOVS    R1, #8
  0803121E  2046              MOV     R0, R4
  08031220  D0F718FE          BL      sub_8001E54  ; XREF OUT: 0x08001E54:sub_8001E54
  08031224  1021              MOVS    R1, #0x10
  08031226  2046              MOV     R0, R4
  08031228  D0F716FE          BL      sub_8001E58  ; XREF OUT: 0x08001E58:sub_8001E58
  0803122C  8021              MOVS    R1, #0x80
  0803122E  2046              MOV     R0, R4
  08031230  D0F712FE          BL      sub_8001E58  ; XREF OUT: 0x08001E58:sub_8001E58
  08031234  8021              MOVS    R1, #0x80
  08031236  2046              MOV     R0, R4
  08031238  D0F70CFE          BL      sub_8001E54  ; XREF OUT: 0x08001E54:sub_8001E54
  0803123C  2046              MOV     R0, R4
  0803123E  D0F7FEFD          BL      sub_8001E3E  ; XREF OUT: 0x08001E3E:sub_8001E3E
  08031242  ADF80800          STRH.W  R0, [SP,#0x20+var_18]
  08031246  0821              MOVS    R1, #8
  08031248  2046              MOV     R0, R4
  0803124A  D0F705FE          BL      sub_8001E58  ; XREF OUT: 0x08001E58:sub_8001E58
  0803124E  1020              MOVS    R0, #0x10
  08031250  8DF80300          STRB.W  R0, [SP,#0x20+var_1D]
  08031254  0320              MOVS    R0, #3
  08031256  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  0803125A  00A9              ADD     R1, SP, #0x20+var_20
  0803125C  2046              MOV     R0, R4
  0803125E  D0F77BFD          BL      loc_8001D58  ; XREF OUT: 0x08001D58:loc_8001D58
  08031262  9DF80900          LDRB.W  R0, [SP,#0x20+var_18+1]
  08031266  0006              LSLS    R0, R0, #0x18
  08031268  02D5              BPL     loc_8031270  ; XREF OUT: 0x08031270:loc_8031270
  0803126A  2888              LDRH    R0, [R5]  ; XREF OUT: 0x20001FAA:word_20001FAA
  0803126C  FA28              CMP     R0, #0xFA
  0803126E  CCD3              BCC     loc_803120A  ; XREF OUT: 0x0803120A:loc_803120A
loc_8031270:
  ; XREF IN: 0x08031268(Code_Near_Jump)
  08031270  0821              MOVS    R1, #8
  08031272  2046              MOV     R0, R4
  08031274  D0F7EEFD          BL      sub_8001E54  ; XREF OUT: 0x08001E54:sub_8001E54
  08031278  1020              MOVS    R0, #0x10
  0803127A  6061              STR     R0, [R4,#(dword_40011414 - 0x40011400)]  ; XREF OUT: 0x40011414:dword_40011414
  0803127C  4020              MOVS    R0, #0x40 ; '@'
  0803127E  6061              STR     R0, [R4,#(dword_40011414 - 0x40011400)]  ; XREF OUT: 0x40011414:dword_40011414
  08031280  E068              LDR     R0, [R4,#(dword_4001140C - 0x40011400)]  ; XREF OUT: 0x4001140C:dword_4001140C
  08031282  ADF80000          STRH.W  R0, [SP,#0x20+var_20]
  08031286  EB20              MOVS    R0, #0xEB
  08031288  8DF80100          STRB.W  R0, [SP,#0x20+var_20+1]
  0803128C  BDF80000          LDRH.W  R0, [SP,#0x20+var_20]
  08031290  E060              STR     R0, [R4,#(dword_4001140C - 0x40011400)]  ; XREF OUT: 0x4001140C:dword_4001140C
  08031292  4020              MOVS    R0, #0x40 ; '@'
  08031294  2061              STR     R0, [R4,#(dword_40011410 - 0x40011400)]  ; XREF OUT: 0x40011410:dword_40011410
  08031296  1020              MOVS    R0, #0x10
  08031298  6061              STR     R0, [R4,#(dword_40011414 - 0x40011400)]  ; XREF OUT: 0x40011414:dword_40011414
  0803129A  4020              MOVS    R0, #0x40 ; '@'
  0803129C  6061              STR     R0, [R4,#(dword_40011414 - 0x40011400)]  ; XREF OUT: 0x40011414:dword_40011414
  0803129E  E068              LDR     R0, [R4,#(dword_4001140C - 0x40011400)]  ; XREF OUT: 0x4001140C:dword_4001140C
  080312A0  ADF80000          STRH.W  R0, [SP,#0x20+var_20]
  080312A4  2520              MOVS    R0, #0x25 ; '%'
  080312A6  8DF80100          STRB.W  R0, [SP,#0x20+var_20+1]
  080312AA  BDF80000          LDRH.W  R0, [SP,#0x20+var_20]
  080312AE  E060              STR     R0, [R4,#(dword_4001140C - 0x40011400)]  ; XREF OUT: 0x4001140C:dword_4001140C
  080312B0  4020              MOVS    R0, #0x40 ; '@'
  080312B2  2061              STR     R0, [R4,#(dword_40011410 - 0x40011400)]  ; XREF OUT: 0x40011410:dword_40011410
  080312B4  1020              MOVS    R0, #0x10
  080312B6  6061              STR     R0, [R4,#(dword_40011414 - 0x40011400)]  ; XREF OUT: 0x40011414:dword_40011414
  080312B8  4020              MOVS    R0, #0x40 ; '@'
  080312BA  6061              STR     R0, [R4,#(dword_40011414 - 0x40011400)]  ; XREF OUT: 0x40011414:dword_40011414
  080312BC  E068              LDR     R0, [R4,#(dword_4001140C - 0x40011400)]  ; XREF OUT: 0x4001140C:dword_4001140C
  080312BE  ADF80000          STRH.W  R0, [SP,#0x20+var_20]
  080312C2  8120              MOVS    R0, #0x81
  080312C4  8DF80100          STRB.W  R0, [SP,#0x20+var_20+1]
  080312C8  BDF80000          LDRH.W  R0, [SP,#0x20+var_20]
  080312CC  E060              STR     R0, [R4,#(dword_4001140C - 0x40011400)]  ; XREF OUT: 0x4001140C:dword_4001140C
  080312CE  4020              MOVS    R0, #0x40 ; '@'
  080312D0  2061              STR     R0, [R4,#(dword_40011410 - 0x40011400)]  ; XREF OUT: 0x40011410:dword_40011410
  080312D2  6061              STR     R0, [R4,#(dword_40011414 - 0x40011400)]  ; XREF OUT: 0x40011414:dword_40011414
  080312D4  E068              LDR     R0, [R4,#(dword_4001140C - 0x40011400)]  ; XREF OUT: 0x4001140C:dword_4001140C
  080312D6  ADF80000          STRH.W  R0, [SP,#0x20+var_20]
  080312DA  4A20              MOVS    R0, #0x4A ; 'J'
  080312DC  8DF80100          STRB.W  R0, [SP,#0x20+var_20+1]
  080312E0  BDF80000          LDRH.W  R0, [SP,#0x20+var_20]
  080312E4  E060              STR     R0, [R4,#(dword_4001140C - 0x40011400)]  ; XREF OUT: 0x4001140C:dword_4001140C
  080312E6  4020              MOVS    R0, #0x40 ; '@'
  080312E8  2061              STR     R0, [R4,#(dword_40011410 - 0x40011400)]  ; XREF OUT: 0x40011410:dword_40011410
  080312EA  A048              LDR     R0, =unk_20001044  ; XREF OUT: 0x0803156C:off_803156C, 0x20001044:unk_20001044
  080312EC  3821              MOVS    R1, #0x38 ; '8'
  080312EE  8171              STRB    R1, [R0,#(byte_2000104A - 0x20001044)]  ; XREF OUT: 0x2000104A:byte_2000104A
  080312F0  1020              MOVS    R0, #0x10
  080312F2  6061              STR     R0, [R4,#(dword_40011414 - 0x40011400)]  ; XREF OUT: 0x40011414:dword_40011414
  080312F4  4020              MOVS    R0, #0x40 ; '@'
  080312F6  6061              STR     R0, [R4,#(dword_40011414 - 0x40011400)]  ; XREF OUT: 0x40011414:dword_40011414
  080312F8  E068              LDR     R0, [R4,#(dword_4001140C - 0x40011400)]  ; XREF OUT: 0x4001140C:dword_4001140C
  080312FA  ADF80000          STRH.W  R0, [SP,#0x20+var_20]
  080312FE  2F20              MOVS    R0, #0x2F ; '/'
  08031300  8DF80100          STRB.W  R0, [SP,#0x20+var_20+1]
  08031304  BDF80000          LDRH.W  R0, [SP,#0x20+var_20]
  08031308  E060              STR     R0, [R4,#(dword_4001140C - 0x40011400)]  ; XREF OUT: 0x4001140C:dword_4001140C
  0803130A  4020              MOVS    R0, #0x40 ; '@'
  0803130C  2061              STR     R0, [R4,#(dword_40011410 - 0x40011400)]  ; XREF OUT: 0x40011410:dword_40011410
  0803130E  0821              MOVS    R1, #8
  08031310  2046              MOV     R0, R4
  08031312  D0F7A1FD          BL      sub_8001E58  ; XREF OUT: 0x08001E58:sub_8001E58
  08031316  1420              MOVS    R0, #0x14
loc_8031318:
  ; XREF IN: 0x08031332(Code_Near_Jump)
  08031318  0021              MOVS    R1, #0
  0803131A  02E0              B       loc_8031322  ; XREF OUT: 0x08031322:loc_8031322
loc_803131C:
  ; XREF IN: 0x0803132E(Code_Near_Jump)
  0803131C  BDF80410          LDRH.W  R1, [SP,#0x20+var_1C]
  08031320  491C              ADDS    R1, R1, #1
loc_8031322:
  ; XREF IN: 0x0803131A(Code_Near_Jump)
  08031322  ADF80410          STRH.W  R1, [SP,#0x20+var_1C]
  08031326  BDF80410          LDRH.W  R1, [SP,#0x20+var_1C]
  0803132A  B1F5FA6F          CMP.W   R1, #0x7D0
  0803132E  F5D3              BCC     loc_803131C  ; XREF OUT: 0x0803131C:loc_803131C
  08031330  401E              SUBS    R0, R0, #1
  08031332  F1D1              BNE     loc_8031318  ; XREF OUT: 0x08031318:loc_8031318
  08031334  00F062F8          BL      sub_80313FC  ; XREF OUT: 0x080313FC:sub_80313FC
  08031338  0820              MOVS    R0, #8
  0803133A  2061              STR     R0, [R4,#(dword_40011410 - 0x40011400)]  ; XREF OUT: 0x40011410:dword_40011410
  0803133C  1020              MOVS    R0, #0x10
  0803133E  6061              STR     R0, [R4,#(dword_40011414 - 0x40011400)]  ; XREF OUT: 0x40011414:dword_40011414
  08031340  4020              MOVS    R0, #0x40 ; '@'
  08031342  6061              STR     R0, [R4,#(dword_40011414 - 0x40011400)]  ; XREF OUT: 0x40011414:dword_40011414
  08031344  E068              LDR     R0, [R4,#(dword_4001140C - 0x40011400)]  ; XREF OUT: 0x4001140C:dword_4001140C
  08031346  ADF80000          STRH.W  R0, [SP,#0x20+var_20]
  0803134A  AF20              MOVS    R0, #0xAF
  0803134C  8DF80100          STRB.W  R0, [SP,#0x20+var_20+1]
  08031350  BDF80000          LDRH.W  R0, [SP,#0x20+var_20]
  08031354  E060              STR     R0, [R4,#(dword_4001140C - 0x40011400)]  ; XREF OUT: 0x4001140C:dword_4001140C
  08031356  4020              MOVS    R0, #0x40 ; '@'
  08031358  2061              STR     R0, [R4,#(dword_40011410 - 0x40011400)]  ; XREF OUT: 0x40011410:dword_40011410
  0803135A  1020              MOVS    R0, #0x10
  0803135C  6061              STR     R0, [R4,#(dword_40011414 - 0x40011400)]  ; XREF OUT: 0x40011414:dword_40011414
  0803135E  4020              MOVS    R0, #0x40 ; '@'
  08031360  6061              STR     R0, [R4,#(dword_40011414 - 0x40011400)]  ; XREF OUT: 0x40011414:dword_40011414
  08031362  E068              LDR     R0, [R4,#(dword_4001140C - 0x40011400)]  ; XREF OUT: 0x4001140C:dword_4001140C
  08031364  ADF80000          STRH.W  R0, [SP,#0x20+var_20]
  08031368  4020              MOVS    R0, #0x40 ; '@'
  0803136A  8DF80100          STRB.W  R0, [SP,#0x20+var_20+1]
  0803136E  BDF80000          LDRH.W  R0, [SP,#0x20+var_20]
  08031372  E060              STR     R0, [R4,#(dword_4001140C - 0x40011400)]  ; XREF OUT: 0x4001140C:dword_4001140C
  08031374  4020              MOVS    R0, #0x40 ; '@'
  08031376  2061              STR     R0, [R4,#(dword_40011410 - 0x40011400)]  ; XREF OUT: 0x40011410:dword_40011410
  08031378  1020              MOVS    R0, #0x10
  0803137A  6061              STR     R0, [R4,#(dword_40011414 - 0x40011400)]  ; XREF OUT: 0x40011414:dword_40011414
  0803137C  4020              MOVS    R0, #0x40 ; '@'
  0803137E  6061              STR     R0, [R4,#(dword_40011414 - 0x40011400)]  ; XREF OUT: 0x40011414:dword_40011414
  08031380  E068              LDR     R0, [R4,#(dword_4001140C - 0x40011400)]  ; XREF OUT: 0x4001140C:dword_4001140C
  08031382  ADF80000          STRH.W  R0, [SP,#0x20+var_20]
  08031386  A420              MOVS    R0, #0xA4
  08031388  8DF80100          STRB.W  R0, [SP,#0x20+var_20+1]
  0803138C  BDF80000          LDRH.W  R0, [SP,#0x20+var_20]
  08031390  E060              STR     R0, [R4,#(dword_4001140C - 0x40011400)]  ; XREF OUT: 0x4001140C:dword_4001140C
  08031392  4020              MOVS    R0, #0x40 ; '@'
  08031394  2061              STR     R0, [R4,#(dword_40011410 - 0x40011400)]  ; XREF OUT: 0x40011410:dword_40011410
  08031396  1020              MOVS    R0, #0x10
  08031398  6061              STR     R0, [R4,#(dword_40011414 - 0x40011400)]  ; XREF OUT: 0x40011414:dword_40011414
  0803139A  4020              MOVS    R0, #0x40 ; '@'
  0803139C  6061              STR     R0, [R4,#(dword_40011414 - 0x40011400)]  ; XREF OUT: 0x40011414:dword_40011414
  0803139E  E068              LDR     R0, [R4,#(dword_4001140C - 0x40011400)]  ; XREF OUT: 0x4001140C:dword_4001140C
  080313A0  ADF80000          STRH.W  R0, [SP,#0x20+var_20]
  080313A4  A620              MOVS    R0, #0xA6
  080313A6  8DF80100          STRB.W  R0, [SP,#0x20+var_20+1]
  080313AA  BDF80000          LDRH.W  R0, [SP,#0x20+var_20]
  080313AE  E060              STR     R0, [R4,#(dword_4001140C - 0x40011400)]  ; XREF OUT: 0x4001140C:dword_4001140C
  080313B0  4020              MOVS    R0, #0x40 ; '@'
  080313B2  2061              STR     R0, [R4,#(dword_40011410 - 0x40011400)]  ; XREF OUT: 0x40011410:dword_40011410
  080313B4  1020              MOVS    R0, #0x10
  080313B6  6061              STR     R0, [R4,#(dword_40011414 - 0x40011400)]  ; XREF OUT: 0x40011414:dword_40011414
  080313B8  4020              MOVS    R0, #0x40 ; '@'
  080313BA  6061              STR     R0, [R4,#(dword_40011414 - 0x40011400)]  ; XREF OUT: 0x40011414:dword_40011414
  080313BC  E068              LDR     R0, [R4,#(dword_4001140C - 0x40011400)]  ; XREF OUT: 0x4001140C:dword_4001140C
  080313BE  ADF80000          STRH.W  R0, [SP,#0x20+var_20]
  080313C2  8920              MOVS    R0, #0x89
  080313C4  8DF80100          STRB.W  R0, [SP,#0x20+var_20+1]
  080313C8  BDF80000          LDRH.W  R0, [SP,#0x20+var_20]
  080313CC  E060              STR     R0, [R4,#(dword_4001140C - 0x40011400)]  ; XREF OUT: 0x4001140C:dword_4001140C
  080313CE  4020              MOVS    R0, #0x40 ; '@'
  080313D0  2061              STR     R0, [R4,#(dword_40011410 - 0x40011400)]  ; XREF OUT: 0x40011410:dword_40011410
  080313D2  1020              MOVS    R0, #0x10
  080313D4  6061              STR     R0, [R4,#(dword_40011414 - 0x40011400)]  ; XREF OUT: 0x40011414:dword_40011414
  080313D6  4020              MOVS    R0, #0x40 ; '@'
  080313D8  6061              STR     R0, [R4,#(dword_40011414 - 0x40011400)]  ; XREF OUT: 0x40011414:dword_40011414
  080313DA  E068              LDR     R0, [R4,#(dword_4001140C - 0x40011400)]  ; XREF OUT: 0x4001140C:dword_4001140C
  080313DC  ADF80000          STRH.W  R0, [SP,#0x20+var_20]
  080313E0  C820              MOVS    R0, #0xC8
  080313E2  8DF80100          STRB.W  R0, [SP,#0x20+var_20+1]
  080313E6  BDF80000          LDRH.W  R0, [SP,#0x20+var_20]
  080313EA  E060              STR     R0, [R4,#(dword_4001140C - 0x40011400)]  ; XREF OUT: 0x4001140C:dword_4001140C
  080313EC  4020              MOVS    R0, #0x40 ; '@'
  080313EE  2061              STR     R0, [R4,#(dword_40011410 - 0x40011400)]  ; XREF OUT: 0x40011410:dword_40011410
  080313F0  0821              MOVS    R1, #8
  080313F2  2046              MOV     R0, R4
  080313F4  D0F730FD          BL      sub_8001E58  ; XREF OUT: 0x08001E58:sub_8001E58
  080313F8  04B0              ADD     SP, SP, #0x10
  080313FA  70BD              POP     {R4-R6,PC}
