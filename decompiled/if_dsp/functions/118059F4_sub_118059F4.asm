; ============================================================================
; Function: sub_118059F4
; Address:  0x118059F4 - 0x11805B2C (size=312 bytes, chunks=1)
; ============================================================================

sub_118059F4:
  118059F4  6E990002                  LDW     .D2    *B14(264h), B4  ; XREF OUT: 0x1182D76C:dword_1182D76C
  118059F8  7E980002                  STW     .D2    B4, *B14(260h)  ; XREF OUT: 0x1182D768:dword_1182D768
  118059FC  000050E0          .fphead p, l, W, BU, nobr, nosat, 0000010b
  11805A00  2822B001                  MVK     .S1    6044h, A3
  11805A04  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816044:unk_11816044
  11805A08  64028C01                  LDW     .D1    *A3, A3
  11805A0C  58EF8D01                  AND     .L1    15, A3, A3
  11805A10  D90B8D00                  CMPLTU  .L1    8, A3, A1
  11805A14  A0E10E02          ||      ADD     .S1    -9, A3, A4
  11805A18  930D0090            [!A1] B       .S2    loc_11805A6C  ; XREF OUT: 0x11805A6C:loc_11805A6C
  11805A1C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11805A20  D94B1000          ||      CMPLTU  .L1    2, A4, A0
  11805A24  A1810E82          ||[A1]  ADD     .S1    -0Ch, A3, A4
  11805A28  D640              ||      MV      .D1    A1, A2
  11805A2A  C710                      MV      .L2X   A1, B0
  11805A2C  D92B9080          ||[A1]  CMPLTU  .L1    1, A4, A1
  11805A30  29026F02          ||      MVK     .S1    0FFFFDE04h, A4
  11805A34  402000B0          ||[!A2] MVK     .D1    1, A0
  11805A38  931000D0            [!A0] B       .S2    loc_11805AA4  ; XREF OUT: 0x11805AA4:loc_11805AA4
  11805A3C  200080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11805A40  68C10802          ||      MVKH    .S1    11820000h, A4  ; XREF OUT: 0x1182DE04:off_1182DE04
  11805A44  646A9031            [!B0] LDW     .D1    *A4[A3], A3
  11805A48  6E2C                      NOP            2
  11805A4A  6E2C                      NOP            2
  11805A4C  91090090            [!A1] B       .S1    loc_11805A8C  ; XREF OUT: 0x11805A8C:loc_11805A8C
  11805A50  58408E01          ||      SUB     .L1    A3, 14, A3
  11805A54  D82B0C00                  CMPLTU  .L1    1, A3, A0
  11805A58  58A30490            [!A1] MVK     .L1    1, A0
  11805A5C  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11805A60  204105D0            [!A0] BNOP    .S1    loc_11805A74, 2  ; XREF OUT: 0x11805A74:loc_11805A74
  11805A64  204132C0            [A0]  BNOP    .S1    loc_11805B28, 2  ; XREF OUT: 0x11805B28:loc_11805B28
  11805A68  00400000                  NOP            3
loc_11805A6C:
  ; XREF IN: 0x11805A18(Code_Near_Jump)
  11805A6C  00200000                  NOP            2
  11805A70  62B38C00                  BNOP    .S2X   A3, 5  ; XREF OUT: 0x11805AAE:loc_11805AAE, 0x11805ABA:loc_11805ABA, 0x11805ACA:loc_11805ACA, 0x11805AD6:loc_11805AD6
loc_11805A74:
  ; XREF IN: 0x11805A60(Code_Near_Jump)
  11805A74  5AA30002                  MVK     .L2    0, B4
  11805A78  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11805A7C  AA991902                  MVK     .S2    3333h, B4
  11805A80  EA591F02                  MVKH    .S2    3EB30000h, B4
  11805A84  7E980002                  STW     .D2    B4, *B14(260h)  ; XREF OUT: 0x1182D768:dword_1182D768
  11805A88  20A12A00                  BNOP    .S1    loc_11805B28, 5  ; XREF OUT: 0x11805B28:loc_11805B28
loc_11805A8C:
  ; XREF IN: 0x11805A4C(Code_Near_Jump)
  11805A8C  5AA30002                  MVK     .L2    0, B4
  11805A90  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11805A94  5AA30002                  MVK     .L2    0, B4
  11805A98  6A401F02                  MVKH    .S2    3E800000h, B4
  11805A9C  7E980002                  STW     .D2    B4, *B14(260h)  ; XREF OUT: 0x1182D768:dword_1182D768
  11805AA0  20A14400                  BNOP    .S1    loc_11805B28, 5  ; XREF OUT: 0x11805B28:loc_11805B28
loc_11805AA4:
  ; XREF IN: 0x11805A38(Code_Near_Jump)
  11805AA4  5AA30002                  MVK     .L2    0, B4
  11805AA8  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11805AAC  0AD1                      BNOP    .S1    loc_11805B28, 5  ; XREF OUT: 0x11805B28:loc_11805B28
