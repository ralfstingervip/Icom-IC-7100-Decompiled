; ============================================================================
; Function: sub_11801B14
; Address:  0x11801B14 - 0x11801DC4 (size=688 bytes, chunks=1)
; Callers (1):
;   <- 0x11802144 (sub_11802094) [Code_Near_Call]
; Callees (1):
;   -> 0x118004D8 (sub_118004D8) [Code_Near_Call]
; ============================================================================

sub_11801B14:
  ; XREF IN: 0x11802144(Code_Near_Call)
  11801B14  F6D4BC01                  STW     .D2    B3, *B15--(18h)
  11801B18  F4A23C05                  STW     .D2    A10, *B15(14h)
  11801B1C  0000E0E1          .fphead n, l, W, BU, nobr, nosat, 0001111b
  11801B20  2908B001                  MVK     .S1    6010h, A3
  11801B24  6E340100          ||      LDW     .D2    *B14(4D0h), B0  ; XREF OUT: 0x1182D9D8:dword_1182D9D8
  11801B28  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816010:unk_11816010
  11801B2C  64028C02                  LDW     .D1    *A3, A5
  11801B30  2726                      MVK     .L2    1, B4
  11801B32  6E2C                      NOP            2
  11801B34  7E340132            [!B0] STW     .D2    B4, *B14(4D0h)  ; XREF OUT: 0x1182D9D8:dword_1182D9D8
  11801B38  598F9501                  AND     .L1    12, A5, A3
  11801B3C  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11801B40  A0671402          ||      AND     .S1    3, A5, A4
  11801B44  B081                      ADD     .L1    A4, A3, A3
  11801B46  E279                      EXTU    .S1    A3, 24, 24, A3
  11801B48  28B41102                  MVK     .S1    2368h, A4
  11801B4C  68C10802                  MVKH    .S1    11820000h, A4  ; XREF OUT: 0x11822368:flt_11822368
  11801B50  666A1008                  LDW     .D1    *A4[A3], B16
  11801B54  2A16CF08                  MVK     .S2    0FFFF9E2Ch, B17
  11801B58  EAC08808                  MVKH    .S2    11810000h, B17  ; XREF OUT: 0x11819E2C:unk_11819E2C
  11801B5C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11801B60  00200000                  NOP            2
  11801B64  F6024408                  STW     .D2    B16, *B17
  11801B68  08181502                  EXTU    .S1    A5, 8, 24, A4
  11801B6C  A00C1200                  SHL     .S1    A4, 10h, A0
  11801B70  20A13AC0            [A0]  BNOP    .S1    loc_11801C48, 5  ; XREF OUT: 0x11801C48:loc_11801C48
  11801B74  2855EF03                  MVK     .S1    0FFFFDEAAh, A7
  11801B78  28E36503                  MVK     .S1    0FFFFCBC6h, A6
  11801B7C  28984E02                  MVK     .S1    0FFFF9D30h, A4
  11801B80  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11819D30:unk_11819D30
  11801B84  6888DE03                  MVKH    .S1    0BD100000h, A7
  11801B88  E8A25E03                  MVKH    .S1    0BD450000h, A6
  11801B8C  44031003                  STDW    .D1    A7:A6, *A4
  11801B90  2A55EF02                  MVK     .S2    0FFFFDEAAh, B5
  11801B94  2AE36502                  MVK     .S2    0FFFFCBC6h, B4
  11801B98  6A889E02                  MVKH    .S2    3D100000h, B5
  11801B9C  EAA21E02                  MVKH    .S2    3D450000h, B4
  11801BA0  4430                      STDW    .D1    B5:B4, *A4(8)
  11801BA2  82E5                      SHL     .S1    A3, 7, A3
  11801BA4  5A804702          ||      SUB     .L2    B17, 4, B4
  11801BA8  E6029004                  LDW     .D2    *B4, B9
  11801BAC  2A586603                  MVK     .S2    0FFFFCCB0h, B6
  11801BB0  28408002                  MVK     .S1    80h, A5
  11801BB4  EAC00803                  MVKH    .S2    11810000h, B6  ; XREF OUT: 0x1181CCB0:flt_1181CCB0
  11801BB8  2A7E8003                  MVK     .S2    0FCh, B7
  11801BBC  020024E0          .fphead n, l, DW/NDW, W, nobr, nosat, 0000001b
  11801BC0  FBC0A402                  SUB     .L2    B6, B9, B5
  11801BC4  E2251902          ||      SUB     .S2    B9, B6, B4
  11801BC8  C199                      SUB     .L2X   B4, A3, B4
  11801BCA  C072                      ADD     .L1X   A3, B5, A4
  11801BCC  FB8A1C02          ||      CMPLT   .L2    B4, B7, B4
  11801BD0  E2D18C02          ||      ADD     .S2X   B6, A3, B5
  11801BD4  F88A1402                  CMPLT   .L1    A4, A5, A4
  11801BD8  0896                      AND     .L1X   A4, B4, A0
  11801BDA  270E              ||      MVK     .L2    8, B4
  11801BDC  201080E8          .fphead n, l, W, BU, nobr, nosat, 1000100b
  11801BE0  3A48                [!A0] BNOP    .S1    loc_11801C20, 2  ; XREF OUT: 0x11801C20:loc_11801C20
  11801BE2  4073              ||      ADD     .L1X   A3, B6, A4
  11801BE4  87C4              ||      MV      .L2    B9, B6
  11801BE6  46B2                      MV      .L1X   B4, A5
  11801BE8  5AC013D2            [!A0] SUB     .L2    B4, 2, B4
  11801BEC  8674                      MV      .L1X   B9, A3
  11801BEE  C6D2                      MV      .L1X   B5, A6
  11801BF0  01400010          ||      DINT
  11801BF4  5AF01700          ||      SUB     .L2X   B5, 1, B0
