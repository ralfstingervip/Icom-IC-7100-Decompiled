; ============================================================================
; Function: sub_1180C230
; Address:  0x1180C230 - 0x1180C6D8 (size=1192 bytes, chunks=1)
; Callers (1):
;   <- 0x1180C950 (sub_1180C6D8) [Code_Near_Call]
; Callees (1):
;   -> 0x11815100 (sub_11815100) [Code_Near_Call]
; ============================================================================

sub_1180C230:
  ; XREF IN: 0x1180C950(Code_Near_Call)
  1180C230  F6D4BE01                  STW     .D2    B3, *B15--(58h)
  1180C234  D80F1000                  MV      .L1    A4, A0
  1180C238  28949601                  MVK     .S1    2D28h, A3
  1180C23C  000010E1          .fphead p, l, W, BU, nobr, nosat, 0001000b
  1180C240  68C18801                  MVKH    .S1    11820000h, A3  ; XREF OUT: 0x11822D28:flt_11822D28
  1180C244  66030C02                  LDDW    .D1    *A3, B5:B4
  1180C248  64230C03                  LDDW    .D1    *A3(8), A7:A6
  1180C24C  5A003D03                  ADD     .L2    8, B15, B6
  1180C250  6E2C                      NOP            2
  1180C252  4511                      STDW    .D2    B5:B4, *B6
  1180C254  C4231803                  STDW    .D2    A7:A6, *B6(8)
  1180C258  2AB41603                  MVK     .S2    2D68h, B6
  1180C25C  000004E2          .fphead n, l, DW/NDW, W, nobr, nosat, 0010000b
  1180C260  6AC10803                  MVKH    .S2    11820000h, B6  ; XREF OUT: 0x11822D68:flt_11822D68
  1180C264  4D31                      LDDW    .D2    *B6(8), B5:B4
  1180C266  6D11                      LDDW    .D2    *B6, B7:B6
  1180C268  42093F04                  ADD     .D2    B15, 18h, B8
  1180C26C  00200000                  NOP            2
  1180C270  C6232002                  STDW    .D2    B5:B4, *B8(8)
  1180C274  C6032003                  STDW    .D2    B7:B6, *B8
  1180C278  28D49601                  MVK     .S1    2DA8h, A3
  1180C27C  000044E0          .fphead n, l, DW/NDW, W, nobr, nosat, 0000010b
  1180C280  68C18801                  MVKH    .S1    11820000h, A3  ; XREF OUT: 0x11822DA8:flt_11822DA8
  1180C284  64230C03                  LDDW    .D1    *A3(8), A7:A6
  1180C288  66030C02                  LDDW    .D1    *A3, B5:B4
  1180C28C  374F                      ADDAW   .D2    B15, 3, B6
  1180C28E  6E2C                      NOP            2
  1180C290  6521                      STDW    .D2    A7:A6, *B6(8)
  1180C292  4511                      STDW    .D2    B5:B4, *B6
  1180C294  28EC9601                  MVK     .S1    2DD8h, A3
  1180C298  68C18801                  MVKH    .S1    11820000h, A3  ; XREF OUT: 0x11822DD8:flt_11822DD8
  1180C29C  000004E3          .fphead n, l, DW/NDW, W, nobr, nosat, 0011000b
  1180C2A0  64030C04                  LDDW    .D1    *A3, A9:A8
  1180C2A4  64230C03                  LDDW    .D1    *A3(8), A7:A6
  1180C2A8  B6CD                      ADDAW   .D1X   B15, 7, A3
  1180C2AA  6E2C                      NOP            2
  1180C2AC  44030C04                  STDW    .D1    A9:A8, *A3
  1180C2B0  44230C03                  STDW    .D1    A7:A6, *A3(8)
  1180C2B4  2A0C1702                  MVK     .S2    2E18h, B4
  1180C2B8  6AC10802                  MVKH    .S2    11820000h, B4  ; XREF OUT: 0x11822E18:flt_11822E18
  1180C2BC  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  1180C2C0  E6231004                  LDDW    .D2    *B4(8), B9:B8
  1180C2C4  E6031002                  LDDW    .D2    *B4, B5:B4
  1180C2C8  3757                      ADDAW   .D2    B15, 2, B6
  1180C2CA  6E2C                      NOP            2
  1180C2CC  C6231804                  STDW    .D2    B9:B8, *B6(8)
  1180C2D0  C6031802                  STDW    .D2    B5:B4, *B6
  1180C2D4  2800B002                  MVK     .S1    6000h, A5
  1180C2D8  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x11816000:unk_11816000
  1180C2DC  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  1180C2E0  64029401                  LDW     .D1    *A5, A3
  1180C2E4  081F8F00                  EXTU    .S1    A3, 24, 31, A1
  1180C2E8  21A1F8D1            [!A0] BNOP    .S1    loc_1180C6D0, 5  ; XREF OUT: 0x1180C6D0:loc_1180C6D0
  1180C2EC  58A300D2          ||[!A0] MVK     .L1    0, A4
  1180C2F0  6E0E8003                  LDW     .D2    *B14(38h), B7  ; XREF OUT: 0x1182D540:dword_1182D540
  1180C2F4  C783                      MV      .L2    B7, B4
  1180C2F6  A746                      MVK     .L2    2, B5
  1180C2F8  085F0F02          ||      EXTU    .S1    A3, 26, 31, A4
  1180C2FC  000810E4          .fphead p, l, W, BU, nobr, nosat, 0100000b
  1180C300  F82F1001                  OR      .L1    A1, A4, A2
  1180C304  5AA380B2            [!A2] MVK     .L2    0, B5
  1180C308  C182                      ADD     .L2    B4, B5, B4
  1180C30A  C086                      ADD     .L1    4, A5, A4
  1180C30C  4E018002          ||      LDH     .D2    *B14(2), B5  ; XREF OUT: 0x1182D50A:word_1182D50A
  1180C310  4C00                      LDW     .D1    *A4, A4
  1180C312  A626                      MVK     .L1    1, A5
  1180C314  A0098D01                  SHRU    .S1    A3, 8, A3
  1180C318  98AF8C01                  ANDN    .L1    A5, A3, A3
  1180C31C  200080E2          .fphead n, l, W, BU, nobr, nosat, 0010100b
  1180C320  DA0A9402                  CMPLT   .L2    0, B5, B5
  1180C324  582F1002                  AND     .L1    1, A4, A4
  1180C328  FABF8C02                  OR      .L2X   B5, A3, B5
  1180C32C  FABF1000                  OR      .L2X   B5, A4, B0
  1180C330  20A19D20            [B0]  BNOP    .S1    loc_1180C594, 5  ; XREF OUT: 0x1180C594:loc_1180C594
  1180C334  24038002                  LDNDW   .D1    *A0, A5:A4
  1180C338  6E230003                  LDW     .D2    *B14(8Ch), B6  ; XREF OUT: 0x1182D594:dword_1182D594
  1180C33C  6E1F8002                  LDW     .D2    *B14(7Ch), B5  ; XREF OUT: 0x1182D584:dword_1182D584
  1180C340  429CBC0F                  ADDAW   .D2    B15, B4, B31
  1180C344  429C3C0F                  ADDAW   .D2    B15, B4, B30
  1180C348  008E9001                  MPYSP   .M1    A4, A4, A3
  1180C34C  E4427D02                  LDW     .D2    *B31(28h), A4
  1180C350  00AE9402                  MPYSP   .M1    A5, A5, A5
  1180C354  00200000                  NOP            2
  1180C358  1AD20C04                  ADDSP   .L2X   B6, A3, B8
  1180C35C  E6C27803                  LDW     .D2    *B30(18h), B6
  1180C360  1862940F                  ADDSP   .L1    A3, A5, A31
  1180C364  00000000                  NOP
  1180C368  3A021502                  SUBSP   .L2    B8, B5, B4
  1180C36C  A2AE2000                  CMPLTSP .S2    B5, B8, B0
  1180C370  00200000                  NOP            2
  1180C374  02CE900E                  MPYSP   .M2    B6, B4, B29
  1180C378  009E1003                  MPYSP   .M1X   A4, B4, A6
  1180C37C  00400000                  NOP            3
  1180C380  1AA21702                  ADDSP   .L2    B29, B5, B4
  1180C384  1AB21832            [!B0] ADDSP   .L2X   B5, A6, B4
  1180C388  00600000                  NOP            4
  1180C38C  38F29301                  SUBSP   .L1X   A31, B4, A3
  1180C390  A29E7C00                  CMPLTSP .S2X   B4, A31, B0
  1180C394  00200000                  NOP            2
  1180C398  007E9803                  MPYSP   .M1X   A3, B6, A7
  1180C39C  008E8C01                  MPYSP   .M1    A4, A3, A3
  1180C3A0  00200000                  NOP            2
  1180C3A4  18F21003                  ADDSP   .L1X   A7, B4, A6
  1180C3A8  18721033            [!B0] ADDSP   .L1X   A3, B4, A6
  1180C3AC  26238002                  LDNDW   .D1    *A0(8), B5:B4
  1180C3B0  028E1002                  MPYSP   .M2    B4, B4, B4
  1180C3B4  02AE9402                  MPYSP   .M2    B5, B5, B5
  1180C3B8  00400000                  NOP            3
  1180C3BC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180C3C0  18B29002                  ADDSP   .L1X   A5, B4, A5
  1180C3C4  1A82140E                  ADDSP   .L2    B4, B5, B28
  1180C3C8  7E238002                  STW     .D2    B5, *B14(8Ch)  ; XREF OUT: 0x1182D594:dword_1182D594
  1180C3CC  00000000                  NOP
  1180C3D0  38A29801                  SUBSP   .L1    A5, A6, A3
  1180C3D4  A0CE1400                  CMPLTSP .S1    A6, A5, A0
  1180C3D8  00200000                  NOP            2
  1180C3DC  008E0C0F                  MPYSP   .M1    A4, A3, A30
  1180C3E0  02DE0C04                  MPYSP   .M2X   B6, A3, B8
  1180C3E4  00400000                  NOP            3
  1180C3E8  18C21BD3            [!A0] ADDSP   .L1    A30, A6, A6
  1180C3EC  18D220C3            [A0]  ADDSP   .L1X   A6, B8, A6
  1180C3F0  00600000                  NOP            4
  1180C3F4  3A921B02                  SUBSP   .L2X   B28, A6, B4
  1180C3F8  A0DE7000                  CMPLTSP .S1X   A6, B28, A0
  1180C3FC  00200000                  NOP            2
  1180C400  02CE1003                  MPYSP   .M2    B6, B4, B6
  1180C404  009E9001                  MPYSP   .M1X   A4, B4, A3
  1180C408  00400000                  NOP            3
  1180C40C  196218D3            [!A0] ADDSP   .L1    A3, A6, A6
  1180C410  18DE18C3          ||[A0]  ADDSP   .S1X   A6, B6, A6
  1180C414  00400000                  NOP            3
  1180C418  7C1F0003                  STW     .D2    A6, *B14(7Ch)  ; XREF OUT: 0x1182D584:dword_1182D584
  1180C41C  59A38002                  MVK     .L1    0, A5
  1180C420  28000002          ||      MVK     .S1    0, A4
  1180C424  88BD9602                  SET     .S1    A5, 21, 29, A5
  1180C428  B0C51002                  MPYSPDP .M1    A6, A5:A4, A5:A4
  1180C42C  00A00000                  NOP            6
  1180C430  38819401                  DPSP    .L1    A5:A4, A3
  1180C434  00400000                  NOP            3
  1180C438  7C1B8001                  STW     .D2    A3, *B14(6Ch)  ; XREF OUT: 0x1182D574:dword_1182D574
  1180C43C  42FC3C02                  ADDAW   .D2    B15, B7, B4
  1180C440  4D50                      LDW     .D2    *B4(8), B4
  1180C442  6E6C                      NOP            4
  1180C444  38729001                  SUBSP   .L1X   A3, B4, A3
  1180C448  DB47                      SHL     .S2    B7, 2, B5
  1180C44A  2706                      MVK     .L2    0, B4
  1180C44C  00200000                  NOP            2
  1180C450  629E0C00                  CMPGTSP .S2X   B4, A3, B0
  1180C454  D81F9021            [B0]  MV      .L1X   B4, A3
  1180C458  6C1E0002                  LDW     .D2    *B14(78h), A4  ; XREF OUT: 0x1182D580:dword_1182D580
  1180C45C  0000A0E0          .fphead n, l, W, BU, nobr, nosat, 0000101b
  1180C460  47E2                      MV      .L2    B4, B7
  1180C462  6E4C                      NOP            3
  1180C464  A08E0C00                  CMPLTSP .S1    A4, A3, A0
  1180C468  20A164C0            [A0]  BNOP    .S1    loc_1180C528, 5  ; XREF OUT: 0x1180C528:loc_1180C528
  1180C46C  21A14280            [A1]  BNOP    .S1    loc_1180C4E4, 5  ; XREF OUT: 0x1180C4E4:loc_1180C4E4
  1180C470  6E018002          ||      LDW     .D2    *B14(4), B5  ; XREF OUT: 0x1182D50C:dword_1182D50C
  1180C474  6E050002                  LDW     .D2    *B14(14h), B4  ; XREF OUT: 0x1182D51C:dword_1182D51C
  1180C478  6E6C                      NOP            4
  1180C47A  09AE                      CMPLT   .L2    B5, B4, B0
  1180C47C  000020E8          .fphead n, l, W, BU, nobr, nosat, 1000001b
  1180C480  7E010032            [!B0] STW     .D2    B4, *B14(4)  ; XREF OUT: 0x1182D50C:dword_1182D50C
  1180C484  2854B032            [!B0] MVK     .S1    60A8h, A5
  1180C488  E8C08832            [!B0] MVKH    .S1    11810000h, A5  ; XREF OUT: 0x118160A8:unk_118160A8
  1180C48C  64031433            [!B0] LDDW    .D1    *A5, A7:A6
  1180C490  38828C32            [!B0] SUBSP   .L1    A4, A3, A5
  1180C494  00400000                  NOP            3
  1180C498  00CE9432            [!B0] MPYSP   .M1    A6, A5, A5
  1180C49C  00200000                  NOP            2
  1180C4A0  100E0030            [!B0] B       .S1    loc_1180C510  ; XREF OUT: 0x1180C510:loc_1180C510
  1180C4A4  38829432            [!B0] SUBSP   .L1    A4, A5, A5
  1180C4A8  00400000                  NOP            3
  1180C4AC  38A21C32            [!B0] SUBSP   .L1    A5, A7, A4
  1180C4B0  5A201402                  ADD     .L2    1, B5, B4
  1180C4B4  7E010002                  STW     .D2    B4, *B14(4)  ; XREF OUT: 0x1182D50C:dword_1182D50C
  1180C4B8  284C8F02                  MVK     .S1    1E98h, A5
  1180C4BC  68C18802                  MVKH    .S1    11820000h, A5  ; XREF OUT: 0x11821E98:flt_11821E98
  1180C4C0  64031403                  LDDW    .D1    *A5, A7:A6
  1180C4C4  38828C01                  SUBSP   .L1    A4, A3, A3
  1180C4C8  00400000                  NOP            3
  1180C4CC  00CE8C01                  MPYSP   .M1    A6, A3, A3
  1180C4D0  00400000                  NOP            3
  1180C4D4  38828C01                  SUBSP   .L1    A4, A3, A3
  1180C4D8  00400000                  NOP            3
  1180C4DC  38621C02                  SUBSP   .L1    A3, A7, A4
  1180C4E0  20A10C00                  BNOP    .S1    loc_1180C510, 5  ; XREF OUT: 0x1180C510:loc_1180C510
