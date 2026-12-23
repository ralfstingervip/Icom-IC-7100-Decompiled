; ============================================================================
; Function: sub_118136B8
; Address:  0x118136B8 - 0x11813848 (size=400 bytes, chunks=1)
; ============================================================================

sub_118136B8:
  118136B8  5A00BF07                  SUB     .L2    B15, 8, B15
  118136BC  000060E1          .fphead n, l, W, BU, nobr, nosat, 0001011b
  118136C0  45DC                      STW     .D2    A8, *-B15(8)
  118136C2  45AC                      STW     .D2    A8, *-B15(4)
  118136C4  6C568101                  LDW     .D2    *B14(558h), A3  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  118136C8  03A6                      SHL     .S2    B4, 5, B4
  118136CA  47B2                      MV      .L2X   A4, B5
  118136CC  83A6                      SHL     .S2    B5, 5, B5
  118136CE  6E0C                      NOP
  118136D0  78709001                  ADD     .L1X   A3, B4, A3
  118136D4  5000A001                  ADDK    .S1    16384, A3
  118136D8  65028C01                  LDW     .D1    *A3, A3
  118136DC  0000A0E1          .fphead n, l, W, BU, nobr, nosat, 0001101b
  118136E0  6E560102          ||      LDW     .D2    *B14(558h), B4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  118136E4  6E6C                      NOP            4
  118136E6  41A2                      ADD     .L2    B5, B4, B4
  118136E8  52002002                  ADDK    .S2    16384, B4
  118136EC  3500                      STW     .D2    A3, *B4
  118136EE  5DDC                      LDW     .D2    *-B15(8), A9
  118136F0  6E560102                  LDW     .D2    *B14(558h), B4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  118136F4  6E4C                      NOP            3
  118136F6  BAB6                      SHL     .S1X   B5, 5, A3
  118136F8  3072                      ADD     .L1X   A3, B4, A3
  118136FA  5DBC                      LDW     .D2    *-B15(4), A9
  118136FC  002040ED          .fphead n, l, W, BU, nobr, nosat, 1101010b
  11813700  5002A001          ||      ADDK    .S1    16388, A3
  11813704  65028C01                  LDW     .D1    *A3, A3
  11813708  6E560102          ||      LDW     .D2    *B14(558h), B4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  1181370C  6E4C                      NOP            3
  1181370E  83A6                      SHL     .S2    B5, 5, B5
  11813710  7AA01002                  ADD     .L2    B5, B4, B4
  11813714  52022002                  ADDK    .S2    16388, B4
  11813718  3500                      STW     .D2    A3, *B4
  1181371A  5DDC                      LDW     .D2    *-B15(8), A9
  1181371C  000000E9          .fphead n, l, W, BU, nobr, nosat, 1001000b
  11813720  6E560102                  LDW     .D2    *B14(558h), B4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  11813724  6E4C                      NOP            3
  11813726  BAB6                      SHL     .S1X   B5, 5, A3
  11813728  3072                      ADD     .L1X   A3, B4, A3
  1181372A  5DBC                      LDW     .D2    *-B15(4), A9
  1181372C  5004A001          ||      ADDK    .S1    16392, A3
  11813730  65028C01                  LDW     .D1    *A3, A3
  11813734  6E560102          ||      LDW     .D2    *B14(558h), B4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  11813738  6E4C                      NOP            3
  1181373A  83A6                      SHL     .S2    B5, 5, B5
  1181373C  2000C0E8          .fphead n, l, W, BU, nobr, nosat, 1000110b
  11813740  7AA01002                  ADD     .L2    B5, B4, B4
  11813744  52042002                  ADDK    .S2    16392, B4
  11813748  3500                      STW     .D2    A3, *B4
  1181374A  4DDC                      LDW     .D2    *-B15(8), A8
  1181374C  6C568101                  LDW     .D2    *B14(558h), A3  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  11813750  5DBC                      LDW     .D2    *-B15(4), A9
  11813752  6E2C                      NOP            2
  11813754  03A6                      SHL     .S2    B4, 5, B4
  11813756  6E0C                      NOP
  11813758  78709001                  ADD     .L1X   A3, B4, A3
  1181375C  000080E6          .fphead n, l, W, BU, nobr, nosat, 0110100b
  11813760  5006A001                  ADDK    .S1    16396, A3
  11813764  65028C01                  LDW     .D1    *A3, A3
  11813768  6E560102          ||      LDW     .D2    *B14(558h), B4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  1181376C  83A6                      SHL     .S2    B5, 5, B5
  1181376E  6E4C                      NOP            3
  11813770  7AA01002                  ADD     .L2    B5, B4, B4
  11813774  52062002                  ADDK    .S2    16396, B4
  11813778  3500                      STW     .D2    A3, *B4
  1181377A  3DCC                      LDW     .D2    *-B15(8), A7
  1181377C  000000E9          .fphead n, l, W, BU, nobr, nosat, 1001000b
  11813780  6E560102                  LDW     .D2    *B14(558h), B4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  11813784  5DBC                      LDW     .D2    *-B15(4), A9
  11813786  6E2C                      NOP            2
  11813788  82A5                      SHL     .S1    A3, 5, A3
  1181378A  3072                      ADD     .L1X   A3, B4, A3
  1181378C  5008A001                  ADDK    .S1    16400, A3
  11813790  65028C01                  LDW     .D1    *A3, A3
  11813794  6E560102          ||      LDW     .D2    *B14(558h), B4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  11813798  83A6                      SHL     .S2    B5, 5, B5
  1181379A  6E4C                      NOP            3
  1181379C  0000C0E8          .fphead n, l, W, BU, nobr, nosat, 1000110b
  118137A0  7AA01002                  ADD     .L2    B5, B4, B4
  118137A4  52082002                  ADDK    .S2    16400, B4
  118137A8  3500                      STW     .D2    A3, *B4
  118137AA  4DDC                      LDW     .D2    *-B15(8), A8
  118137AC  6C568101                  LDW     .D2    *B14(558h), A3  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  118137B0  5DBC                      LDW     .D2    *-B15(4), A9
  118137B2  6E2C                      NOP            2
  118137B4  03A6                      SHL     .S2    B4, 5, B4
  118137B6  6E0C                      NOP
  118137B8  78709001                  ADD     .L1X   A3, B4, A3
  118137BC  000080E6          .fphead n, l, W, BU, nobr, nosat, 0110100b
  118137C0  500AA001                  ADDK    .S1    16404, A3
  118137C4  65028C01                  LDW     .D1    *A3, A3
  118137C8  6E560102          ||      LDW     .D2    *B14(558h), B4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  118137CC  83A6                      SHL     .S2    B5, 5, B5
  118137CE  6E4C                      NOP            3
  118137D0  7AA01002                  ADD     .L2    B5, B4, B4
  118137D4  520A2002                  ADDK    .S2    16404, B4
  118137D8  3500                      STW     .D2    A3, *B4
  118137DA  4DDC                      LDW     .D2    *-B15(8), A8
  118137DC  000000E9          .fphead n, l, W, BU, nobr, nosat, 1001000b
  118137E0  6C568101                  LDW     .D2    *B14(558h), A3  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  118137E4  5DBC                      LDW     .D2    *-B15(4), A9
  118137E6  6E2C                      NOP            2
  118137E8  03A6                      SHL     .S2    B4, 5, B4
  118137EA  6E0C                      NOP
  118137EC  78709001                  ADD     .L1X   A3, B4, A3
  118137F0  500CA001                  ADDK    .S1    16408, A3
  118137F4  65028C01                  LDW     .D1    *A3, A3
  118137F8  6E560102          ||      LDW     .D2    *B14(558h), B4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  118137FC  0000C0E0          .fphead n, l, W, BU, nobr, nosat, 0000110b
  11813800  83A6                      SHL     .S2    B5, 5, B5
  11813802  6E4C                      NOP            3
  11813804  7AA01002                  ADD     .L2    B5, B4, B4
  11813808  520C2002                  ADDK    .S2    16408, B4
  1181380C  3500                      STW     .D2    A3, *B4
  1181380E  5DDC                      LDW     .D2    *-B15(8), A9
  11813810  6E560102                  LDW     .D2    *B14(558h), B4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  11813814  6DBC                      LDW     .D2    *-B15(4), A10
  11813816  6E2C                      NOP            2
  11813818  83A6                      SHL     .S2    B5, 5, B5
  1181381A  41A2                      ADD     .L2    B5, B4, B4
  1181381C  000020ED          .fphead n, l, W, BU, nobr, nosat, 1101001b
  11813820  520E2002                  ADDK    .S2    16412, B4
  11813824  E6021002                  LDW     .D2    *B4, B4
  11813828  6E568102                  LDW     .D2    *B14(558h), B5  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  1181382C  3AB7                      SHL     .S1X   B6, 5, A3
  1181382E  6E4C                      NOP            3
  11813830  78709401                  ADD     .L1X   A3, B5, A3
  11813834  500EA001                  ADDK    .S1    16412, A3
  11813838  76020C02                  STW     .D1    B4, *A3
  1181383C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11813840  5A00BD07                  ADD     .L2    8, B15, B15
  11813844  62A38C00                  BNOP    .S2    B3, 5