loc_11805AAE:
  ; XREF IN: 0x11805A70(Code_Near_Jump), 0x1182DE24(Data_Offset)
  11805AAE  2706                      MVK     .L2    0, B4
  11805AB0  6AC01E02                  MVKH    .S2    3D800000h, B4
  11805AB4  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11805AB8  0AD1                      BNOP    .S1    loc_11805B28, 5  ; XREF OUT: 0x11805B28:loc_11805B28
loc_11805ABA:
  ; XREF IN: 0x11805A70(Code_Near_Jump), 0x1182DE20(Data_Offset)
  11805ABA  2706                      MVK     .L2    0, B4
  11805ABC  008000E9          .fphead n, l, W, BU, br, nosat, 1001000b
  11805AC0  8A3D1302                  SET     .S2    B4, 25, 29, B4
  11805AC4  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11805AC8  0AAD                      BNOP    .S1    loc_11805B28, 5  ; XREF OUT: 0x11805B28:loc_11805B28
loc_11805ACA:
  ; XREF IN: 0x11805A70(Code_Near_Jump), 0x1182DE1C(Data_Offset)
  11805ACA  2706                      MVK     .L2    0, B4
  11805ACC  6A201F02                  MVKH    .S2    3E400000h, B4
  11805AD0  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11805AD4  0AAD                      BNOP    .S1    loc_11805B28, 5  ; XREF OUT: 0x11805B28:loc_11805B28
loc_11805AD6:
  ; XREF IN: 0x11805A70(Code_Near_Jump), 0x1182DE18(Data_Offset)
  11805AD6  2706                      MVK     .L2    0, B4
  11805AD8  6A401F02                  MVKH    .S2    3E800000h, B4
  11805ADC  008080E4          .fphead n, l, W, BU, br, nosat, 0100100b
  11805AE0  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11805AE4  0AA9                      BNOP    .S1    loc_11805B28, 5  ; XREF OUT: 0x11805B28:loc_11805B28
loc_11805AE6:
  ; XREF IN: 0x11805A70(Code_Near_Jump), 0x1182DE14(Data_Offset)
  11805AE6  2706                      MVK     .L2    0, B4
  11805AE8  6A601F02                  MVKH    .S2    3EC00000h, B4
  11805AEC  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11805AF0  0AA9                      BNOP    .S1    loc_11805B28, 5  ; XREF OUT: 0x11805B28:loc_11805B28
loc_11805AF2:
  ; XREF IN: 0x11805A70(Code_Near_Jump), 0x1182DE10(Data_Offset)
  11805AF2  2706                      MVK     .L2    0, B4
  11805AF4  8A1D1302                  SET     .S2    B4, 24, 29, B4
  11805AF8  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11805AFC  008040E2          .fphead n, l, W, BU, br, nosat, 0010010b
  11805B00  0AA5                      BNOP    .S1    loc_11805B28, 5  ; XREF OUT: 0x11805B28:loc_11805B28
loc_11805B02:
  ; XREF IN: 0x11805A70(Code_Near_Jump), 0x1182DE0C(Data_Offset)
  11805B02  2706                      MVK     .L2    0, B4
  11805B04  6A901F02                  MVKH    .S2    3F200000h, B4
  11805B08  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11805B0C  0AA5                      BNOP    .S1    loc_11805B28, 5  ; XREF OUT: 0x11805B28:loc_11805B28
loc_11805B0E:
  ; XREF IN: 0x11805A70(Code_Near_Jump), 0x1182DE08(Data_Offset)
  11805B0E  2706                      MVK     .L2    0, B4
  11805B10  6AA01F02                  MVKH    .S2    3F400000h, B4
  11805B14  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11805B18  0AA5                      BNOP    .S1    loc_11805B28, 5  ; XREF OUT: 0x11805B28:loc_11805B28
loc_11805B1A:
  ; XREF IN: 0x11805A70(Code_Near_Jump), 0x1182DE04(Data_Offset)
  11805B1A  2706                      MVK     .L2    0, B4
  11805B1C  008020E9          .fphead n, l, W, BU, br, nosat, 1001001b
  11805B20  8AFD1202                  SET     .S2    B4, 23, 29, B4
  11805B24  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
loc_11805B28:
  ; XREF IN: 0x11805A64(Code_Near_Jump), 0x11805A88(Code_Near_Jump), 0x11805AA0(Code_Near_Jump), 0x11805AAC(Code_Near_Jump), 0x11805AB8(Code_Near_Jump), 0x11805AC8(Code_Near_Jump), 0x11805AD4(Code_Near_Jump), 0x11805AE4(Code_Near_Jump), ... (+4)
  11805B28  62A38C00                  BNOP    .S2    B3, 5