loc_11801BF8:
  ; XREF IN: 0x11801C04(Code_Near_Jump)
  11801BF8  4C2D                      LDDW    .D1    *A6++(10h), A5:A4
  11801BFA  6E6C                      NOP            4
  11801BFC  838064E9          .fphead n, l, DW/NDW, W, br, nosat, 1001011b
  11801C00  74578C02                  STNDW   .D1    A5:A4, *A3++(10h)
  11801C04  23D07F20            [B0]  BDEC    .S2    loc_11801BF8, B0  ; XREF OUT: 0x11801BF8:loc_11801BF8
  11801C08  64211802          ||      LDDW    .D1    *-A6(8), A5:A4
  11801C0C  00600000                  NOP            4
  11801C10  74218C02                  STNDW   .D1    A5:A4, *-A3(8)
  11801C14  21A15600                  BNOP    .S1    loc_11801D58, 5  ; XREF OUT: 0x11801D58:loc_11801D58
  11801C18  01600010          ||      RINT
  11801C1C  00000000          ||      NOP
loc_11801C20:
  ; XREF IN: 0x11801BE0(Code_Near_Jump)
  11801C20  670D                      SPLOOPD        3
  11801C22  47F2              ||      MV      .L2X   A4, B7
  11801C24  6FDA              ||      MVC     .S2    B4, ILC
  11801C26  CD3D                      LDDW    .D2    *B7++(10h), B5:B4
  11801C28  6E0C                      NOP
  11801C2A  672C                      SPMASK         1
  11801C2C  6006              ||      ADD     .L1    8, A4, A6
  11801C2E  4C2D                      LDDW    .D1    *A6++(10h), A5:A4
  11801C30  6E0C                      NOP
  11801C32  672C                      SPMASK         1
  11801C34  3017              ||      ADD     .L1X   8, B6, A3
  11801C36  6E0C                      NOP
  11801C38  553D                      STNDW   .D2    B5:B4, *B6++(4)
  11801C3A  661C                      SPKERNEL        0,0
  11801C3C  2322E4EF          .fphead n, l, DW/NDW, W, nobr, nosat, 1111111b
  11801C40  74578C02          ||      STNDW   .D1    A5:A4, *A3++(10h)
  11801C44  22A14600                  BNOP    .S2    loc_11801D58, 5  ; XREF OUT: 0x11801D58:loc_11801D58
