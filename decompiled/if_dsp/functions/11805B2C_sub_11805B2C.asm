; ============================================================================
; Function: sub_11805B2C
; Address:  0x11805B2C - 0x11805C74 (size=328 bytes, chunks=1)
; ============================================================================

sub_11805B2C:
  ; XREF IN: 0x118169C8(Data_Offset), 0x1182B778(Data_Offset)
  11805B2C  2822B002                  MVK     .S1    6044h, A5
  11805B30  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x11816044:unk_11816044
  11805B34  64029401                  LDW     .D1    *A5, A3
  11805B38  2A6E3602                  MVK     .S2    6CDCh, B4
  11805B3C  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816CDC:unk_11816CDC
  11805B40  6E2C                      NOP            2
  11805B42  3500                      STW     .D2    A3, *B4
  11805B44  74021402                  STW     .D1    A4, *A5
  11805B48  59EF0D02                  AND     .L1    15, A3, A4
  11805B4C  A0E79101          ||      AND     .S1    15, A4, A3
  11805B50  E885                      CMPEQ   .L1    A4, A3, A0
  11805B52  2AE6                [A0]  BNOP    .S1    loc_11805C70, 5  ; XREF OUT: 0x11805C70:loc_11805C70
  11805B54  6E990002                  LDW     .D2    *B14(264h), B4  ; XREF OUT: 0x1182D76C:dword_1182D76C
  11805B58  7E980002                  STW     .D2    B4, *B14(260h)  ; XREF OUT: 0x1182D768:dword_1182D768
  11805B5C  008030E2          .fphead p, l, W, BU, br, nosat, 0010001b
  11805B60  A1E10E02                  ADD     .S1    -9, A3, A4
  11805B64  D90B8D00          ||      CMPLTU  .L1    8, A3, A1
  11805B68  DA1F0C02          ||      MV      .L2X   A3, B4
  11805B6C  5B809282            [A1]  SUB     .L2    B4, 12, B5
  11805B70  910A0090          ||[!A1] B       .S1    loc_11805BB4  ; XREF OUT: 0x11805BB4:loc_11805BB4
  11805B74  D84B1000          ||      CMPLTU  .L1    2, A4, A0
  11805B78  DB2B9480            [A1]  CMPLTU  .L2    1, B5, B1
  11805B7C  2B14EF02          ||      MVK     .S2    0FFFFDE28h, B5
  11805B80  58A30490          ||[!A1] MVK     .L1    1, A0
  11805B84  910D00D0            [!A0] B       .S1    loc_11805BEC  ; XREF OUT: 0x11805BEC:loc_11805BEC
  11805B88  6AC18802          ||      MVKH    .S2    11820000h, B5  ; XREF OUT: 0x1182DE28:off_1182DE28
  11805B8C  E68A1492            [!A1] LDW     .D2    *B5[B4], B4
  11805B90  6E2C                      NOP            2
  11805B92  EF68                [!A0] MVK     .S2    1, B1
  11805B94  5A4012C2          ||[A0]  SUB     .L2    B4, 14, B4
  11805B98  910A0050            [!B1] B       .S1    loc_11805BD4  ; XREF OUT: 0x11805BD4:loc_11805BD4
  11805B9C  000200E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11805BA0  DA2B10C0          ||[A0]  CMPLTU  .L2    1, B4, B0
  11805BA4  5AA30450            [!B1] MVK     .L2    1, B0
  11805BA8  20610C30            [!B0] BNOP    .S1    loc_11805BB8, 3  ; XREF OUT: 0x11805BB8:loc_11805BB8
  11805BAC  20216820            [B0]  BNOP    .S1    loc_11805C70, 1  ; XREF OUT: 0x11805C70:loc_11805C70
  11805BB0  00600000                  NOP            4
loc_11805BB4:
  ; XREF IN: 0x11805B70(Code_Near_Jump)
  11805BB4  6E2C                      NOP            2
  11805BB6  6FA2                      BNOP    .S2    B4, 5  ; XREF OUT: 0x11805BF6:loc_11805BF6, 0x11805C06:loc_11805C06, 0x11805C12:loc_11805C12, 0x11805C22:loc_11805C22
loc_11805BB8:
  ; XREF IN: 0x11805BA8(Code_Near_Jump)
  11805BB8  5AA30002                  MVK     .L2    0, B4
  11805BBC  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11805BC0  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11805BC4  AA991902                  MVK     .S2    3333h, B4
  11805BC8  EA591F02                  MVKH    .S2    3EB30000h, B4
  11805BCC  7E980002                  STW     .D2    B4, *B14(260h)  ; XREF OUT: 0x1182D768:dword_1182D768
  11805BD0  20A12C00                  BNOP    .S1    loc_11805C70, 5  ; XREF OUT: 0x11805C70:loc_11805C70
loc_11805BD4:
  ; XREF IN: 0x11805B98(Code_Near_Jump)
  11805BD4  5AA30002                  MVK     .L2    0, B4
  11805BD8  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11805BDC  5AA30002                  MVK     .L2    0, B4
  11805BE0  6A401F02                  MVKH    .S2    3E800000h, B4
  11805BE4  7E980002                  STW     .D2    B4, *B14(260h)  ; XREF OUT: 0x1182D768:dword_1182D768
  11805BE8  20A14800                  BNOP    .S1    loc_11805C70, 5  ; XREF OUT: 0x11805C70:loc_11805C70