loc_1180C4E4:
  ; XREF IN: 0x1180C46C(Code_Near_Jump)
  1180C4E4  39828C01                  SUBSP   .L1    A4, A3, A3
  1180C4E8  A828DC03          ||      MVK     .S1    0FFFFB851h, A7
  1180C4EC  285C0F03                  MVK     .S1    1EB8h, A6
  1180C4F0  68CF9F03                  MVKH    .S1    3F9E0000h, A7
  1180C4F4  E8C27503                  MVKH    .S1    0EB850000h, A6
  1180C4F8  B0651803                  MPYSPDP .M1    A3, A7:A6, A7:A6
  1180C4FC  A2101002                  SPDP    .S2X   A4, B5:B4
  1180C500  00800000                  NOP            5
  1180C504  B8931802                  SUBDP   .L1X   B5:B4, A7:A6, A5:A4
  1180C508  00A00000                  NOP            6
  1180C50C  38811402                  DPSP    .L1    A5:A4, A4
loc_1180C510:
  ; XREF IN: 0x1180C4A0(Code_Near_Jump), 0x1180C4E0(Code_Near_Jump)
  1180C510  00600000                  NOP            4
  1180C514  62FE1000                  CMPGTSP .S2X   B7, A4, B0
  1180C518  7C1D0032            [!B0] STW     .D2    A4, *B14(74h)  ; XREF OUT: 0x1182D57C:dword_1182D57C
  1180C51C  21A12300                  BNOP    .S1    loc_1180C58C, 5  ; XREF OUT: 0x1180C58C:loc_1180C58C
  1180C520  D91F1C22          ||[B0]  MV      .L1X   B7, A4
  1180C524  7E1D8023          ||[B0]  STW     .D2    B7, *B14(74h)  ; XREF OUT: 0x1182D57C:dword_1182D57C