loc_11801C48:
  ; XREF IN: 0x11801B70(Code_Near_Jump)
  11801C48  28984E02                  MVK     .S1    0FFFF9D30h, A4
  11801C4C  2855EF03                  MVK     .S1    0FFFFDEAAh, A7
  11801C50  28E36503                  MVK     .S1    0FFFFCBC6h, A6
  11801C54  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11819D30:unk_11819D30
  11801C58  68889E03                  MVKH    .S1    3D100000h, A7
  11801C5C  E8A25E03                  MVKH    .S1    0BD450000h, A6
  11801C60  44031003                  STDW    .D1    A7:A6, *A4
  11801C64  2A55EF02                  MVK     .S2    0FFFFDEAAh, B5
  11801C68  2AE36502                  MVK     .S2    0FFFFCBC6h, B4
  11801C6C  6A88DE02                  MVKH    .S2    0BD100000h, B5
  11801C70  EAA21E02                  MVKH    .S2    3D450000h, B4
  11801C74  46231002                  STDW    .D1    B5:B4, *A4(8)
  11801C78  A1EC8C02                  SHL     .S1    A3, 7, A5
  11801C7C  5A804702          ||      SUB     .L2    B17, 4, B4
  11801C80  E6029004                  LDW     .D2    *B4, B9
  11801C84  2A58E603                  MVK     .S2    0FFFFCCB0h, B7
  11801C88  28400002                  MVK     .S1    80h, A4
  11801C8C  EAC08803                  MVKH    .S2    11810000h, B7  ; XREF OUT: 0x1181CCB0:flt_1181CCB0
  11801C90  2A7E0003                  MVK     .S2    0FCh, B6
  11801C94  FBE0A402                  SUB     .L2    B7, B9, B5
  11801C98  E2251D02          ||      SUB     .S2    B9, B7, B4
  11801C9C  FA901402                  SUB     .L2X   B4, A5, B4
  11801CA0  B0B2                      ADD     .L1X   A5, B5, A3
  11801CA2  DBF2              ||      ADD     .S2X   B7, A5, B5
  11801CA4  FB8A1802          ||      CMPLT   .L2    B4, B6, B4
  11801CA8  97C4              ||      MV      .D2    B9, B6
  11801CAA  CAB3                      ADD     .S1X   A5, B7, A4
  11801CAC  F96A9001          ||      CMPLT   .L1    A3, A4, A3
  11801CB0  40008102          ||      MVK     .D1    8, A5
  11801CB4  0876                      AND     .L1X   A3, B4, A0
  11801CB6  C792                      MV      .L2X   A5, B4
  11801CB8  218136D0          ||[!A0] BNOP    .S1    loc_11801D0C, 4  ; XREF OUT: 0x11801D0C:loc_11801D0C
  11801CBC  2308A0E4          .fphead n, l, W, BU, nobr, nosat, 0100101b
  11801CC0  D81FA401          ||      MV      .L1X   B9, A3
  11801CC4  5AC013D2            [!A0] SUB     .L2    B4, 2, B4
  11801CC8  81FE                      ADD     .L2X   -1, A5, B0
  11801CCA  C6D2              ||      MV      .L1X   B5, A6
  11801CCC  00400010          ||      DINT
loc_11801CD0:
  ; XREF IN: 0x11801CEC(Code_Near_Jump)
  11801CD0  64571802                  LDDW    .D1    *A6++(10h), A5:A4
  11801CD4  6E0C                      NOP
  11801CD6  2706                      MVK     .L2    0, B4
  11801CD8  23FA                      SET     .S2    B4, 31, 31, B4
  11801CDA  6E0C                      NOP
  11801CDC  300080EC          .fphead n, l, W, BU, nobr, nosat, 1100100b
  11801CE0  F8BD9002                  XOR     .L1X   A5, B4, A5
  11801CE4  74578C02                  STNDW   .D1    A5:A4, *A3++(10h)
  11801CE8  64211802                  LDDW    .D1    *-A6(8), A5:A4
  11801CEC  22907F20            [B0]  BDEC    .S2    loc_11801CD0, B0  ; XREF OUT: 0x11801CD0:loc_11801CD0
  11801CF0  6E0C                      NOP
  11801CF2  2606                      MVK     .L1    0, A4
  11801CF4  88FF9303                  SET     .S1    A4, 31, 31, A7
  11801CF8  F8AD9C02                  XOR     .L1    A5, A7, A5
  11801CFC  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11801D00  74218C02                  STNDW   .D1    A5:A4, *-A3(8)
  11801D04  21A11600                  BNOP    .S1    loc_11801D58, 5  ; XREF OUT: 0x11801D58:loc_11801D58
  11801D08  00600010          ||      RINT