loc_11805BEC:
  ; XREF IN: 0x11805B84(Code_Near_Jump)
  11805BEC  5AA30002                  MVK     .L2    0, B4
  11805BF0  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11805BF4  0AD2                      BNOP    .S1    loc_11805C70, 5  ; XREF OUT: 0x11805C70:loc_11805C70
loc_11805BF6:
  ; XREF IN: 0x11805BB6(Code_Near_Jump), 0x1182DE48(Data_Offset)
  11805BF6  2706                      MVK     .L2    0, B4
  11805BF8  6AC01E02                  MVKH    .S2    3D800000h, B4
  11805BFC  008000E4          .fphead n, l, W, BU, br, nosat, 0100000b
  11805C00  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11805C04  0AAE                      BNOP    .S1    loc_11805C70, 5  ; XREF OUT: 0x11805C70:loc_11805C70
loc_11805C06:
  ; XREF IN: 0x11805BB6(Code_Near_Jump), 0x1182DE44(Data_Offset)
  11805C06  2706                      MVK     .L2    0, B4
  11805C08  8A3D1302                  SET     .S2    B4, 25, 29, B4
  11805C0C  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11805C10  0AAE                      BNOP    .S1    loc_11805C70, 5  ; XREF OUT: 0x11805C70:loc_11805C70
loc_11805C12:
  ; XREF IN: 0x11805BB6(Code_Near_Jump), 0x1182DE40(Data_Offset)
  11805C12  2706                      MVK     .L2    0, B4
  11805C14  6A201F02                  MVKH    .S2    3E400000h, B4
  11805C18  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11805C1C  008040E2          .fphead n, l, W, BU, br, nosat, 0010010b
  11805C20  0AAA                      BNOP    .S1    loc_11805C70, 5  ; XREF OUT: 0x11805C70:loc_11805C70
loc_11805C22:
  ; XREF IN: 0x11805BB6(Code_Near_Jump), 0x1182DE3C(Data_Offset)
  11805C22  2706                      MVK     .L2    0, B4
  11805C24  6A401F02                  MVKH    .S2    3E800000h, B4
  11805C28  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11805C2C  0AAA                      BNOP    .S1    loc_11805C70, 5  ; XREF OUT: 0x11805C70:loc_11805C70
loc_11805C2E:
  ; XREF IN: 0x11805BB6(Code_Near_Jump), 0x1182DE38(Data_Offset)
  11805C2E  2706                      MVK     .L2    0, B4
  11805C30  6A601F02                  MVKH    .S2    3EC00000h, B4
  11805C34  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11805C38  0AAA                      BNOP    .S1    loc_11805C70, 5  ; XREF OUT: 0x11805C70:loc_11805C70
loc_11805C3A:
  ; XREF IN: 0x11805BB6(Code_Near_Jump), 0x1182DE34(Data_Offset)
  11805C3A  2706                      MVK     .L2    0, B4
  11805C3C  008020E9          .fphead n, l, W, BU, br, nosat, 1001001b
  11805C40  8A1D1302                  SET     .S2    B4, 24, 29, B4
  11805C44  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11805C48  0AA6                      BNOP    .S1    loc_11805C70, 5  ; XREF OUT: 0x11805C70:loc_11805C70
loc_11805C4A:
  ; XREF IN: 0x11805BB6(Code_Near_Jump), 0x1182DE30(Data_Offset)
  11805C4A  2706                      MVK     .L2    0, B4
  11805C4C  6A901F02                  MVKH    .S2    3F200000h, B4
  11805C50  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11805C54  0AA6                      BNOP    .S1    loc_11805C70, 5  ; XREF OUT: 0x11805C70:loc_11805C70
loc_11805C56:
  ; XREF IN: 0x11805BB6(Code_Near_Jump), 0x1182DE2C(Data_Offset)
  11805C56  2706                      MVK     .L2    0, B4
  11805C58  6AA01F02                  MVKH    .S2    3F400000h, B4
  11805C5C  008080E4          .fphead n, l, W, BU, br, nosat, 0100100b
  11805C60  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11805C64  0AA2                      BNOP    .S1    loc_11805C70, 5  ; XREF OUT: 0x11805C70:loc_11805C70
loc_11805C66:
  ; XREF IN: 0x11805BB6(Code_Near_Jump), 0x1182DE28(Data_Offset)
  11805C66  2706                      MVK     .L2    0, B4
  11805C68  8AFD1202                  SET     .S2    B4, 23, 29, B4
  11805C6C  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
loc_11805C70:
  ; XREF IN: 0x11805B52(Code_Near_Jump), 0x11805BAC(Code_Near_Jump), 0x11805BD0(Code_Near_Jump), 0x11805BE8(Code_Near_Jump), 0x11805BF4(Code_Near_Jump), 0x11805C04(Code_Near_Jump), 0x11805C10(Code_Near_Jump), 0x11805C20(Code_Near_Jump), ... (+5)
  11805C70  62A38C00                  BNOP    .S2    B3, 5