loc_1180C528:
  ; XREF IN: 0x1180C468(Code_Near_Jump)
  1180C528  38629001                  SUBSP   .L1    A3, A4, A3
  1180C52C  20A12480            [A1]  BNOP    .S1    loc_1180C568, 5  ; XREF OUT: 0x1180C568:loc_1180C568
  1180C530  DA1F0C03                  MV      .L2X   A3, B6
  1180C534  7AA03C02                  ADD     .L2    B5, B15, B4
  1180C538  4DD8                      LDW     .D2    *B4(38h), B4
  1180C53A  6E6C                      NOP            4
  1180C53C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180C540  62CE1000                  CMPGTSP .S2    B6, B4, B0
  1180C544  DA0F1023            [B0]  MV      .L2    B4, B6
  1180C548  7AA03C02                  ADD     .L2    B5, B15, B4
  1180C54C  E6421202                  LDW     .D2    *B4(48h), B4
  1180C550  02CE1002                  MPYSP   .M2    B6, B4, B4
  1180C554  6E4C                      NOP            3
  1180C556  8A08                      BNOP    .S1    loc_1180C584, 0  ; XREF OUT: 0x1180C584:loc_1180C584
  1180C558  18921002                  ADDSP   .L1X   A4, B4, A4
  1180C55C  008010E4          .fphead p, l, W, BU, br, nosat, 0100000b
  1180C560  00400000                  NOP            3
  1180C564  7C1D0002                  STW     .D2    A4, *B14(74h)  ; XREF OUT: 0x1182D57C:dword_1182D57C