loc_11801D0C:
  ; XREF IN: 0x11801CB8(Code_Near_Jump)
  11801D0C  01A00301                  SPLOOPD        3
  11801D10  DB1F9002          ||      MV      .L2X   A4, B5
  11801D14  59001104          ||      ADD     .L1    8, A4, A8
  11801D18  A3039006          ||      MVC     .S2    B4, ILC
  11801D1C  00000000          ||      NOP
  11801D20  E72C                      SPMASK         3
  11801D22  4637              ||      MV      .L1X   B6, A9
  11801D24  E7571403          ||      LDDW    .D2    *B5++(10h), B7:B6
  11801D28  65572003          ||      LDDW    .D1    *A8++(10h), A7:A6
  11801D2C  5A001904          ||      ADD     .L2    8, B6, B8
  11801D30  6E0C                      NOP
  11801D32  9202                      MVK     .S1    0, A5
  11801D34  88FF9701                  SET     .S1    A5, 31, 31, A3
  11801D38  2706                      MVK     .L2    0, B4
  11801D3A  4683                      MV      .L1    A6, A4
  11801D3C  032020EA          .fphead n, l, W, BU, nobr, nosat, 1010001b
  11801D40  8AFF1302          ||      SET     .S2    B4, 31, 31, B4
  11801D44  FAFD8C03                  XOR     .L2X   B7, A3, B7
  11801D48  F9FD9002                  XOR     .L1X   A7, B4, A5
  11801D4C  7657A403          ||      STNDW   .D1    B7:B6, *A9++(10h)
  11801D50  01400304                  SPKERNEL        2,0
  11801D54  F457A002          ||      STNDW   .D2    A5:A4, *B8++(10h)
loc_11801D58:
  ; XREF IN: 0x11801C14(Code_Near_Jump), 0x11801C44(Code_Near_Jump), 0x11801D04(Code_Near_Jump)
  11801D58  F6423C08                  STW     .D2    B16, *B15(8)
  11801D5C  F622BC04                  STW     .D2    B9, *B15(4)
  11801D60  5A804402                  ADD     .L2    4, B17, B4
  11801D64  4D12                      LDH     .D2    *B4, B4
  11801D66  6E6C                      NOP            4
  11801D68  D6C23C02                  STH     .D2    B4, *B15(0Ch)
  11801D6C  10EFFC0F                  B       .S1    sub_118004D8  ; XREF OUT: 0x118004D8:sub_118004D8
  11801D70  5A803C02                  ADD     .L2    4, B15, B4
  11801D74  28844E05                  MVK     .S1    0FFFF9D08h, A10
  11801D78  E8C00805                  MVKH    .S1    11810000h, A10  ; XREF OUT: 0x11819D08:unk_11819D08
  11801D7C  000043E0          .fphead n, l, W, HU, nobr, nosat, 0000010b
  11801D80  D80F2802                  MV      .L1    A10, A4
  11801D84  62018201                  ADDKPC  .S2    loc_11801D88, B3, 0  ; XREF OUT: 0x11801D88:loc_11801D88
loc_11801D88:
  ; XREF IN: 0x11801D84(Code_Near_Jump)
  11801D88  0685                      MV      .L1    A10, A4
  11801D8A  3C02                      LDH     .D1    *A4, A3
  11801D8C  3382                      MVK     .S2    36, B4
  11801D8E  4192                      ADD     .L2X   B4, A4, B4
  11801D90  A606                      MVK     .L1    0, A5
  11801D92  2606                      MVK     .L1    0, A4
  11801D94  A611                      CMPLT   .L1    0, A3, A0
  11801D96  CEC1              ||      MV      .S1    A3, A6
  11801D98  21211AD0            [!A0] BNOP    .S1    loc_11801DB4, 1  ; XREF OUT: 0x11801DB4:loc_11801DB4
  11801D9C  000483E7          .fphead n, l, W, HU, nobr, nosat, 0111100b
  11801DA0  E40290C1          ||[A0]  LDW     .D2    *B4, A3
  11801DA4  A21398C6            [A0]  MVC     .S2    A6, ILC
  11801DA8  6E4C                      NOP            3
  11801DAA  660C                      SPLOOP         1
  11801DAC  74378C02                  STNDW   .D1    A5:A4, *A3++(8)
  11801DB0  00400308                  SPKERNEL        1,0
loc_11801DB4:
  ; XREF IN: 0x11801D98(Code_Near_Jump)
  11801DB4  E4A23C05                  LDW     .D2    *B15(14h), A10
  11801DB8  E6D2BC01                  LDW     .D2    *++B15(18h), B3
  11801DBC  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11801DC0  6E6C                      NOP            4
  11801DC2  EFA1                      BNOP    .S2    B3, 5
