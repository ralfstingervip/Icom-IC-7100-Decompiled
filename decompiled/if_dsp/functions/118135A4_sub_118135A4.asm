; ============================================================================
; Function: sub_118135A4
; Address:  0x118135A4 - 0x118136B8 (size=276 bytes, chunks=1)
; Callers (12):
;   <- 0x11813262 (sub_11813134) [Code_Near_Call]
;   <- 0x11813268 (sub_11813134) [Code_Near_Call]
;   <- 0x118132A2 (sub_11813134) [Code_Near_Call]
;   <- 0x118133EA (sub_118132B4) [Code_Near_Call]
;   <- 0x118133F0 (sub_118132B4) [Code_Near_Call]
;   <- 0x11813432 (sub_118132B4) [Code_Near_Call]
;   <- 0x11813498 (sub_11813448) [Code_Near_Call]
;   <- 0x118134A4 (sub_11813448) [Code_Near_Call]
;   <- 0x1181350C (sub_118134B0) [Code_Near_Call]
;   <- 0x11813512 (sub_118134B0) [Code_Near_Call]
;   <- 0x11813588 (sub_1181352C) [Code_Near_Call]
;   <- 0x1181358C (sub_1181352C) [Code_Near_Call]
; ============================================================================

sub_118135A4:
  ; XREF IN: 0x11813262(Code_Near_Call), 0x11813268(Code_Near_Call), 0x118132A2(Code_Near_Call), 0x118133EA(Code_Near_Call), 0x118133F0(Code_Near_Call), 0x11813432(Code_Near_Call), 0x11813498(Code_Near_Call), 0x118134A4(Code_Near_Call), ... (+4)
  118135A4  5A00BF07                  SUB     .L2    B15, 8, B15
  118135A8  45DC                      STW     .D2    A8, *-B15(8)
  118135AA  45AC                      STW     .D2    A8, *-B15(4)
  118135AC  DA0F1000                  MV      .L2    B4, B0
  118135B0  20A18830            [!B0] BNOP    .S1    loc_118136B0, 5  ; XREF OUT: 0x118136B0:loc_118136B0
  118135B4  6F560102                  LDW     .D2    *B14(558h), B4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  118135B8  D81F9001          ||      MV      .L1X   B4, A3
  118135BC  0000A0E0          .fphead n, l, W, BU, nobr, nosat, 0000101b
  118135C0  64028C01                  LDW     .D1    *A3, A3
  118135C4  47B2                      MV      .L2X   A4, B5
  118135C6  83A6                      SHL     .S2    B5, 5, B5
  118135C8  6E0C                      NOP
  118135CA  41A2                      ADD     .L2    B5, B4, B4
  118135CC  52002002                  ADDK    .S2    16384, B4
  118135D0  3500                      STW     .D2    A3, *B4
  118135D2  3DCC                      LDW     .D2    *-B15(8), A7
  118135D4  E622BC02                  LDW     .D2    *B15(4), B5
  118135D8  6E560102                  LDW     .D2    *B14(558h), B4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  118135DC  0000C0E2          .fphead n, l, W, BU, nobr, nosat, 0010110b
  118135E0  00200000                  NOP            2
  118135E4  64228C01                  LDW     .D1    *A3(4), A3
  118135E8  83A6                      SHL     .S2    B5, 5, B5
  118135EA  41A2                      ADD     .L2    B5, B4, B4
  118135EC  52022002                  ADDK    .S2    16388, B4
  118135F0  6E0C                      NOP
  118135F2  3500                      STW     .D2    A3, *B4
  118135F4  3DCC                      LDW     .D2    *-B15(8), A7
  118135F6  5DBC                      LDW     .D2    *-B15(4), A9
  118135F8  6E560102                  LDW     .D2    *B14(558h), B4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  118135FC  000080E6          .fphead n, l, W, BU, nobr, nosat, 0110100b
  11813600  00200000                  NOP            2
  11813604  64428C01                  LDW     .D1    *A3(8), A3
  11813608  83A6                      SHL     .S2    B5, 5, B5
  1181360A  41A2                      ADD     .L2    B5, B4, B4
  1181360C  52042002                  ADDK    .S2    16392, B4
  11813610  6E0C                      NOP
  11813612  3500                      STW     .D2    A3, *B4
  11813614  3DCC                      LDW     .D2    *-B15(8), A7
  11813616  5DBC                      LDW     .D2    *-B15(4), A9
  11813618  6E560102                  LDW     .D2    *B14(558h), B4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  1181361C  000080E6          .fphead n, l, W, BU, nobr, nosat, 0110100b
  11813620  00200000                  NOP            2
  11813624  64628C01                  LDW     .D1    *A3(0Ch), A3
  11813628  83A6                      SHL     .S2    B5, 5, B5
  1181362A  41A2                      ADD     .L2    B5, B4, B4
  1181362C  52062002                  ADDK    .S2    16396, B4
  11813630  6E0C                      NOP
  11813632  3500                      STW     .D2    A3, *B4
  11813634  3DCC                      LDW     .D2    *-B15(8), A7
  11813636  5DBC                      LDW     .D2    *-B15(4), A9
  11813638  6E560102                  LDW     .D2    *B14(558h), B4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  1181363C  000080E6          .fphead n, l, W, BU, nobr, nosat, 0110100b
  11813640  00200000                  NOP            2
  11813644  64828C01                  LDW     .D1    *A3(10h), A3
  11813648  83A6                      SHL     .S2    B5, 5, B5
  1181364A  41A2                      ADD     .L2    B5, B4, B4
  1181364C  52082002                  ADDK    .S2    16400, B4
  11813650  6E0C                      NOP
  11813652  3500                      STW     .D2    A3, *B4
  11813654  3DCC                      LDW     .D2    *-B15(8), A7
  11813656  5DBC                      LDW     .D2    *-B15(4), A9
  11813658  6E560102                  LDW     .D2    *B14(558h), B4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  1181365C  000080E6          .fphead n, l, W, BU, nobr, nosat, 0110100b
  11813660  00200000                  NOP            2
  11813664  64A28C01                  LDW     .D1    *A3(14h), A3
  11813668  83A6                      SHL     .S2    B5, 5, B5
  1181366A  41A2                      ADD     .L2    B5, B4, B4
  1181366C  520A2002                  ADDK    .S2    16404, B4
  11813670  6E0C                      NOP
  11813672  3500                      STW     .D2    A3, *B4
  11813674  3DCC                      LDW     .D2    *-B15(8), A7
  11813676  5DBC                      LDW     .D2    *-B15(4), A9
  11813678  6E560102                  LDW     .D2    *B14(558h), B4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  1181367C  000080E6          .fphead n, l, W, BU, nobr, nosat, 0110100b
  11813680  00200000                  NOP            2
  11813684  64C28C01                  LDW     .D1    *A3(18h), A3
  11813688  83A6                      SHL     .S2    B5, 5, B5
  1181368A  41A2                      ADD     .L2    B5, B4, B4
  1181368C  520C2002                  ADDK    .S2    16408, B4
  11813690  6E0C                      NOP
  11813692  3500                      STW     .D2    A3, *B4
  11813694  4DDC                      LDW     .D2    *-B15(8), A8
  11813696  7DBC                      LDW     .D2    *-B15(4), A11
  11813698  6E560103                  LDW     .D2    *B14(558h), B6  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  1181369C  000080E6          .fphead n, l, W, BU, nobr, nosat, 0110100b
  118136A0  6E2C                      NOP            2
  118136A2  5DF0                      LDW     .D2    *B4(1Ch), B5
  118136A4  CBA7                      SHL     .S2    B7, 5, B4
  118136A6  4183                      ADD     .L2    B4, B6, B4
  118136A8  520E2002                  ADDK    .S2    16412, B4
  118136AC  6E0C                      NOP
  118136AE  5510                      STW     .D2    B5, *B4
loc_118136B0:
  ; XREF IN: 0x118135B0(Code_Near_Jump)
  118136B0  5A00BD07                  ADD     .L2    8, B15, B15
  118136B4  62A38C00                  BNOP    .S2    B3, 5