loc_1180C568:
  ; XREF IN: 0x1180C52C(Code_Near_Jump)
  1180C568  28D3CD02                  MVK     .S1    0FFFF9BA6h, A5
  1180C56C  68A29D02                  MVKH    .S1    3B440000h, A5
  1180C570  00AE8C01                  MPYSP   .M1    A5, A3, A3
  1180C574  00400000                  NOP            3
  1180C578  18621002                  ADDSP   .L1    A3, A4, A4
  1180C57C  00400000                  NOP            3
  1180C580  7C1D0002                  STW     .D2    A4, *B14(74h)  ; XREF OUT: 0x1182D57C:dword_1182D57C
loc_1180C584:
  ; XREF IN: 0x1180C556(Code_Near_Jump)
  1180C584  DA0F1C02                  MV      .L2    B7, B4
  1180C588  7E010002                  STW     .D2    B4, *B14(4)  ; XREF OUT: 0x1182D50C:dword_1182D50C
loc_1180C58C:
  ; XREF IN: 0x1180C51C(Code_Near_Jump)
  1180C58C  7C1E0002                  STW     .D2    A4, *B14(78h)  ; XREF OUT: 0x1182D580:dword_1182D580
  1180C590  20A10B00                  BNOP    .S1    loc_1180C5AC, 5  ; XREF OUT: 0x1180C5AC:loc_1180C5AC
loc_1180C594:
  ; XREF IN: 0x1180C330(Code_Near_Jump)
  1180C594  5AA38003                  MVK     .L2    0, B7
  1180C598  7E1E8003                  STW     .D2    B7, *B14(78h)  ; XREF OUT: 0x1182D580:dword_1182D580
  1180C59C  7E1F8003                  STW     .D2    B7, *B14(7Ch)  ; XREF OUT: 0x1182D584:dword_1182D584
  1180C5A0  7E238003                  STW     .D2    B7, *B14(8Ch)  ; XREF OUT: 0x1182D594:dword_1182D594
  1180C5A4  D91F1C02                  MV      .L1X   B7, A4
  1180C5A8  7E1D8003          ||      STW     .D2    B7, *B14(74h)  ; XREF OUT: 0x1182D57C:dword_1182D57C
loc_1180C5AC:
  ; XREF IN: 0x1180C590(Code_Near_Jump)
  1180C5AC  2B295C03                  MVK     .S2    0FFFFB852h, B6
  1180C5B0  6E070002          ||      LDW     .D2    *B14(1Ch), B4  ; XREF OUT: 0x1182D524:dword_1182D524
  1180C5B4  6E228002                  LDW     .D2    *B14(88h), B5  ; XREF OUT: 0x1182D590:dword_1182D590
  1180C5B8  2885EB01                  MVK     .S1    0FFFFD70Ah, A3
  1180C5BC  E8D19D01                  MVKH    .S1    3BA30000h, A3
  1180C5C0  6ABF1F03                  MVKH    .S2    3F7E0000h, B6
  1180C5C4  029E0C02                  MPYSP   .M2X   B4, A3, B4
  1180C5C8  02CE9402                  MPYSP   .M2    B6, B5, B5
  1180C5CC  00400000                  NOP            3
  1180C5D0  1A821402                  ADDSP   .L2    B4, B5, B4
  1180C5D4  00400000                  NOP            3
  1180C5D8  7E220002                  STW     .D2    B4, *B14(88h)  ; XREF OUT: 0x1182D590:dword_1182D590
  1180C5DC  629E1000                  CMPGTSP .S2X   B4, A4, B0
  1180C5E0  7C1C0032            [!B0] STW     .D2    A4, *B14(70h)  ; XREF OUT: 0x1182D578:dword_1182D578
  1180C5E4  D81F1022            [B0]  MV      .L1X   B4, A4
  1180C5E8  7C1C0022            [B0]  STW     .D2    A4, *B14(70h)  ; XREF OUT: 0x1182D578:dword_1182D578
  1180C5EC  6E200002                  LDW     .D2    *B14(80h), B4  ; XREF OUT: 0x1182D588:dword_1182D588
  1180C5F0  18929001                  ADDSP   .L1X   A4, B4, A3
  1180C5F4  6E218002                  LDW     .D2    *B14(84h), B5  ; XREF OUT: 0x1182D58C:dword_1182D58C
  1180C5F8  5A201402                  ADD     .L2    1, B5, B4
  1180C5FC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180C600  DA081500                  CMPGT   .L2    8, B5, B0
  1180C604  21812420            [B0]  BNOP    .S1    loc_1180C690, 4  ; XREF OUT: 0x1180C690:loc_1180C690
  1180C608  7C208021          ||[B0]  STW     .D2    A3, *B14(80h)  ; XREF OUT: 0x1182D588:dword_1182D588
  1180C60C  7E210022            [B0]  STW     .D2    B4, *B14(84h)  ; XREF OUT: 0x1182D58C:dword_1182D58C
  1180C610  A866E602                  MVK     .S1    0FFFFCCCDh, A5
  1180C614  68569F02                  MVKH    .S1    3EAC0000h, A5
  1180C618  00AE8C01                  MPYSP   .M1    A5, A3, A3
  1180C61C  5AA30002                  MVK     .L2    0, B4
  1180C620  6AC02202                  MVKH    .S2    45800000h, B4
  1180C624  2800820F                  MVK     .S1    400h, A31
  1180C628  00000000                  NOP
  1180C62C  029E0C02                  MPYSP   .M2X   B4, A3, B4
  1180C630  00400000                  NOP            3
  1180C634  7A011002                  SPTRUNC .L2    B4, B4
  1180C638  00600000                  NOP            4
  1180C63C  F8F81300                  CMPGT   .L1X   A31, B4, A0
  1180C640  AAFF01D2            [!A0] MVK     .S2    3FFh, B4
  1180C644  283CB001                  MVK     .S1    6078h, A3
  1180C648  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816078:unk_11816078
  1180C64C  C6A1                      MV      .L1    A3, A5
  1180C64E  BCA2                      LDHU    .D1    *A5(0Ah), A3
  1180C650  0AD61203                  EXTU    .S2    B4, 22, 22, B6
  1180C654  134A                      MVK     .S2    10, B4
  1180C656  C192                      ADD     .L2X   B4, A5, B4
  1180C658  00000000                  NOP
  1180C65C  000002E5          .fphead n, l, W, BU, nobr, nosat, 0101000b
  1180C660  C8098C01                  CLR     .S1    A3, 0, 9, A3
  1180C664  F87F9801                  OR      .L1X   A3, B6, A3
  1180C668  D4029001                  STH     .D2    A3, *B4
  1180C66C  04229601                  LDHU    .D1    *A5(22h), A3
  1180C670  C27E9002                  ADDAD   .D2    B4, 3, B5
  1180C674  00400000                  NOP            3
  1180C678  C8098C01                  CLR     .S1    A3, 0, 9, A3
  1180C67C  00000000                  NOP
  1180C680  FADF0C02                  OR      .L2X   B6, A3, B4
  1180C684  C512                      STH     .D2    B4, *B5
  1180C686  C783                      MV      .L2    B7, B4
  1180C688  7E210002                  STW     .D2    B4, *B14(84h)  ; XREF OUT: 0x1182D58C:dword_1182D58C
  1180C68C  7E208003                  STW     .D2    B7, *B14(80h)  ; XREF OUT: 0x1182D588:dword_1182D588
loc_1180C690:
  ; XREF IN: 0x1180C604(Code_Near_Jump)
  1180C690  C673                      MV      .L1X   B7, A3
  1180C692  2706              ||      MVK     .L2    0, B4
  1180C694  88FF8F01                  SET     .S1    A3, 31, 31, A3
  1180C698  F98D8C01                  XOR     .L1    A4, A3, A3
  1180C69C  000142E2          .fphead n, l, W, BU, nobr, nosat, 0010010b
  1180C6A0  104C1100          ||      B       .S1    sub_11815100  ; XREF OUT: 0x11815100:sub_11815100
  1180C6A4  6AF82002                  MVKH    .S2    41F00000h, B4
  1180C6A8  029E0C02                  MPYSP   .M2X   B4, A3, B4
  1180C6AC  58A30002                  MVK     .L1    0, A4
  1180C6B0  68902002                  MVKH    .S1    41200000h, A4
  1180C6B4  62018601                  ADDKPC  .S2    loc_1180C6B8, B3, 0  ; XREF OUT: 0x1180C6B8:loc_1180C6B8
loc_1180C6B8:
  ; XREF IN: 0x1180C6B4(Code_Near_Jump)
  1180C6B8  7C1D0002                  STW     .D2    A4, *B14(74h)  ; XREF OUT: 0x1182D57C:dword_1182D57C
  1180C6BC  6E030002                  LDW     .D2    *B14(0Ch), B4  ; XREF OUT: 0x1182D514:dword_1182D514
  1180C6C0  00600000                  NOP            4
  1180C6C4  009E9001                  MPYSP   .M1X   A4, B4, A3
  1180C6C8  00400000                  NOP            3
  1180C6CC  008E0C02                  MPYSP   .M1    A4, A3, A4
loc_1180C6D0:
  ; XREF IN: 0x1180C2E8(Code_Near_Jump)
  1180C6D0  E6D2BE01                  LDW     .D2    *++B15(58h), B3
  1180C6D4  6E6C                      NOP            4
  1180C6D6  EFA1                      BNOP    .S2    B3, 5
