; ============================================================================
; Function: sub_11802B88
; Address:  0x11802B88 - 0x11803EF0 (size=4968 bytes, chunks=1)
; Callees (7):
;   -> 0x118003C0 (sub_118003C0) [Code_Near_Call]
;   -> 0x118004D8 (sub_118004D8) [Code_Near_Call]
;   -> 0x11802894 (sub_11802894) [Code_Near_Call]
;   -> 0x1180082C (sub_1180082C) [Code_Near_Call]
;   -> 0x11815DE0 (sub_11815DE0) [Code_Near_Call]
;   -> 0x118029EC (sub_118029EC) [Code_Near_Call]
;   -> 0x11814880 (sub_11814880) [Code_Near_Call]
; ============================================================================

sub_11802B88:
  ; XREF IN: 0x11806ED0(Data_Offset), 0x11806F60(Data_Offset), 0x11806FA8(Data_Offset), 0x11806FF0(Data_Offset)
  11802B88  F727                      STW     .D2    A15, *B15--(8)
  11802B8A  7796                      STDW    .D2    B13:B12, *B15--(8)
  11802B8C  7795                      STDW    .D2    B11:B10, *B15--(8)
  11802B8E  F731                      STW     .D2    B3, *B15--(8)
  11802B90  7727                      STW     .D2    A14, *B15--(8)
  11802B92  7786                      STDW    .D2    A13:A12, *B15--(8)
  11802B94  C4353C05                  STDW    .D2    A11:A10, *B15--(8)
  11802B98  52D8FF07                  ADDK    .S2    -80, B15
  11802B9C  0000E0E3          .fphead n, l, W, BU, nobr, nosat, 0011111b
  11802BA0  4746                      MV      .L2    B4, B10
  11802BA2  4F76              ||      MV      .S2X   A4, B11
  11802BA4  6EC20000                  LDW     .D2    *B14(308h), B0  ; XREF OUT: 0x1182D810:dword_1182D810
  11802BA8  6E6C                      NOP            4
  11802BAA  67EA                [!B0] MVK     .L2    1, B4
  11802BAC  20813820          ||[B0]  BNOP    .S1    loc_11802C10, 4  ; XREF OUT: 0x11802C10:loc_11802C10
  11802BB0  7EC20032            [!B0] STW     .D2    B4, *B14(308h)  ; XREF OUT: 0x1182D810:dword_1182D810
  11802BB4  2908C401                  MVK     .S1    0FFFF8810h, A3
  11802BB8  5AA30002          ||      MVK     .L2    0, B4
  11802BBC  2100A0E0          .fphead n, l, W, BU, nobr, nosat, 0000101b
  11802BC0  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11818810:unk_11818810
  11802BC4  56020C02                  STH     .D1    B4, *A3
  11802BC8  938A                      MVK     .S2    12, B5
  11802BCA  D1B1                      ADD     .L2X   B5, A3, B5
  11802BCC  D6021402                  STH     .D2    B4, *B5
  11802BD0  2706                      MVK     .L2    0, B4
  11802BD2  B085              ||      ADD     .L1    4, A3, A3
  11802BD4  8AFD1202                  SET     .S2    B4, 23, 29, B4
  11802BD8  76020C02                  STW     .D1    B4, *A3
  11802BDC  000180E2          .fphead n, l, W, BU, nobr, nosat, 0010100b
  11802BE0  29A86102                  MVK     .S1    0FFFFC350h, A4
  11802BE4  41BD0C03          ||      ADDAW   .D1    A3, 5, A6
  11802BE8  58A38002          ||      MVK     .L1    0, A5
  11802BEC  68000002                  MVKH    .S1    0, A4
  11802BF0  4401                      STDW    .D1    A5:A4, *A6
  11802BF2  E186                      ADD     .L2    4, B5, B6
  11802BF4  2BB03C02          ||      MVK     .S2    7960h, B4
  11802BF8  42E08302          ||      MVK     .D2    -1, B5
  11802BFC  000204E2          .fphead n, l, DW/NDW, W, nobr, nosat, 0010000b
  11802C00  6AFF7F02                  MVKH    .S2    0FFFE0000h, B4
  11802C04  C6031802                  STDW    .D2    B5:B4, *B6
  11802C08  B0CD                      ADD     .L1    -2, A3, A3
  11802C0A  CE82              ||      MV      .S1    A5, A4
  11802C0C  34020C02                  STB     .D1    A4, *A3
loc_11802C10:
  ; XREF IN: 0x11802BAC(Code_Near_Jump)
  11802C10  6EC30000                  LDW     .D2    *B14(30Ch), B0  ; XREF OUT: 0x1182D814:dword_1182D814
  11802C14  6E6C                      NOP            4
  11802C16  67EA                [!B0] MVK     .L2    1, B4
  11802C18  20814020          ||[B0]  BNOP    .S1    loc_11802C80, 4  ; XREF OUT: 0x11802C80:loc_11802C80
  11802C1C  100880E4          .fphead n, l, W, BU, nobr, nosat, 0100100b
  11802C20  7EC30032            [!B0] STW     .D2    B4, *B14(30Ch)  ; XREF OUT: 0x1182D814:dword_1182D814
  11802C24  291CC401                  MVK     .S1    0FFFF8838h, A3
  11802C28  5AA38002          ||      MVK     .L2    0, B5
  11802C2C  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11818838:unk_11818838
  11802C30  56028C02                  STH     .D1    B5, *A3
  11802C34  138A                      MVK     .S2    12, B4
  11802C36  C191                      ADD     .L2X   B4, A3, B4
  11802C38  5512                      STH     .D2    B5, *B4
  11802C3A  A706                      MVK     .L2    0, B5
  11802C3C  002002EC          .fphead n, l, W, BU, nobr, nosat, 1100000b
  11802C40  58808C01          ||      ADD     .L1    4, A3, A3
  11802C44  8AFD9602                  SET     .S2    B5, 23, 29, B5
  11802C48  76028C02                  STW     .D1    B5, *A3
  11802C4C  29A86102                  MVK     .S1    0FFFFC350h, A4
  11802C50  41BD0C03          ||      ADDAW   .D1    A3, 5, A6
  11802C54  58A38002          ||      MVK     .L1    0, A5
  11802C58  68000002                  MVKH    .S1    0, A4
  11802C5C  44031802                  STDW    .D1    A5:A4, *A6
  11802C60  2BB03C03                  MVK     .S2    7960h, B6
  11802C64  43E08303          ||      MVK     .D2    -1, B7
  11802C68  5A801002          ||      ADD     .L2    4, B4, B4
  11802C6C  6AFF7F03                  MVKH    .S2    0FFFE0000h, B6
  11802C70  C6031003                  STDW    .D2    B7:B6, *B4
  11802C74  B0CD                      ADD     .L1    -2, A3, A3
  11802C76  CE82              ||      MV      .S1    A5, A4
  11802C78  34020C02                  STB     .D1    A4, *A3
  11802C7C  000400E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
loc_11802C80:
  ; XREF IN: 0x11802C18(Code_Near_Jump)
  11802C80  6EC40000                  LDW     .D2    *B14(310h), B0  ; XREF OUT: 0x1182D818:dword_1182D818
  11802C84  6E6C                      NOP            4
  11802C86  67EA                [!B0] MVK     .L2    1, B4
  11802C88  20813620          ||[B0]  BNOP    .S1    loc_11802CEC, 4  ; XREF OUT: 0x11802CEC:loc_11802CEC
  11802C8C  7EC40032            [!B0] STW     .D2    B4, *B14(310h)  ; XREF OUT: 0x1182D818:dword_1182D818
  11802C90  2930C401                  MVK     .S1    0FFFF8860h, A3
  11802C94  5AA38002          ||      MVK     .L2    0, B5
  11802C98  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11818860:unk_11818860
  11802C9C  080040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11802CA0  56028C02                  STH     .D1    B5, *A3
  11802CA4  138A                      MVK     .S2    12, B4
  11802CA6  C191                      ADD     .L2X   B4, A3, B4
  11802CA8  D6029002                  STH     .D2    B5, *B4
  11802CAC  A706                      MVK     .L2    0, B5
  11802CAE  B085              ||      ADD     .L1    4, A3, A3
  11802CB0  8AFD9602                  SET     .S2    B5, 23, 29, B5
  11802CB4  76028C02                  STW     .D1    B5, *A3
  11802CB8  29A86102                  MVK     .S1    0FFFFC350h, A4
  11802CBC  400040E1          .fphead n, l, W, BU, nobr, nosat, 0001010b
  11802CC0  41BD0C03          ||      ADDAW   .D1    A3, 5, A6
  11802CC4  58A38002          ||      MVK     .L1    0, A5
  11802CC8  68000002                  MVKH    .S1    0, A4
  11802CCC  4401                      STDW    .D1    A5:A4, *A6
  11802CCE  4186                      ADD     .L2    4, B4, B4
  11802CD0  2BB03C03          ||      MVK     .S2    7960h, B6
  11802CD4  42E08303          ||      MVK     .D2    -1, B7
  11802CD8  6AFF7F03                  MVKH    .S2    0FFFE0000h, B6
  11802CDC  800004E1          .fphead n, l, DW/NDW, W, nobr, nosat, 0001000b
  11802CE0  C6031003                  STDW    .D2    B7:B6, *B4
  11802CE4  B0CD                      ADD     .L1    -2, A3, A3
  11802CE6  CE82              ||      MV      .S1    A5, A4
  11802CE8  34020C02                  STB     .D1    A4, *A3
loc_11802CEC:
  ; XREF IN: 0x11802C88(Code_Near_Jump)
  11802CEC  6EC50000                  LDW     .D2    *B14(314h), B0  ; XREF OUT: 0x1182D81C:dword_1182D81C
  11802CF0  6E6C                      NOP            4
  11802CF2  67EA                [!B0] MVK     .L2    1, B4
  11802CF4  20813C20          ||[B0]  BNOP    .S1    loc_11802D58, 4  ; XREF OUT: 0x11802D58:loc_11802D58
  11802CF8  7EC50032            [!B0] STW     .D2    B4, *B14(314h)  ; XREF OUT: 0x1182D81C:dword_1182D81C
  11802CFC  040240E2          .fphead n, l, W, BU, nobr, nosat, 0010010b
  11802D00  2944C401                  MVK     .S1    0FFFF8888h, A3
  11802D04  5AA38002          ||      MVK     .L2    0, B5
  11802D08  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11818888:unk_11818888
  11802D0C  56028C02                  STH     .D1    B5, *A3
  11802D10  138A                      MVK     .S2    12, B4
  11802D12  C191                      ADD     .L2X   B4, A3, B4
  11802D14  D6029002                  STH     .D2    B5, *B4
  11802D18  A706                      MVK     .L2    0, B5
  11802D1A  B085              ||      ADD     .L1    4, A3, A3
  11802D1C  001000EA          .fphead n, l, W, BU, nobr, nosat, 1010000b
  11802D20  8AFD9602                  SET     .S2    B5, 23, 29, B5
  11802D24  76028C02                  STW     .D1    B5, *A3
  11802D28  29A86102                  MVK     .S1    0FFFFC350h, A4
  11802D2C  41BD0C03          ||      ADDAW   .D1    A3, 5, A6
  11802D30  58A38002          ||      MVK     .L1    0, A5
  11802D34  68000002                  MVKH    .S1    0, A4
  11802D38  4401                      STDW    .D1    A5:A4, *A6
  11802D3A  4186                      ADD     .L2    4, B4, B4
  11802D3C  002004E8          .fphead n, l, DW/NDW, W, nobr, nosat, 1000000b
  11802D40  2BB03C03          ||      MVK     .S2    7960h, B6
  11802D44  42E08303          ||      MVK     .D2    -1, B7
  11802D48  6AFF7F03                  MVKH    .S2    0FFFE0000h, B6
  11802D4C  C6031003                  STDW    .D2    B7:B6, *B4
  11802D50  B0CD                      ADD     .L1    -2, A3, A3
  11802D52  CE82              ||      MV      .S1    A5, A4
  11802D54  34020C02                  STB     .D1    A4, *A3
loc_11802D58:
  ; XREF IN: 0x11802CF4(Code_Near_Jump)
  11802D58  6EC60000                  LDW     .D2    *B14(318h), B0  ; XREF OUT: 0x1182D820:dword_1182D820
  11802D5C  000110E2          .fphead p, l, W, BU, nobr, nosat, 0010000b
  11802D60  91050020            [B0]  B       .S1    loc_11802D8C  ; XREF OUT: 0x11802D8C:loc_11802D8C
  11802D64  5AA30432          ||[!B0] MVK     .L2    1, B4
  11802D68  7EC60032            [!B0] STW     .D2    B4, *B14(318h)  ; XREF OUT: 0x1182D820:dword_1182D820
  11802D6C  6EC70020            [B0]  LDW     .D2    *B14(31Ch), B0  ; XREF OUT: 0x1182D824:dword_1182D824
  11802D70  00400000                  NOP            3
  11802D74  10CCFA0F                  B       .S1    sub_118003C0  ; XREF OUT: 0x118003C0:sub_118003C0
  11802D78  28584402                  MVK     .S1    0FFFF88B0h, A4
  11802D7C  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118188B0:unk_118188B0
  11802D80  62418101                  ADDKPC  .S2    loc_11802D84, B3, 2  ; XREF OUT: 0x11802D84:loc_11802D84
loc_11802D84:
  ; XREF IN: 0x11802D80(Code_Near_Jump)
  11802D84  6EC70000                  LDW     .D2    *B14(31Ch), B0  ; XREF OUT: 0x1182D824:dword_1182D824
  11802D88  00400000                  NOP            3
loc_11802D8C:
  ; XREF IN: 0x11802D60(Code_Near_Jump)
  11802D8C  6E0C                      NOP
  11802D8E  67EA                [!B0] MVK     .L2    1, B4
  11802D90  90070020          ||[B0]  B       .S1    loc_11802DBC  ; XREF OUT: 0x11802DBC:loc_11802DBC
  11802D94  7EC70032            [!B0] STW     .D2    B4, *B14(31Ch)  ; XREF OUT: 0x1182D824:dword_1182D824
  11802D98  6EC80020            [B0]  LDW     .D2    *B14(320h), B0  ; XREF OUT: 0x1182D828:dword_1182D828
  11802D9C  800000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11802DA0  00400000                  NOP            3
  11802DA4  10C4FA0F                  B       .S1    sub_118003C0  ; XREF OUT: 0x118003C0:sub_118003C0
  11802DA8  286C4402                  MVK     .S1    0FFFF88D8h, A4
  11802DAC  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118188D8:unk_118188D8
  11802DB0  62418501                  ADDKPC  .S2    loc_11802DB4, B3, 2  ; XREF OUT: 0x11802DB4:loc_11802DB4
loc_11802DB4:
  ; XREF IN: 0x11802DB0(Code_Near_Jump)
  11802DB4  6EC80000                  LDW     .D2    *B14(320h), B0  ; XREF OUT: 0x1182D828:dword_1182D828
  11802DB8  00400000                  NOP            3
loc_11802DBC:
  ; XREF IN: 0x11802D90(Code_Near_Jump)
  11802DBC  00000000                  NOP
  11802DC0  91050020            [B0]  B       .S1    loc_11802DEC  ; XREF OUT: 0x11802DEC:loc_11802DEC
  11802DC4  5AA30432          ||[!B0] MVK     .L2    1, B4
  11802DC8  7EC80032            [!B0] STW     .D2    B4, *B14(320h)  ; XREF OUT: 0x1182D828:dword_1182D828
  11802DCC  6EC90020            [B0]  LDW     .D2    *B14(324h), B0  ; XREF OUT: 0x1182D82C:dword_1182D82C
  11802DD0  00400000                  NOP            3
  11802DD4  10C0FA0F                  B       .S1    sub_118003C0  ; XREF OUT: 0x118003C0:sub_118003C0
  11802DD8  28804402                  MVK     .S1    0FFFF8900h, A4
  11802DDC  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818900:unk_11818900
  11802DE0  62418101                  ADDKPC  .S2    loc_11802DE4, B3, 2  ; XREF OUT: 0x11802DE4:loc_11802DE4
loc_11802DE4:
  ; XREF IN: 0x11802DE0(Code_Near_Jump)
  11802DE4  6EC90000                  LDW     .D2    *B14(324h), B0  ; XREF OUT: 0x1182D82C:dword_1182D82C
  11802DE8  00400000                  NOP            3
loc_11802DEC:
  ; XREF IN: 0x11802DC0(Code_Near_Jump)
  11802DEC  6E0C                      NOP
  11802DEE  67EA                [!B0] MVK     .L2    1, B4
  11802DF0  90070020          ||[B0]  B       .S1    loc_11802E1C  ; XREF OUT: 0x11802E1C:loc_11802E1C
  11802DF4  7EC90032            [!B0] STW     .D2    B4, *B14(324h)  ; XREF OUT: 0x1182D82C:dword_1182D82C
  11802DF8  6ECA0020            [B0]  LDW     .D2    *B14(328h), B0  ; XREF OUT: 0x1182D830:dword_1182D830
  11802DFC  800000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11802E00  00400000                  NOP            3
  11802E04  10B8FA0F                  B       .S1    sub_118003C0  ; XREF OUT: 0x118003C0:sub_118003C0
  11802E08  28944402                  MVK     .S1    0FFFF8928h, A4
  11802E0C  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818928:unk_11818928
  11802E10  62418501                  ADDKPC  .S2    loc_11802E14, B3, 2  ; XREF OUT: 0x11802E14:loc_11802E14
loc_11802E14:
  ; XREF IN: 0x11802E10(Code_Near_Jump)
  11802E14  6ECA0000                  LDW     .D2    *B14(328h), B0  ; XREF OUT: 0x1182D830:dword_1182D830
  11802E18  00400000                  NOP            3
loc_11802E1C:
  ; XREF IN: 0x11802DF0(Code_Near_Jump)
  11802E1C  00000000                  NOP
  11802E20  21811920            [B0]  BNOP    .S1    loc_11802E84, 4  ; XREF OUT: 0x11802E84:loc_11802E84
  11802E24  5AA30432          ||[!B0] MVK     .L2    1, B4
  11802E28  7ECA0032            [!B0] STW     .D2    B4, *B14(328h)  ; XREF OUT: 0x1182D830:dword_1182D830
  11802E2C  29A8C401                  MVK     .S1    0FFFF8950h, A3
  11802E30  5AA30002          ||      MVK     .L2    0, B4
  11802E34  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11818950:unk_11818950
  11802E38  56020C02                  STH     .D1    B4, *A3
  11802E3C  2A068002                  MVK     .S2    0Ch, B5
  11802E40  D1B1                      ADD     .L2X   B5, A3, B5
  11802E42  C512                      STH     .D2    B4, *B5
  11802E44  2706                      MVK     .L2    0, B4
  11802E46  B085              ||      ADD     .L1    4, A3, A3
  11802E48  8AFD1202                  SET     .S2    B4, 23, 29, B4
  11802E4C  76020C02                  STW     .D1    B4, *A3
  11802E50  29A86102                  MVK     .S1    0FFFFC350h, A4
  11802E54  41BD0C03          ||      ADDAW   .D1    A3, 5, A6
  11802E58  58A38002          ||      MVK     .L1    0, A5
  11802E5C  040062E0          .fphead n, l, W, BU, nobr, nosat, 0000011b
  11802E60  68000002                  MVKH    .S1    0, A4
  11802E64  4401                      STDW    .D1    A5:A4, *A6
  11802E66  E186                      ADD     .L2    4, B5, B6
  11802E68  2BB03C02          ||      MVK     .S2    7960h, B4
  11802E6C  42E08302          ||      MVK     .D2    -1, B5
  11802E70  6AFF7F02                  MVKH    .S2    0FFFE0000h, B4
  11802E74  4511                      STDW    .D2    B5:B4, *B6
  11802E76  B0CD                      ADD     .L1    -2, A3, A3
  11802E78  A0061402          ||      MV      .S1    A5, A4
  11802E7C  080844E4          .fphead n, l, DW/NDW, W, nobr, nosat, 0100010b
  11802E80  34020C02                  STB     .D1    A4, *A3
loc_11802E84:
  ; XREF IN: 0x11802E20(Code_Near_Jump)
  11802E84  6ECB0000                  LDW     .D2    *B14(32Ch), B0  ; XREF OUT: 0x1182D834:dword_1182D834
  11802E88  6E6C                      NOP            4
  11802E8A  67EA                [!B0] MVK     .L2    1, B4
  11802E8C  10070020          ||[B0]  B       .S1    loc_11802EB8  ; XREF OUT: 0x11802EB8:loc_11802EB8
  11802E90  7ECB0032            [!B0] STW     .D2    B4, *B14(32Ch)  ; XREF OUT: 0x1182D834:dword_1182D834
  11802E94  6ECC0020            [B0]  LDW     .D2    *B14(330h), B0  ; XREF OUT: 0x1182D838:dword_1182D838
  11802E98  00400000                  NOP            3
  11802E9C  200080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11802EA0  10A4FA0F                  B       .S1    sub_118003C0  ; XREF OUT: 0x118003C0:sub_118003C0
  11802EA4  28BC4402                  MVK     .S1    0FFFF8978h, A4
  11802EA8  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818978:unk_11818978
  11802EAC  62418401                  ADDKPC  .S2    loc_11802EB0, B3, 2  ; XREF OUT: 0x11802EB0:loc_11802EB0
loc_11802EB0:
  ; XREF IN: 0x11802EAC(Code_Near_Jump)
  11802EB0  6ECC0000                  LDW     .D2    *B14(330h), B0  ; XREF OUT: 0x1182D838:dword_1182D838
  11802EB4  00400000                  NOP            3
loc_11802EB8:
  ; XREF IN: 0x11802E8C(Code_Near_Jump)
  11802EB8  6E0C                      NOP
  11802EBA  67EA                [!B0] MVK     .L2    1, B4
  11802EBC  002000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11802EC0  10050020          ||[B0]  B       .S1    loc_11802EE8  ; XREF OUT: 0x11802EE8:loc_11802EE8
  11802EC4  7ECC0032            [!B0] STW     .D2    B4, *B14(330h)  ; XREF OUT: 0x1182D838:dword_1182D838
  11802EC8  6ECD0020            [B0]  LDW     .D2    *B14(334h), B0  ; XREF OUT: 0x1182D83C:dword_1182D83C
  11802ECC  00400000                  NOP            3
  11802ED0  10A0FA0F                  B       .S1    sub_118003C0  ; XREF OUT: 0x118003C0:sub_118003C0
  11802ED4  28D04402                  MVK     .S1    0FFFF89A0h, A4
  11802ED8  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118189A0:unk_118189A0
  11802EDC  62418801                  ADDKPC  .S2    loc_11802EE0, B3, 2  ; XREF OUT: 0x11802EE0:loc_11802EE0
loc_11802EE0:
  ; XREF IN: 0x11802EDC(Code_Near_Jump)
  11802EE0  6ECD0000                  LDW     .D2    *B14(334h), B0  ; XREF OUT: 0x1182D83C:dword_1182D83C
  11802EE4  00400000                  NOP            3
loc_11802EE8:
  ; XREF IN: 0x11802EC0(Code_Near_Jump)
  11802EE8  6E0C                      NOP
  11802EEA  67EA                [!B0] MVK     .L2    1, B4
  11802EEC  20811420          ||[B0]  BNOP    .S1    loc_11802F08, 4  ; XREF OUT: 0x11802F08:loc_11802F08
  11802EF0  7ECD0032            [!B0] STW     .D2    B4, *B14(334h)  ; XREF OUT: 0x1182D83C:dword_1182D83C
  11802EF4  109CFA0F                  B       .S1    sub_118003C0  ; XREF OUT: 0x118003C0:sub_118003C0
  11802EF8  28E44402                  MVK     .S1    0FFFF89C8h, A4
  11802EFC  200080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11802F00  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118189C8:unk_118189C8
  11802F04  62418201                  ADDKPC  .S2    loc_11802F08, B3, 2  ; XREF OUT: 0x11802F08:loc_11802F08
loc_11802F08:
  ; XREF IN: 0x11802EEC(Code_Near_Jump), 0x11802F04(Code_Near_Jump)
  11802F08  2ABC1603                  MVK     .S2    2D78h, B6
  11802F0C  6AC10803                  MVKH    .S2    11820000h, B6  ; XREF OUT: 0x11822D78:flt_11822D78
  11802F10  4D31                      LDDW    .D2    *B6(8), B5:B4
  11802F12  6D11                      LDDW    .D2    *B6, B7:B6
  11802F14  42093F04                  ADD     .D2    B15, 18h, B8
  11802F18  00200000                  NOP            2
  11802F1C  000004E2          .fphead n, l, DW/NDW, W, nobr, nosat, 0010000b
  11802F20  C6232002                  STDW    .D2    B5:B4, *B8(8)
  11802F24  C6032003                  STDW    .D2    B7:B6, *B8
  11802F28  28C49601                  MVK     .S1    2D88h, A3
  11802F2C  68C18801                  MVKH    .S1    11820000h, A3  ; XREF OUT: 0x11822D88:flt_11822D88
  11802F30  64030C03                  LDDW    .D1    *A3, A7:A6
  11802F34  64230C02                  LDDW    .D1    *A3(8), A5:A4
  11802F38  374E                      ADDAW   .D2    B15, 3, B4
  11802F3A  6E2C                      NOP            2
  11802F3C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11802F40  6500                      STDW    .D2    A7:A6, *B4
  11802F42  4520                      STDW    .D2    A5:A4, *B4(8)
  11802F44  2E500300                  LDB     .D2    *B14(350h), B0  ; XREF OUT: 0x1182D858:byte_1182D858
  11802F48  20A19C30            [!B0] BNOP    .S1    loc_11803078, 5  ; XREF OUT: 0x11803078:loc_11803078
  11802F4C  10B3FA0F                  B       .S1    sub_118004D8  ; XREF OUT: 0x118004D8:sub_118004D8
  11802F50  2AEA4202                  MVK     .S2    0FFFF85D4h, B4
  11802F54  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118185D4:off_118185D4
  11802F58  28084402                  MVK     .S1    0FFFF8810h, A4
  11802F5C  000034E0          .fphead p, l, DW/NDW, W, nobr, nosat, 0000001b
  11802F60  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818810:unk_11818810
  11802F64  62018201                  ADDKPC  .S2    loc_11802F68, B3, 0  ; XREF OUT: 0x11802F68:loc_11802F68
loc_11802F68:
  ; XREF IN: 0x11802F64(Code_Near_Jump)
  11802F68  2AF04202                  MVK     .S2    0FFFF85E0h, B4
  11802F6C  29304402                  MVK     .S1    0FFFF8860h, A4
  11802F70  EAC00802          ||      MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118185E0:off_118185E0
  11802F74  13AFFA1F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  11802F78  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818860:unk_11818860
  11802F7C  2AB43002                  MVK     .S2    6168h, B4
  11802F80  29444402                  MVK     .S1    0FFFF8888h, A4
  11802F84  EAC00802          ||      MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816168:off_11816168
  11802F88  13ABFA1F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  11802F8C  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818888:unk_11818888
  11802F90  2A024302                  MVK     .S2    0FFFF8604h, B4
  11802F94  29584402                  MVK     .S1    0FFFF88B0h, A4
  11802F98  EAC00802          ||      MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11818604:off_11818604
  11802F9C  13ABFA1F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  11802FA0  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118188B0:unk_118188B0
  11802FA4  2A084302                  MVK     .S2    0FFFF8610h, B4
  11802FA8  296C4402                  MVK     .S1    0FFFF88D8h, A4
  11802FAC  EAC00802          ||      MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11818610:off_11818610
  11802FB0  13A7FA1F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  11802FB4  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118188D8:unk_118188D8
  11802FB8  2A0E4302                  MVK     .S2    0FFFF861Ch, B4
  11802FBC  29804402                  MVK     .S1    0FFFF8900h, A4
  11802FC0  EAC00802          ||      MVKH    .S2    11810000h, B4  ; XREF OUT: 0x1181861C:off_1181861C
  11802FC4  13A3FA1F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  11802FC8  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818900:unk_11818900
  11802FCC  2A144302                  MVK     .S2    0FFFF8628h, B4
  11802FD0  29944402                  MVK     .S1    0FFFF8928h, A4
  11802FD4  EAC00802          ||      MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11818628:off_11818628
  11802FD8  13A3FA1F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  11802FDC  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818928:unk_11818928
  11802FE0  2A504302                  MVK     .S2    0FFFF86A0h, B4
  11802FE4  291C4402                  MVK     .S1    0FFFF8838h, A4
  11802FE8  EAC00802          ||      MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118186A0:off_118186A0
  11802FEC  139FFA1F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  11802FF0  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818838:unk_11818838
  11802FF4  28244305                  MVK     .S1    0FFFF8648h, A10
  11802FF8  E8C00805                  MVKH    .S1    11810000h, A10  ; XREF OUT: 0x11818648:off_11818648
  11802FFC  28D04402                  MVK     .S1    0FFFF89A0h, A4
  11803000  139BFA1F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  11803004  E9C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118189A0:unk_118189A0
  11803008  DA1F2802          ||      MV      .L2X   A10, B4
  1180300C  2AE44402                  MVK     .S2    0FFFF89C8h, B4
  11803010  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118189C8:unk_118189C8
  11803014  6E0C                      NOP
  11803016  4692                      MV      .L1X   B4, A4
  11803018  139BFA1F          ||      CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  1180301C  000800E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11803020  DA1F2802          ||      MV      .L2X   A10, B4
  11803024  2A4C4302                  MVK     .S2    0FFFF8698h, B4
  11803028  29A84402                  MVK     .S1    0FFFF8950h, A4
  1180302C  EAC00802          ||      MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11818698:off_11818698
  11803030  930EFF1F                  CALLP   .S2    sub_11802894, B3  ; XREF OUT: 0x11802894:sub_11802894
  11803034  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818950:unk_11818950
  11803038  2A564302                  MVK     .S2    0FFFF86ACh, B4
  1180303C  29BC4402                  MVK     .S1    0FFFF8978h, A4
  11803040  EAC00802          ||      MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118186AC:off_118186AC
  11803044  1393FA1F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  11803048  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818978:unk_11818978
  1180304C  29E84303                  MVK     .S1    0FFFF87D0h, A6
  11803050  2766              ||      MVK     .L2    3, B4
  11803052  6FDA                      MVC     .S2    B4, ILC
  11803054  E9C00803          ||      MVKH    .S1    11810000h, A6  ; XREF OUT: 0x118187D0:unk_118187D0
  11803058  6E0C              ||      NOP
  1180305A  6E0C              ||      NOP
  1180305C  001200EA          .fphead n, l, W, BU, nobr, nosat, 1010000b
  11803060  670C                      SPLOOPD        1
  11803062  A606              ||      MVK     .L1    0, A5
  11803064  1202              ||      MVK     .S1    0, A4
  11803066  5663              ||      MV      .D1    A6, A3
  11803068  44370C02                  STDW    .D1    A5:A4, *A3++(8)
  1180306C  661C                      SPKERNEL        0,0
  1180306E  A605                      MVK     .L1    0, A3
  11803070  34C9                      STW     .D1    A3, *A6(38h)
  11803072  C791                      MV      .L2X   A3, B4
  11803074  3E500302                  STB     .D2    B4, *B14(350h)  ; XREF OUT: 0x1182D858:byte_1182D858
loc_11803078:
  ; XREF IN: 0x11802F48(Code_Near_Jump)
  11803078  2A083002                  MVK     .S2    6010h, B4
  1180307C  070060E3          .fphead n, l, W, BU, nobr, nosat, 0011011b
  11803080  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816010:unk_11816010
  11803084  4D10                      LDW     .D2    *B4, B4
  11803086  6E6C                      NOP            4
  11803088  0A181203                  EXTU    .S2    B4, 16, 24, B6
  1180308C  5A8A1902                  CMPEQ   .L2    12, B6, B4
  11803090  587A9901                  CMPEQ   .L1X   11, B6, A3
  11803094  2876                      OR      .L1X   A3, B4, A0
  11803096  BAAD                [!A0] BNOP    .S1    loc_118030EC, 5  ; XREF OUT: 0x118030EC:loc_118030EC
  11803098  6EB88002                  LDW     .D2    *B14(2E0h), B5  ; XREF OUT: 0x1182D7E8:dword_1182D7E8
  1180309C  008040E4          .fphead n, l, W, BU, br, nosat, 0100010b
  118030A0  28CDCC01                  MVK     .S1    0FFFF999Ah, A3
  118030A4  AA66E603                  MVK     .S2    0FFFFCCCDh, B7
  118030A8  E88C9F01                  MVKH    .S1    3F190000h, A3
  118030AC  6A669F03                  MVKH    .S2    3ECC0000h, B7
  118030B0  62AE1C00                  CMPGTSP .S2    B5, B7, B0
  118030B4  F4C2BD21            [B0]  STW     .D2    A3, *B15(38h)
  118030B8  E6C9                [!B0] MVK     .L1    0, A3
  118030BA  67CA              ||[!B0] MVK     .L2    0, B4
  118030BC  001000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  118030C0  88FF8F31            [!B0] SET     .S1    A3, 31, 31, A3
  118030C4  8AFD1232            [!B0] SET     .S2    B4, 23, 29, B4
  118030C8  FABD8C32            [!B0] XOR     .L2X   B5, A3, B5
  118030CC  1A829432            [!B0] ADDSP   .L2    B4, B5, B5
  118030D0  00400000                  NOP            3
  118030D4  F6C2BD32            [!B0] STW     .D2    B5, *B15(38h)
  118030D8  E6C2BD32            [!B0] LDW     .D2    *B15(38h), B5
  118030DC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  118030E0  63AE1030            [!B0] CMPGTSP .S2    B5, B4, B0
  118030E4  6788              ||[B0]  MVK     .L2    0, B0
  118030E6  0AA4                      BNOP    .S1    loc_11803100, 5  ; XREF OUT: 0x11803100:loc_11803100
  118030E8  F6C23D22          ||[B0]  STW     .D2    B4, *B15(38h)
loc_118030EC:
  ; XREF IN: 0x11803096(Code_Near_Jump)
  118030EC  5AA30002                  MVK     .L2    0, B4
  118030F0  8AFD1202                  SET     .S2    B4, 23, 29, B4
  118030F4  6E0C                      NOP
  118030F6  4672                      MV      .L1X   B4, A3
  118030F8  F4C2BD01                  STW     .D2    A3, *B15(38h)
  118030FC  088040E4          .fphead n, l, W, BU, br, nosat, 0100010b
loc_11803100:
  ; XREF IN: 0x118030E6(Code_Near_Jump)
  11803100  5AAA1900                  CMPEQ   .L2    13, B6, B0
  11803104  2141B131            [!B0] BNOP    .S1    loc_118037C4, 2  ; XREF OUT: 0x118037C4:loc_118037C4
  11803108  2BD00032          ||[!B0] MVK     .S2    1A0h, B4
  1180310C  5890AB37          ||[!B0] SUB     .L1X   A10, 4, A15
  11803110  7A802C36            [!B0] ADD     .L2    B4, B11, B12
  11803114  58909031            [!B0] ADD     .L1X   4, B4, A3
  11803118  7870AC36            [!B0] ADD     .L1X   A3, B11, A13
  1180311C  2B1CC30F                  MVK     .S2    0FFFF8638h, B31
  11803120  2908000F          ||      MVK     .S1    10h, A30
  11803124  FB402D03          ||      SUB     .L2    B10, B11, B6
  11803128  C348AD08          ||      SUB     .D2    B11, B10, B17
  1180312C  D81F2806          ||      MV      .L1X   B10, A12
  11803130  EBC0880F                  MVKH    .S2    11810000h, B31  ; XREF OUT: 0x11818638:unk_11818638
  11803134  A9577F0D          ||      MVK     .S1    0FFFFFEAFh, A26
  11803138  D91FA805          ||      MV      .L1X   B10, A11
  1180313C  5AA31002          ||      MVK     .L2    4, B4
  11803140  2B800109                  MVK     .S2    300h, B18
  11803144  FB40FD04          ||      SUB     .L2    B10, B31, B9
  11803148  29B28002          ||      MVK     .S1    164h, A5
  1180314C  F7E23D02          ||      STW     .D2    B4, *B15(3Ch)
  11803150  5810BD07          ||      ADD     .L1X   8, B15, A15
  11803154  7B402E06                  ADD     .L2    B18, B11, B12
  11803158  E341AE06          ||      ADD     .S2    B18, B11, B13
  1180315C  C3487D09          ||      SUB     .D2    B31, B10, B18
  11803160  79B0AC06          ||      ADD     .L1X   A5, B11, A13
  11803164  A1819701          ||      ADD     .S1    -4, A5, A3
  11803168  F08A9702          ||      ADD     .D1    -4, A5, A5
  1180316C  2B968103                  MVK     .S2    32Ch, B7
  11803170  F9D8A70C          ||      CMPGT   .L1X   A30, B9, A25
  11803174  4189140E          ||      ADD     .D1    A5, 4, A28
  11803178  296E0102          ||      MVK     .S1    2DCh, A4
  1180317C  F6223E02          ||      STW     .D2    B4, *B15(44h)
  11803180  FBCA1C03                  CMPLT   .L2    B6, B7, B6
  11803184  79B0AC0D          ||      ADD     .L1X   A5, B11, A27
  11803188  2B1C4305          ||      MVK     .S2    0FFFF8638h, B10
  1180318C  A0069004          ||      MV      .S1    A4, A9
  11803190  FB5AFA03                  CMPLT   .L2X   B18, A30, B7
  11803194  F32B9802          ||      XOR     .D2    1, B6, B5
  11803198  EBC00805          ||      MVKH    .S2    11810000h, B10  ; XREF OUT: 0x11818638:unk_11818638
  1180319C  7870AC01          ||      ADD     .L1X   A3, B11, A3
  118031A0  FB386A03                  CMPGT   .L2X   B17, A26, B6
  118031A4  7930AD0E          ||      ADD     .L1X   A9, B11, A29
  118031A8  F462BE0D          ||      STW     .D2    A27, *B15(4Ch)
  118031AC  793F9F02                  AND     .L1X   A25, B7, A5
  118031B0  FBAF1803          ||      OR      .L2    B5, B6, B6
  118031B4  358E              ||      STW     .D2    A7, *-B15(40h)
  118031B6  E6FA                      XOR     .L1    A5, 1, A5
  118031B8  E191AC0F          ||      ADD     .S1X   A4, B11, A31
  118031BC  000800E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  118031C0  F442BE0E          ||      STW     .D2    A29, *B15(48h)
  118031C4  79BF1800                  AND     .L1X   A5, B6, A0
  118031C8  F4C2BD0F          ||      STW     .D2    A31, *B15(38h)
  118031CC  21819CC0            [A0]  BNOP    .S1    loc_11803430, 4  ; XREF OUT: 0x11803430:loc_11803430
  118031D0  79902F05          ||      ADD     .L1X   A28, B11, A10
  118031D4  DA0FA805          ||      MV      .L2    B10, B11
  118031D8  58103D07                  ADD     .L1X   8, B15, A14
loc_118031DC:
  ; XREF IN: 0x11803424(Code_Near_Jump)
  118031DC  6ED50002                  LDW     .D2    *B14(354h), B4  ; XREF OUT: 0x1182D85C:dword_1182D85C
  118031E0  6402B001                  LDW     .D1    *A12, A3
  118031E4  28D04402                  MVK     .S1    0FFFF89A0h, A4
  118031E8  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118189A0:unk_118189A0
  118031EC  00000000                  NOP
  118031F0  429C3C02                  ADDAW   .D2    B15, B4, B4
  118031F4  4DD0                      LDW     .D2    *B4(18h), B4
  118031F6  6E2C                      NOP            2
  118031F8  90C9FA0F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  118031FC  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11803200  62018301                  ADDKPC  .S2    loc_1180320C, B3, 0  ; XREF OUT: 0x1180320C:loc_1180320C
  11803204  029E0C02                  MPYSP   .M2X   B4, A3, B4
  11803208  00400000                  NOP            3
loc_1180320C:
  ; XREF IN: 0x11803200(Code_Near_Jump)
  1180320C  6ED50002                  LDW     .D2    *B14(354h), B4  ; XREF OUT: 0x1182D85C:dword_1182D85C
  11803210  6436B001                  LDW     .D1    *A12++(4), A3
  11803214  7CD60002                  STW     .D2    A4, *B14(358h)  ; XREF OUT: 0x1182D860:dword_1182D860
  11803218  28E44402                  MVK     .S1    0FFFF89C8h, A4
  1180321C  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118189C8:unk_118189C8
  11803220  429C3C02                  ADDAW   .D2    B15, B4, B4
  11803224  4D58                      LDW     .D2    *B4(28h), B4
  11803226  6E6C                      NOP            4
  11803228  93C1FA1F                  CALLP   .S2    sub_1180082C, B3  ; XREF OUT: 0x1180082C:sub_1180082C
  1180322C  029E0C02          ||      MPYSP   .M2X   B4, A3, B4
  11803230  7CD70002                  STW     .D2    A4, *B14(35Ch)  ; XREF OUT: 0x1182D864:dword_1182D864
  11803234  6ED60002                  LDW     .D2    *B14(358h), B4  ; XREF OUT: 0x1182D860:dword_1182D860
  11803238  008E9001                  MPYSP   .M1    A4, A4, A3
  1180323C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11803240  00400000                  NOP            3
  11803244  028E9002                  MPYSP   .M2    B4, B4, B5
  11803248  00600000                  NOP            4
  1180324C  18729401                  ADDSP   .L1X   A3, B5, A3
  11803250  59A30004                  MVK     .L1    0, A8
  11803254  A97BE304          ||      MVK     .S1    0FFFFC6F7h, A9
  11803258  6ED98002          ||      LDW     .D2    *B14(364h), B5  ; XREF OUT: 0x1182D86C:dword_1182D86C
  1180325C  68589F04                  MVKH    .S1    3EB00000h, A9
  11803260  68005004                  MVKH    .S1    0A0000000h, A8
  11803264  A0000C03                  SPDP    .S1    A3, A7:A6
  11803268  00000000                  NOP
  1180326C  20CB1C03                  ABSDP   .S1    A7:A6, A7:A6
  11803270  028E1402                  MPYSP   .M2    B4, B5, B4
  11803274  A0CA2000                  CMPLTDP .S1    A7:A6, A9:A8, A0
  11803278  6E0C                      NOP
  1180327A  2A89                [A0]  BNOP    .S1    loc_118032A8, 4  ; XREF OUT: 0x118032A8:loc_118032A8
  1180327C  00A000E8          .fphead n, l, W, BU, br, nosat, 1000000b
  11803280  6FD800D3          ||[!A0] LDW     .D2    *B14(360h), B6  ; XREF OUT: 0x1182D868:dword_1182D868
  11803284  58A300C5          ||[A0]  MVK     .L1    0, A10
  11803288  009E18D2            [!A0] MPYSP   .M1X   A4, B6, A4
  1180328C  00000000                  NOP
  11803290  106C2500                  B       .S1    sub_11815DE0  ; XREF OUT: 0x11815DE0:sub_11815DE0
  11803294  62018901                  ADDKPC  .S2    loc_118032A4, B3, 0  ; XREF OUT: 0x118032A4:loc_118032A4
  11803298  B8921002                  SUBSP   .L1X   B4, A4, A4
  1180329C  DA1F0C02                  MV      .L2X   A3, B4
  118032A0  00200000                  NOP            2
loc_118032A4:
  ; XREF IN: 0x11803294(Code_Near_Jump)
  118032A4  D80F1005                  MV      .L1    A4, A10
loc_118032A8:
  ; XREF IN: 0x1180327A(Code_Near_Jump)
  118032A8  004E2902                  MPYSP   .M1    A10, A10, A4
  118032AC  2A197402                  MVK     .S2    0FFFFE832h, B4
  118032B0  280DB701                  MVK     .S1    6E1Ah, A3
  118032B4  6A021D02                  MVKH    .S2    3A040000h, B4
  118032B8  004E9102                  MPYSP   .M1    A10, A4, A5
  118032BC  684CDF01                  MVKH    .S1    0BE980000h, A3
  118032C0  029E9002                  MPYSP   .M2X   B4, A4, B5
  118032C4  2A52A90F                  MVK     .S2    52A4h, B31
  118032C8  006E9401                  MPYSP   .M1    A3, A5, A3
  118032CC  6A909F0F                  MVKH    .S2    3F200000h, B31
  118032D0  02FE2B02                  MPYSP   .M2X   B31, A10, B4
  118032D4  00200000                  NOP            2
  118032D8  1AB28C02                  ADDSP   .L2X   B5, A3, B5
  118032DC  00400000                  NOP            3
  118032E0  3AA21005                  SUBSP   .L2    B5, B4, B10
  118032E4  2A333302                  MVK     .S2    6666h, B4
  118032E8  6AB35F02                  MVKH    .S2    0BF660000h, B4
  118032EC  00000000                  NOP
  118032F0  A24E1100                  CMPLTSP .S2    B10, B4, B0
  118032F4  DA0F1025            [B0]  MV      .L2    B4, B10
  118032F8  2A333302                  MVK     .S2    6666h, B4
  118032FC  6AB31F02                  MVKH    .S2    3F660000h, B4
  11803300  624E1100                  CMPGTSP .S2    B10, B4, B0
  11803304  DA0F1025            [B0]  MV      .L2    B4, B10
  11803308  2BCD4C02                  MVK     .S2    0FFFF999Ah, B4
  1180330C  90A5FA0F          ||      B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  11803310  EA0C1F02                  MVKH    .S2    3E190000h, B4
  11803314  028E2802                  MPYSP   .M2    B4, B10, B4
  11803318  28A84402                  MVK     .S1    0FFFF8950h, A4
  1180331C  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818950:unk_11818950
  11803320  62018101                  ADDKPC  .S2    loc_11803324, B3, 0  ; XREF OUT: 0x11803324:loc_11803324
loc_11803324:
  ; XREF IN: 0x11803320(Code_Near_Jump)
  11803324  4666                      MV      .L1    A4, A11
  11803326  A605                      MVK     .L1    0, A3
  11803328  881D8F01                  SET     .S1    A3, 24, 29, A3
  1180332C  017E2802                  MPYSP   .M1X   A3, B10, A4
  11803330  6E7C0002          ||      LDW     .D2    *B14(1F0h), B4  ; XREF OUT: 0x1182D6F8:dword_1182D6F8
  11803334  58A3800F                  MVK     .L1    0, A31
  11803338  88FFFF01                  SET     .S1    A31, 31, 31, A3
  1180333C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11803340  00000000                  NOP
  11803344  F88D8C01                  XOR     .L1    A4, A3, A3
  11803348  93D5FE1F                  CALLP   .S2    sub_118029EC, B3  ; XREF OUT: 0x118029EC:sub_118029EC
  1180334C  007E1002          ||      MPYSP   .M1X   A3, B4, A4
  11803350  BDCD                      LDW     .D2    *-B15(38h), A7
  11803352  6E6C                      NOP            4
  11803354  74360C02                  STW     .D1    A4, *A3++(4)
  11803358  F4C2BD01                  STW     .D2    A3, *B15(38h)
  1180335C  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11803360  1A422902                  ADDSP   .L2    B10, B10, B4
  11803364  00400000                  NOP            3
  11803368  F6362C02                  STW     .D2    B4, *B11++(4)
  1180336C  4D8E                      LDW     .D2    *-B15(40h), A8
  1180336E  A605                      MVK     .L1    0, A3
  11803370  6E4C                      NOP            3
  11803372  342C                      STW     .D1    A3, *A4++(8)
  11803374  F4023E02                  STW     .D2    A4, *B15(40h)
  11803378  7402B401                  STW     .D1    A3, *A13
  1180337C  000000E3          .fphead n, l, W, BU, nobr, nosat, 0011000b
  11803380  6ED60002                  LDW     .D2    *B14(358h), B4  ; XREF OUT: 0x1182D860:dword_1182D860
  11803384  00600000                  NOP            4
  11803388  7ED80002                  STW     .D2    B4, *B14(360h)  ; XREF OUT: 0x1182D868:dword_1182D868
  1180338C  6ED70002                  LDW     .D2    *B14(35Ch), B4  ; XREF OUT: 0x1182D864:dword_1182D864
  11803390  00600000                  NOP            4
  11803394  7ED90002                  STW     .D2    B4, *B14(364h)  ; XREF OUT: 0x1182D86C:dword_1182D86C
  11803398  6E7C8002                  LDW     .D2    *B14(1F0h), B5  ; XREF OUT: 0x1182D6F8:dword_1182D6F8
  1180339C  2ACD4C02                  MVK     .S2    0FFFF999Ah, B4
  118033A0  EA042002                  MVKH    .S2    40090000h, B4
  118033A4  280FE001                  MVK     .S1    0FFFFC01Eh, A3
  118033A8  68A19F01                  MVKH    .S1    3F420000h, A3
  118033AC  028E1402                  MPYSP   .M2    B4, B5, B4
  118033B0  00600000                  NOP            4
  118033B4  007E1102                  MPYSP   .M1X   A11, B4, A4
  118033B8  00400000                  NOP            3
  118033BC  006E9008                  MPYSP   .M1    A3, A4, A17
  118033C0  6ED50002                  LDW     .D2    *B14(354h), B4  ; XREF OUT: 0x1182D85C:dword_1182D85C
  118033C4  6E6C                      NOP            4
  118033C6  4126                      ADD     .L2    1, B4, B4
  118033C8  5A6F1002                  AND     .L2    3, B4, B4
  118033CC  7ED50002                  STW     .D2    B4, *B14(354h)  ; XREF OUT: 0x1182D85C:dword_1182D85C
  118033D0  28BC4402                  MVK     .S1    0FFFF8978h, A4
  118033D4  938DFA1F                  CALLP   .S2    sub_1180082C, B3  ; XREF OUT: 0x1180082C:sub_1180082C
  118033D8  E9C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818978:unk_11818978
  118033DC  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  118033E0  8798              ||      MV      .L2X   A17, B4
  118033E2  4792                      MV      .L2X   A4, B4
  118033E4  F6563402                  STW     .D2    B4, *B13++(8)
  118033E8  28BC4402                  MVK     .S1    0FFFF8978h, A4
  118033EC  9389FA1F                  CALLP   .S2    sub_1180082C, B3  ; XREF OUT: 0x1180082C:sub_1180082C
  118033F0  E9C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818978:unk_11818978
  118033F4  DA1F4402          ||      MV      .L2X   A17, B4
  118033F8  28D08001                  MVK     .S1    1A0h, A3
  118033FC  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11803400  7860B401                  ADD     .L1    A3, A13, A3
  11803404  74020C02                  STW     .D1    A4, *A3
  11803408  58A38001                  MVK     .L1    0, A3
  1180340C  7436BC01                  STW     .D1    A3, *A15++(4)
  11803410  E6E23D02                  LDW     .D2    *B15(3Ch), B4
  11803414  5800B506                  ADD     .L1    8, A13, A13
  11803418  6E4C                      NOP            3
  1180341A  00FE                      ADD     .L1X   -1, B4, A0
  1180341C  002000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11803420  41EE              ||      ADD     .L2    -1, B4, B4
  11803422  C5FD                      STW     .D2    A8, *-B15(3Ch)
  11803424  90B7FFCF          ||[A0]  B       .S1    loc_118031DC  ; XREF OUT: 0x118031DC:loc_118031DC
  11803428  208130D1            [!A0] BNOP    .S1    loc_11803680, 4  ; XREF OUT: 0x11803680:loc_11803680
  1180342C  00000000                  NOP
loc_11803430:
  ; XREF IN: 0x118031CC(Code_Near_Jump), 0x11803678(Code_Near_Jump)
  11803430  6ED50002                  LDW     .D2    *B14(354h), B4  ; XREF OUT: 0x1182D85C:dword_1182D85C
  11803434  6402AC01                  LDW     .D1    *A11, A3
  11803438  28D04402                  MVK     .S1    0FFFF89A0h, A4
  1180343C  020020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11803440  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118189A0:unk_118189A0
  11803444  00000000                  NOP
  11803448  429C3C02                  ADDAW   .D2    B15, B4, B4
  1180344C  4DD0                      LDW     .D2    *B4(18h), B4
  1180344E  6E2C                      NOP            2
  11803450  907DFA0F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  11803454  62018901                  ADDKPC  .S2    loc_11803464, B3, 0  ; XREF OUT: 0x11803464:loc_11803464
  11803458  029E0C02                  MPYSP   .M2X   B4, A3, B4
  1180345C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11803460  00400000                  NOP            3
loc_11803464:
  ; XREF IN: 0x11803454(Code_Near_Jump)
  11803464  6ED50002                  LDW     .D2    *B14(354h), B4  ; XREF OUT: 0x1182D85C:dword_1182D85C
  11803468  6436AC01                  LDW     .D1    *A11++(4), A3
  1180346C  7CD60002                  STW     .D2    A4, *B14(358h)  ; XREF OUT: 0x1182D860:dword_1182D860
  11803470  28E44402                  MVK     .S1    0FFFF89C8h, A4
  11803474  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118189C8:unk_118189C8
  11803478  429C3C02                  ADDAW   .D2    B15, B4, B4
  1180347C  E6421102                  LDW     .D2    *B4(28h), B4
  11803480  00600000                  NOP            4
  11803484  9375FA1F                  CALLP   .S2    sub_1180082C, B3  ; XREF OUT: 0x1180082C:sub_1180082C
  11803488  029E0C02          ||      MPYSP   .M2X   B4, A3, B4
  1180348C  7CD70002                  STW     .D2    A4, *B14(35Ch)  ; XREF OUT: 0x1182D864:dword_1182D864
  11803490  6ED60002                  LDW     .D2    *B14(358h), B4  ; XREF OUT: 0x1182D860:dword_1182D860
  11803494  008E9001                  MPYSP   .M1    A4, A4, A3
  11803498  00400000                  NOP            3
  1180349C  028E9002                  MPYSP   .M2    B4, B4, B5
  118034A0  00600000                  NOP            4
  118034A4  18729401                  ADDSP   .L1X   A3, B5, A3
  118034A8  59A30003                  MVK     .L1    0, A6
  118034AC  A97BE303          ||      MVK     .S1    0FFFFC6F7h, A7
  118034B0  6ED90003          ||      LDW     .D2    *B14(364h), B6  ; XREF OUT: 0x1182D86C:dword_1182D86C
  118034B4  68589F03                  MVKH    .S1    3EB00000h, A7
  118034B8  68005003                  MVKH    .S1    0A0000000h, A6
  118034BC  A0000C04                  SPDP    .S1    A3, A9:A8
  118034C0  00000000                  NOP
  118034C4  200B2504                  ABSDP   .S1    A9:A8, A9:A8
  118034C8  028E1802                  MPYSP   .M2    B4, B6, B4
  118034CC  A00A1900                  CMPLTDP .S1    A9:A8, A7:A6, A0
  118034D0  6E0C                      NOP
  118034D2  2A88                [A0]  BNOP    .S1    loc_11803500, 4  ; XREF OUT: 0x11803500:loc_11803500
  118034D4  6FD880D2          ||[!A0] LDW     .D2    *B14(360h), B5  ; XREF OUT: 0x1182D868:dword_1182D868
  118034D8  58A300C6          ||[A0]  MVK     .L1    0, A12
  118034DC  008200E2          .fphead n, l, W, BU, br, nosat, 0010000b
  118034E0  009E14D2            [!A0] MPYSP   .M1X   A4, B5, A4
  118034E4  00000000                  NOP
  118034E8  10202500                  B       .S1    sub_11815DE0  ; XREF OUT: 0x11815DE0:sub_11815DE0
  118034EC  62018601                  ADDKPC  .S2    loc_118034F8, B3, 0  ; XREF OUT: 0x118034F8:loc_118034F8
  118034F0  B8921002                  SUBSP   .L1X   B4, A4, A4
  118034F4  C791                      MV      .L2X   A3, B4
  118034F6  6E2C                      NOP            2
loc_118034F8:
  ; XREF IN: 0x118034EC(Code_Near_Jump)
  118034F8  D80F1006                  MV      .L1    A4, A12
  118034FC  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
loc_11803500:
  ; XREF IN: 0x118034D2(Code_Near_Jump)
  11803500  008E3102                  MPYSP   .M1    A12, A12, A4
  11803504  2A197402                  MVK     .S2    0FFFFE832h, B4
  11803508  280DB701                  MVK     .S1    6E1Ah, A3
  1180350C  6A021D02                  MVKH    .S2    3A040000h, B4
  11803510  008E9102                  MPYSP   .M1    A12, A4, A5
  11803514  684CDF01                  MVKH    .S1    0BE980000h, A3
  11803518  029E9002                  MPYSP   .M2X   B4, A4, B5
  1180351C  2A52A90F                  MVK     .S2    52A4h, B31
  11803520  006E9401                  MPYSP   .M1    A3, A5, A3
  11803524  6A909F0F                  MVKH    .S2    3F200000h, B31
  11803528  02FE3302                  MPYSP   .M2X   B31, A12, B4
  1180352C  00200000                  NOP            2
  11803530  1AB28C02                  ADDSP   .L2X   B5, A3, B5
  11803534  00400000                  NOP            3
  11803538  3AA29005                  SUBSP   .L2    B5, B4, B11
  1180353C  2A333302                  MVK     .S2    6666h, B4
  11803540  6AB35F02                  MVKH    .S2    0BF660000h, B4
  11803544  00000000                  NOP
  11803548  A26E1100                  CMPLTSP .S2    B11, B4, B0
  1180354C  DA0F9025            [B0]  MV      .L2    B4, B11
  11803550  2A333302                  MVK     .S2    6666h, B4
  11803554  6AB31F02                  MVKH    .S2    3F660000h, B4
  11803558  626E1100                  CMPGTSP .S2    B11, B4, B0
  1180355C  DA0F9025            [B0]  MV      .L2    B4, B11
  11803560  2BCD4C02                  MVK     .S2    0FFFF999Ah, B4
  11803564  9059FA0F          ||      B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  11803568  EA0C1F02                  MVKH    .S2    3E190000h, B4
  1180356C  028E2C02                  MPYSP   .M2    B4, B11, B4
  11803570  28A84402                  MVK     .S1    0FFFF8950h, A4
  11803574  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818950:unk_11818950
  11803578  62018701                  ADDKPC  .S2    loc_1180357C, B3, 0  ; XREF OUT: 0x1180357C:loc_1180357C
loc_1180357C:
  ; XREF IN: 0x11803578(Code_Near_Jump)
  1180357C  D80F9006                  MV      .L1    A4, A13
  11803580  58A38001                  MVK     .L1    0, A3
  11803584  881D8F01                  SET     .S1    A3, 24, 29, A3
  11803588  017E2C02                  MPYSP   .M1X   A3, B11, A4
  1180358C  6E7C0002          ||      LDW     .D2    *B14(1F0h), B4  ; XREF OUT: 0x1182D6F8:dword_1182D6F8
  11803590  58A3800F                  MVK     .L1    0, A31
  11803594  88FFFF01                  SET     .S1    A31, 31, 31, A3
  11803598  00000000                  NOP
  1180359C  F88D8C01                  XOR     .L1    A4, A3, A3
  118035A0  9389FE1F                  CALLP   .S2    sub_118029EC, B3  ; XREF OUT: 0x118029EC:sub_118029EC
  118035A4  007E1002          ||      MPYSP   .M1X   A3, B4, A4
  118035A8  3DCE                      LDW     .D2    *-B15(48h), A7
  118035AA  6E6C                      NOP            4
  118035AC  74360C02                  STW     .D1    A4, *A3++(4)
  118035B0  F442BE01                  STW     .D2    A3, *B15(48h)
  118035B4  1A622D02                  ADDSP   .L2    B11, B11, B4
  118035B8  00400000                  NOP            3
  118035BC  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  118035C0  F6362802                  STW     .D2    B4, *B10++(4)
  118035C4  3DEE                      LDW     .D2    *-B15(4Ch), A7
  118035C6  2606                      MVK     .L1    0, A4
  118035C8  00400000                  NOP            3
  118035CC  74560C02                  STW     .D1    A4, *A3++(8)
  118035D0  35EE                      STW     .D2    A7, *-B15(4Ch)
  118035D2  4662                      MV      .L1    A4, A3
  118035D4  7402A801                  STW     .D1    A3, *A10
  118035D8  6ED60002                  LDW     .D2    *B14(358h), B4  ; XREF OUT: 0x1182D860:dword_1182D860
  118035DC  000040E2          .fphead n, l, W, BU, nobr, nosat, 0010010b
  118035E0  00600000                  NOP            4
  118035E4  7ED80002                  STW     .D2    B4, *B14(360h)  ; XREF OUT: 0x1182D868:dword_1182D868
  118035E8  6ED70002                  LDW     .D2    *B14(35Ch), B4  ; XREF OUT: 0x1182D864:dword_1182D864
  118035EC  00600000                  NOP            4
  118035F0  7ED90002                  STW     .D2    B4, *B14(364h)  ; XREF OUT: 0x1182D86C:dword_1182D86C
  118035F4  6E7C0002                  LDW     .D2    *B14(1F0h), B4  ; XREF OUT: 0x1182D6F8:dword_1182D6F8
  118035F8  2ACDCC02                  MVK     .S2    0FFFF999Ah, B5
  118035FC  EA04A002                  MVKH    .S2    40090000h, B5
  11803600  280FE001                  MVK     .S1    0FFFFC01Eh, A3
  11803604  68A19F01                  MVKH    .S1    3F420000h, A3
  11803608  02AE1002                  MPYSP   .M2    B5, B4, B4
  1180360C  00600000                  NOP            4
  11803610  00BE1102                  MPYSP   .M1X   A13, B4, A4
  11803614  00400000                  NOP            3
  11803618  006E9008                  MPYSP   .M1    A3, A4, A17
  1180361C  6ED50002                  LDW     .D2    *B14(354h), B4  ; XREF OUT: 0x1182D85C:dword_1182D85C
  11803620  6E6C                      NOP            4
  11803622  4126                      ADD     .L2    1, B4, B4
  11803624  5A6F1002                  AND     .L2    3, B4, B4
  11803628  7ED50002                  STW     .D2    B4, *B14(354h)  ; XREF OUT: 0x1182D85C:dword_1182D85C
  1180362C  28BC4402                  MVK     .S1    0FFFF8978h, A4
  11803630  9341FA1F                  CALLP   .S2    sub_1180082C, B3  ; XREF OUT: 0x1180082C:sub_1180082C
  11803634  E9C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818978:unk_11818978
  11803638  8798              ||      MV      .L2X   A17, B4
  1180363A  4792                      MV      .L2X   A4, B4
  1180363C  000020E8          .fphead n, l, W, BU, nobr, nosat, 1000001b
  11803640  F6563002                  STW     .D2    B4, *B12++(8)
  11803644  28BC4402                  MVK     .S1    0FFFF8978h, A4
  11803648  933DFA1F                  CALLP   .S2    sub_1180082C, B3  ; XREF OUT: 0x1180082C:sub_1180082C
  1180364C  E9C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818978:unk_11818978
  11803650  DA1F4402          ||      MV      .L2X   A17, B4
  11803654  28D08001                  MVK     .S1    1A0h, A3
  11803658  7860A801                  ADD     .L1    A3, A10, A3
  1180365C  74020C02                  STW     .D1    A4, *A3
  11803660  58A38001                  MVK     .L1    0, A3
  11803664  7436B801                  STW     .D1    A3, *A14++(4)
  11803668  E6223E02                  LDW     .D2    *B15(44h), B4
  1180366C  58002905                  ADD     .L1    8, A10, A10
  11803670  6E4C                      NOP            3
  11803672  00FE                      ADD     .L1X   -1, B4, A0
  11803674  41EE              ||      ADD     .L2    -1, B4, B4
  11803676  45BE                      STW     .D2    A8, *-B15(44h)
  11803678  20A1E8CE          ||[A0]  BNOP    .S1    loc_11803430, 5  ; XREF OUT: 0x11803430:loc_11803430
  1180367C  000A00E6          .fphead n, l, W, BU, nobr, nosat, 0110000b
loc_11803680:
  ; XREF IN: 0x11803428(Code_Near_Jump)
  11803680  2EC20200                  LDB     .D2    *B14(2C2h), B0  ; XREF OUT: 0x1182D7CA:byte_1182D7CA
  11803684  20A12030            [!B0] BNOP    .S1    loc_118036C0, 5  ; XREF OUT: 0x118036C0:loc_118036C0
  11803688  10CBF90F                  B       .S1    sub_118004D8  ; XREF OUT: 0x118004D8:sub_118004D8
  1180368C  2AFC4202                  MVK     .S2    0FFFF85F8h, B4
  11803690  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118185F8:off_118185F8
  11803694  28D04202                  MVK     .S1    0FFFF85A0h, A4
  11803698  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118185A0:unk_118185A0
  1180369C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  118036A0  62018101                  ADDKPC  .S2    loc_118036A4, B3, 0  ; XREF OUT: 0x118036A4:loc_118036A4
loc_118036A4:
  ; XREF IN: 0x118036A0(Code_Near_Jump)
  118036A4  58A38001                  MVK     .L1    0, A3
  118036A8  7CBF8001                  STW     .D2    A3, *B14(2FCh)  ; XREF OUT: 0x1182D804:dword_1182D804
  118036AC  7CC08001                  STW     .D2    A3, *B14(300h)  ; XREF OUT: 0x1182D808:dword_1182D808
  118036B0  DA1F0C02                  MV      .L2X   A3, B4
  118036B4  7EC10002                  STW     .D2    B4, *B14(304h)  ; XREF OUT: 0x1182D80C:dword_1182D80C
  118036B8  3FC20202                  STB     .D2    B4, *B14(2C2h)  ; XREF OUT: 0x1182D7CA:byte_1182D7CA
  118036BC  00000000          ||      NOP
loc_118036C0:
  ; XREF IN: 0x11803684(Code_Near_Jump)
  118036C0  29108009                  MVK     .S1    20h, A19
  118036C4  AA2F0004          ||      MVK     .S2    5Fh, B8
  118036C8  2BB0F202                  MVK     .S2    0FFFFE560h, B5
  118036CC  29D04209          ||      MVK     .S1    0FFFF85A0h, A18
  118036D0  5AA39000          ||      MVK     .L2    4, B1
  118036D4  6B689F02                  MVKH    .S2    3ED00000h, B5
  118036D8  E8C00809          ||      MVKH    .S1    11810000h, A18  ; XREF OUT: 0x118185A0:unk_118185A0
  118036DC  2A1C4302                  MVK     .S2    0FFFF8638h, B4
  118036E0  EBC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11818638:unk_11818638
  118036E4  C63A              ||      MV      .L1X   B5, A17
  118036E6  718E                      ADD     .L2    -4, B4, B7
loc_118036E8:
  ; XREF IN: 0x118037B4(Code_Near_Jump)
  118036E8  9029FA0F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  118036EC  E6321C02                  LDW     .D2    *++B7(4), B4
  118036F0  62418601                  ADDKPC  .S2    loc_118036F8, B3, 2  ; XREF OUT: 0x118036F8:loc_118036F8
  118036F4  D80F4802                  MV      .L1    A18, A4
loc_118036F8:
  ; XREF IN: 0x118036F0(Code_Near_Jump)
  118036F8  6EC10002                  LDW     .D2    *B14(304h), B4  ; XREF OUT: 0x1182D80C:dword_1182D80C
  118036FC  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11803700  200F9001                  ABSSP   .S1    A4, A3
  11803704  606EC401                  CMPGTSP .S1    A3, A17, A3
  11803708  6E2C                      NOP            2
  1180370A  3072                      ADD     .L1X   A3, B4, A3
  1180370C  6EBF8002                  LDW     .D2    *B14(2FCh), B5  ; XREF OUT: 0x1182D804:dword_1182D804
  11803710  6E6C                      NOP            4
  11803712  C126                      ADD     .L2    1, B5, B4
  11803714  FAAA2000                  CMPLT   .L2    B5, B8, B0
  11803718  21815820            [B0]  BNOP    .S1    loc_118037B0, 4  ; XREF OUT: 0x118037B0:loc_118037B0
  1180371C  000080E2          .fphead n, l, W, BU, nobr, nosat, 0010100b
  11803720  7CC18021          ||[B0]  STW     .D2    A3, *B14(304h)  ; XREF OUT: 0x1182D80C:dword_1182D80C
  11803724  7EBF0022            [B0]  STW     .D2    B4, *B14(2FCh)  ; XREF OUT: 0x1182D804:dword_1182D804
  11803728  28003002                  MVK     .S1    6000h, A4
  1180372C  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816000:unk_11816000
  11803730  64021002                  LDW     .D1    *A4, A4
  11803734  6EC00002                  LDW     .D2    *B14(300h), B4  ; XREF OUT: 0x1182D808:dword_1182D808
  11803738  2A80FF02                  MVK     .S2    0FFFFFF00h, B5
  1180373C  00200000                  NOP            2
  11803740  786F1200                  AND     .L1    A19, A4, A0
  11803744  58098CD1            [!A0] INTSP   .L1    A3, A3
  11803748  A86666D2            [!A0] MVK     .S1    0FFFFCCCDh, A4
  1180374C  680620D2            [!A0] MVKH    .S1    400C0000h, A4
  11803750  2A3C30D3            [!A0] MVK     .S2    6078h, B6
  11803754  008E8CD1            [!A0] MPYSP   .M1    A4, A3, A3
  11803758  EAC008D3            [!A0] MVKH    .S2    11810000h, B6  ; XREF OUT: 0x11816078:unk_11816078
  1180375C  00200000                  NOP            2
  11803760  78018CD1            [!A0] SPTRUNC .L1    A3, A3
  11803764  00400000                  NOP            3
  11803768  B40299D1            [!A0] STB     .D2    A3, *B6(8)
  1180376C  B62219D2            [!A0] STB     .D2    B4, *B6(9)
  11803770  2B3C30C3            [A0]  MVK     .S2    6078h, B6
  11803774  A87F80C1          ||[A0]  MVK     .S1    0FFh, A3
  11803778  EAC008C3            [A0]  MVKH    .S2    11810000h, B6  ; XREF OUT: 0x11816078:unk_11816078
  1180377C  B40299C1            [A0]  STB     .D2    A3, *B6(8)
  11803780  B62219C2            [A0]  STB     .D2    B4, *B6(9)
  11803784  58A38001                  MVK     .L1    0, A3
  11803788  7CBF8001                  STW     .D2    A3, *B14(2FCh)  ; XREF OUT: 0x1182D804:dword_1182D804
  1180378C  DA1F0C03                  MV      .L2X   A3, B6
  11803790  7EC10003                  STW     .D2    B6, *B14(304h)  ; XREF OUT: 0x1182D80C:dword_1182D80C
  11803794  6126                      ADD     .L2    1, B4, B6
  11803796  23E7                      SHR     .S2    B6, 7, B6
  11803798  431F                      SHRU    .S2    B6, 18h, B6
  1180379A  6183                      ADD     .L2    B4, B6, B6
  1180379C  000000EC          .fphead n, l, W, BU, nobr, nosat, 1100000b
  118037A0  5A201803                  ADD     .L2    1, B6, B6
  118037A4  7AAF9802                  AND     .L2    B5, B6, B5
  118037A8  C18A                      SUB     .L2    B4, B5, B4
  118037AA  4126                      ADD     .L2    1, B4, B4
  118037AC  7EC00002                  STW     .D2    B4, *B14(300h)  ; XREF OUT: 0x1182D808:dword_1182D808
loc_118037B0:
  ; XREF IN: 0x11803718(Code_Near_Jump)
  118037B0  5AE08700                  SUB     .L2    B1, 1, B1
  118037B4  10E9FF4F            [B1]  B       .S1    loc_118036E8  ; XREF OUT: 0x118036E8:loc_118036E8
  118037B8  20818C53            [!B1] BNOP    .S1    loc_11803EB8, 4  ; XREF OUT: 0x11803EB8:loc_11803EB8
  118037BC  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  118037C0  00000000                  NOP
loc_118037C4:
  ; XREF IN: 0x11803104(Code_Near_Jump)
  118037C4  AB3BDF03                  MVK     .S2    0FFFFBE77h, B7
  118037C8  A9ED8702          ||      MVK     .S1    0FDBh, A5
  118037CC  59103D06          ||      ADD     .L1X   8, B15, A12
  118037D0  4300800F          ||      MVK     .D2    0, B31
  118037D4  2786              ||      MVK     .L2    4, B4
  118037D6  45BE                      STW     .D2    A8, *-B15(44h)
  118037D8  E9E49F02          ||      MVKH    .S1    3FC90000h, A5
  118037DC  000800E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  118037E0  AB8F4204          ||      MVK     .S2    0FFFF851Fh, B8
  118037E4  5AA38006          ||      MVK     .L2    0, B13
  118037E8  EBBFDF03                  MVKH    .S2    0BF7F0000h, B7
  118037EC  291C4305          ||      MVK     .S1    0FFFF8638h, A10
  118037F0  F6E2BD0F          ||      STW     .D2    B31, *B15(3Ch)
  118037F4  EB912004                  MVKH    .S2    41230000h, B8
  118037F8  E8C00805          ||      MVKH    .S1    11810000h, A10  ; XREF OUT: 0x11818638:unk_11818638
  118037FC  D81F9C05                  MV      .L1X   B7, A11
  11803800  06B4                      MV      .L1X   B8, A5
  11803802  C716              ||      MV      .L2X   A5, B8
loc_11803804:
  ; XREF IN: 0x11803D28(Code_Near_Jump)
  11803804  6432BC01                  LDW     .D1    *++A15(4), A3
  11803808  28E8C303                  MVK     .S1    0FFFF87D0h, A7
  1180380C  E8C08803                  MVKH    .S1    11810000h, A7  ; XREF OUT: 0x118187D0:unk_118187D0
  11803810  6E2C                      NOP            2
  11803812  B401                      STW     .D1    A3, *A7
  11803814  5AA30003                  MVK     .L2    0, B6
  11803818  2B541202                  MVK     .S2    24A8h, B4
  1180381C  010020E2          .fphead n, l, W, BU, nobr, nosat, 0010001b
  11803820  5AA3BC0F          ||      MVK     .L2    15, B31
  11803824  6AC10802                  MVKH    .S2    11820000h, B4  ; XREF OUT: 0x118224A8:flt_118224A8
  11803828  A2037C07                  MVC     .S2    B31, RILC
  1180382C  5BE07F02                  SUB     .L2    B31, 1, B4
  11803830  46D2              ||      MV      .L1X   B4, A6
  11803832  E70D                      SPLOOPD        4
  11803834  C7B3              ||      MV      .L2X   A7, B5
  11803836  6FDA              ||      MVC     .S2    B4, ILC
  11803838  4C0D                      LDW     .D1    *A6++(4), A4
  1180383A  CD1C              ||      LDW     .D2    *B5++(4), B4
  1180383C  001610EE          .fphead p, l, W, BU, nobr, nosat, 1110000b
  11803840  009E9001                  MPYSP   .M1X   A4, B4, A3
  11803844  6E0C                      NOP
  11803846  672C                      SPMASK         1
  11803848  46B3              ||      MV      .L1X   B6, A5
  1180384A  6E0C                      NOP
  1180384C  01408308                  SPKERNEL        1,2
  11803850  18629402          ||      ADDSP   .L1    A3, A5, A5
  11803854  6E6C                      NOP            4
  11803856  C7D2                      MV      .L2X   A5, B6
  11803858  D80F9C01                  MV      .L1    A7, A3
  1180385C  0800C0E4          .fphead n, l, W, BU, nobr, nosat, 0100110b
  11803860  64E20C0C                  LDW     .D1    *A3(1Ch), A24
  11803864  65630C03                  LDDW    .D1    *A3(18h), A7:A6
  11803868  1308              ||      MVK     .S2    8, B0
  1180386A  47E0                      MV      .L2    B0, B7
  1180386C  65830C0A          ||      LDDW    .D1    *A3(20h), A21:A20
  11803870  4F28              ||      MV      .S2    B0, B17
  11803872  C7EC                      MV      .L2    B1, B31
  11803874  64430C09          ||      LDDW    .D1    *A3(10h), A19:A18
  11803878  C0DE0C0B                  ADDAD   .D1    A3, 6, A22
  1180387C  200288E2          .fphead n, h, W, BU, nobr, nosat, 0010100b
  11803880  64230C08                  LDDW    .D1    *A3(8), A17:A16
  11803884  C15DD80B                  SUBAW   .D1    A22, 2, A23
  11803888  C683              ||      MV      .L1    A7, A4
  1180388A  06AA                      MV      .L1    A20, A5
  1180388C  66A30C02          ||      LDDW    .D1    *A3(28h), B5:B4
  11803890  67C30C04                  LDDW    .D1    *A3(30h), B9:B8
  11803894  FAF24208          ||      SUB     .L2X   A23, B16, B16
  11803898  65030C04                  LDDW    .D1    *A3, A9:A8
  1180389C  200080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  118038A0  FA009E03          ||      SUB     .L2    B16, B7, B7
  118038A4  C5034002                  STDW    .D2    A5:A4, *B16
  118038A8  46A3              ||      MV      .L1    A6, A5
  118038AA  8E89              ||      MV      .S1    A19, A4
  118038AC  FAE0C408          ||      SUB     .L2    B7, B17, B17
  118038B0  C5031C02                  STDW    .D2    A5:A4, *B7
  118038B4  8688              ||      MV      .L1    A17, A4
  118038B6  0EA9              ||      MV      .S1    A18, A5
  118038B8  06A8                      MV      .L1    A16, A5
  118038BA  C70A              ||      MV      .L2    B5, B16
  118038BC  303480EC          .fphead n, l, W, BU, nobr, nosat, 1100100b
  118038C0  C5034402          ||      STDW    .D2    A5:A4, *B17
  118038C4  4FA2              ||      MV      .S2    B4, B5
  118038C6  979A                      MV      .D2X   A21, B4
  118038C8  A306A008          ||      MV      .S2    B8, B17
  118038CC  77C28D04          ||      STW     .D1    B9, *A3(38h)
  118038D0  FA207E04          ||      SUB     .L2    B17, B31, B8
  118038D4  47035808                  STDW    .D1    B17:B16, *A22
  118038D8  D80F2402          ||      MV      .L1    A9, A4
  118038DC  080040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  118038E0  C5032002                  STDW    .D2    A5:A4, *B8
  118038E4  46035C02          ||      STDW    .D1    B5:B4, *A23
  118038E8  74220C04                  STW     .D1    A8, *A3(4)
  118038EC  6ECF0005                  LDW     .D2    *B14(33Ch), B10  ; XREF OUT: 0x1182D844:dword_1182D844
  118038F0  59A30003                  MVK     .L1    0, A6
  118038F4  A0006002          ||      SPDP    .S1    A24, A5:A4
  118038F8  A2001802                  SPDP    .S2    B6, B5:B4
  118038FC  A87BE303                  MVK     .S1    0FFFFC6F7h, A7
  11803900  208B1402                  ABSDP   .S1    A5:A4, A5:A4
  11803904  228B1402                  ABSDP   .S2    B5:B4, B5:B4
  11803908  68589F03                  MVKH    .S1    3EB00000h, A7
  1180390C  69005003                  MVKH    .S1    0A0000000h, A6
  11803910  C627              ||      MV      .L1    A7, A9
  11803912  4607                      MV      .L1    A6, A8
  11803914  A08A9801                  CMPLTDP .S1    A5:A4, A7:A6, A3
  11803918  A29A2002                  CMPLTDP .S2X   B5:B4, A9:A8, B4
  1180391C  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11803920  6E0C                      NOP
  11803922  8995                      AND     .L2X   B4, A3, B0
  11803924  10060020            [B0]  B       .S1    loc_11803950  ; XREF OUT: 0x11803950:loc_11803950
  11803928  10EC2130            [!B0] B       .S1    sub_11814880  ; XREF OUT: 0x11814880:sub_11814880
  1180392C  5AA30022            [B0]  MVK     .L2    0, B4
  11803930  6C7C0023            [B0]  LDW     .D2    *B14(1F0h), A6  ; XREF OUT: 0x1182D6F8:dword_1182D6F8
  11803934  6E2C                      NOP            2
  11803936  6E0C              ||      NOP
  11803938  6E0C              ||      NOP
  1180393A  6E0C              ||      NOP
  1180393C  001C20EC          .fphead n, l, W, BU, nobr, nosat, 1100001b
  11803940  079C                      MV      .L2X   A24, B4
  11803942  4693              ||      MV      .L1X   B6, A4
  11803944  62018201          ||      ADDKPC  .S2    loc_11803948, B3, 0  ; XREF OUT: 0x11803948:loc_11803948
loc_11803948:
  ; XREF IN: 0x11803944(Code_Near_Jump)
  11803948  DA1F1002                  MV      .L2X   A4, B4
  1180394C  6C7C0003                  LDW     .D2    *B14(1F0h), A6  ; XREF OUT: 0x1182D6F8:dword_1182D6F8
loc_11803950:
  ; XREF IN: 0x11803924(Code_Near_Jump)
  11803950  4692                      MV      .L1X   B4, A4
  11803952  6E0C                      NOP
  11803954  BA922802                  SUBSP   .L2X   A4, B10, B4
  11803958  AAED8702                  MVK     .S2    0FDBh, B5
  1180395C  030020E2          .fphead n, l, W, BU, nobr, nosat, 0010001b
  11803960  EA24A002                  MVKH    .S2    40490000h, B5
  11803964  AAED8703                  MVK     .S2    0FDBh, B7
  11803968  A28E1400                  CMPLTSP .S2    B4, B5, B0
  1180396C  EA64A003                  MVKH    .S2    40C90000h, B7
  11803970  3A821C32            [!B0] SUBSP   .L2    B4, B7, B4
  11803974  AAED8722            [B0]  MVK     .S2    0FDBh, B5
  11803978  EA24E022            [B0]  MVKH    .S2    0C0490000h, B5
  1180397C  00000000                  NOP
  11803980  A38E1420            [B0]  CMPLTSP .S2    B4, B5, B0
  11803984  67C8              ||[!B0] MVK     .L2    0, B0
  11803986  8AA1                      BNOP    .S1    loc_1180398C, 5  ; XREF OUT: 0x1180398C:loc_1180398C
  11803988  1AE21022          ||[B0]  ADDSP   .L2    B7, B4, B4
loc_1180398C:
  ; XREF IN: 0x11803986(Code_Near_Jump)
  1180398C  AB66E602                  MVK     .S2    0FFFFCCCDh, B5
  11803990  6ED10003          ||      LDW     .D2    *B14(344h), B6  ; XREF OUT: 0x1182D84C:dword_1182D84C
  11803994  6AE69E02                  MVKH    .S2    3DCC0000h, B5
  11803998  02AE9002                  MPYSP   .M2    B5, B4, B5
  1180399C  088040E0          .fphead n, l, W, BU, br, nosat, 0000010b
  118039A0  00400000                  NOP            3
  118039A4  1AA21803                  ADDSP   .L2    B5, B6, B6
  118039A8  AAED8702                  MVK     .S2    0FDBh, B5
  118039AC  EAE49F02                  MVKH    .S2    3FC90000h, B5
  118039B0  00000000                  NOP
  118039B4  A2CE9400                  CMPLTSP .S2    B6, B5, B1
  118039B8  3AC21453            [!B1] SUBSP   .L2    B6, B5, B6
  118039BC  00400000                  NOP            3
  118039C0  7ED10053            [!B1] STW     .D2    B6, *B14(344h)  ; XREF OUT: 0x1182D84C:dword_1182D84C
  118039C4  ABED8742            [B1]  MVK     .S2    0FDBh, B5
  118039C8  5AA30050          ||[!B1] MVK     .L2    0, B0
  118039CC  EAE4DF42            [B1]  MVKH    .S2    0BFC90000h, B5
  118039D0  62CE1440            [B1]  CMPGTSP .S2    B6, B5, B0
  118039D4  7FD10023            [B0]  STW     .D2    B6, *B14(344h)  ; XREF OUT: 0x1182D84C:dword_1182D84C
  118039D8  5AA30450          ||[!B1] MVK     .L2    1, B0
  118039DC  AAED8732            [!B0] MVK     .S2    0FDBh, B5
  118039E0  EBE49F32            [!B0] MVKH    .S2    3FC90000h, B5
  118039E4  90020000          ||      B       .S1    loc_118039F4  ; XREF OUT: 0x118039F4:loc_118039F4
  118039E8  1AA21833            [!B0] ADDSP   .L2    B5, B6, B6
  118039EC  00400000                  NOP            3
  118039F0  7ED10033            [!B0] STW     .D2    B6, *B14(344h)  ; XREF OUT: 0x1182D84C:dword_1182D84C
loc_118039F4:
  ; XREF IN: 0x118039E4(Code_Near_Jump)
  118039F4  AA66E602                  MVK     .S2    0FFFFCCCDh, B5
  118039F8  6A669F02                  MVKH    .S2    3ECC0000h, B5
  118039FC  02AE1002                  MPYSP   .M2    B5, B4, B4
  11803A00  00400000                  NOP            3
  11803A04  1AC21002                  ADDSP   .L2    B6, B4, B4
  11803A08  6E4C                      NOP            3
  11803A0A  47A2                      MV      .L2    B4, B5
  11803A0C  6ED20003                  LDW     .D2    *B14(348h), B6  ; XREF OUT: 0x1182D850:dword_1182D850
  11803A10  A8ED8701                  MVK     .S1    0FDBh, A3
  11803A14  E8E49F01                  MVKH    .S1    3FC90000h, A3
  11803A18  00200000                  NOP            2
  11803A1C  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11803A20  38929802                  SUBSP   .L1X   A4, B6, A5
  11803A24  00400000                  NOP            3
  11803A28  38A28C01                  SUBSP   .L1    A5, A3, A3
  11803A2C  7CD20002                  STW     .D2    A4, *B14(348h)  ; XREF OUT: 0x1182D850:dword_1182D850
  11803A30  D81F9C03                  MV      .L1X   B7, A7
  11803A34  AAED0703                  MVK     .S2    0FDBh, B6
  11803A38  EA242003                  MVKH    .S2    40490000h, B6
  11803A3C  62DE0C00                  CMPGTSP .S2X   B6, A3, B0
  11803A40  38729C31            [!B0] SUBSP   .L1X   A3, B7, A3
  11803A44  A9ED8722            [B0]  MVK     .S1    0FDBh, A5
  11803A48  58A30030          ||[!B0] MVK     .L1    0, A0
  11803A4C  E824E022            [B0]  MVKH    .S1    0C0490000h, A5
  11803A50  A06E1420            [B0]  CMPLTSP .S1    A3, A5, A0
  11803A54  21A10700                  BNOP    .S1    loc_11803A5C, 5  ; XREF OUT: 0x11803A5C:loc_11803A5C
  11803A58  18E28CC1          ||[A0]  ADDSP   .L1    A7, A3, A3
loc_11803A5C:
  ; XREF IN: 0x11803A54(Code_Near_Jump)
  11803A5C  AAED0703                  MVK     .S2    0FDBh, B6
  11803A60  EAE41F03                  MVKH    .S2    3FC90000h, B6
  11803A64  1AC21002                  ADDSP   .L2    B6, B4, B4
  11803A68  00400000                  NOP            3
  11803A6C  1A822805                  ADDSP   .L2    B4, B10, B10
  11803A70  D81F9C02                  MV      .L1X   B7, A5
  11803A74  AAED0702                  MVK     .S2    0FDBh, B4
  11803A78  EA242002                  MVKH    .S2    40490000h, B4
  11803A7C  A24E1100                  CMPLTSP .S2    B10, B4, B0
  11803A80  3A421D35            [!B0] SUBSP   .L2    B10, B7, B10
  11803A84  AAED0722            [B0]  MVK     .S2    0FDBh, B4
  11803A88  EA246022            [B0]  MVKH    .S2    0C0490000h, B4
  11803A8C  6E0C                      NOP
  11803A8E  67C8                [!B0] MVK     .L2    0, B0
  11803A90  A24E1120          ||[B0]  CMPLTSP .S2    B10, B4, B0
  11803A94  21A11000                  BNOP    .S1    loc_11803AA0, 5  ; XREF OUT: 0x11803AA0:loc_11803AA0
  11803A98  1A521525          ||[B0]  ADDSP   .L2X   B10, A5, B10
  11803A9C  800000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
loc_11803AA0:
  ; XREF IN: 0x11803A94(Code_Near_Jump)
  11803AA0  7ECF0005                  STW     .D2    B10, *B14(33Ch)  ; XREF OUT: 0x1182D844:dword_1182D844
  11803AA4  6ED00002                  LDW     .D2    *B14(340h), B4  ; XREF OUT: 0x1182D848:dword_1182D848
  11803AA8  38929002                  SUBSP   .L1X   A4, B4, A5
  11803AAC  7CD00002                  STW     .D2    A4, *B14(340h)  ; XREF OUT: 0x1182D848:dword_1182D848
  11803AB0  AAED0702                  MVK     .S2    0FDBh, B4
  11803AB4  EA242002                  MVKH    .S2    40490000h, B4
  11803AB8  00000000                  NOP
  11803ABC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11803AC0  629E1400                  CMPGTSP .S2X   B4, A5, B0
  11803AC4  38A29C32            [!B0] SUBSP   .L1    A5, A7, A5
  11803AC8  A9ED0722            [B0]  MVK     .S1    0FDBh, A4
  11803ACC  58A30030          ||[!B0] MVK     .L1    0, A0
  11803AD0  E8246022            [B0]  MVKH    .S1    0C0490000h, A4
  11803AD4  A0AE1020            [B0]  CMPLTSP .S1    A5, A4, A0
  11803AD8  21A10800                  BNOP    .S1    loc_11803AE0, 5  ; XREF OUT: 0x11803AE0:loc_11803AE0
  11803ADC  18E294C2          ||[A0]  ADDSP   .L1    A7, A5, A5
loc_11803AE0:
  ; XREF IN: 0x11803AD8(Code_Near_Jump)
  11803AE0  A8C17C02                  MVK     .S1    0FFFFF983h, A4
  11803AE4  68511F02                  MVKH    .S1    3EA20000h, A4
  11803AE8  00000000                  NOP
  11803AEC  02BE1005                  MPYSP   .M2X   B5, A4, B10
  11803AF0  00CE1402                  MPYSP   .M1    A6, A5, A4
  11803AF4  00400000                  NOP            3
  11803AF8  74022802                  STW     .D1    A4, *A10
  11803AFC  6ED30003                  LDW     .D2    *B14(34Ch), B6  ; XREF OUT: 0x1182D854:dword_1182D854
  11803B00  AA66E602                  MVK     .S2    0FFFFCCCDh, B5
  11803B04  6AE69E02                  MVKH    .S2    3DCC0000h, B5
  11803B08  00200000                  NOP            2
  11803B0C  3A421902                  SUBSP   .L2    B10, B6, B4
  11803B10  00400000                  NOP            3
  11803B14  628E1400                  CMPGTSP .S2    B4, B5, B0
  11803B18  1AA21825            [B0]  ADDSP   .L2    B5, B6, B10
  11803B1C  A9666637            [!B0] MVK     .S1    0FFFFCCCDh, A14
  11803B20  58A30020          ||[B0]  MVK     .L1    0, A0
  11803B24  68E65E37            [!B0] MVKH    .S1    0BDCC0000h, A14
  11803B28  60DE1130            [!B0] CMPGTSP .S1X   A14, B4, A0
  11803B2C  1BD238C5            [A0]  ADDSP   .L2X   B6, A14, B10
  11803B30  4AA2              ||      BNOP    .S1    loc_11803B32, 5  ; XREF OUT: 0x11803B32:loc_11803B32
loc_11803B32:
  ; XREF IN: 0x11803B30(Code_Near_Jump)
  11803B32  CDDD                      LDW     .D2    *-B15(38h), A8
  11803B34  028E2805                  MPYSP   .M2    B4, B10, B10
  11803B38  00400000                  NOP            3
  11803B3C  008010E2          .fphead p, l, W, BU, br, nosat, 0010000b
  11803B40  7ED30005                  STW     .D2    B10, *B14(34Ch)  ; XREF OUT: 0x1182D854:dword_1182D854
  11803B44  A8C17C02                  MVK     .S1    0FFFFF983h, A4
  11803B48  68511F02                  MVKH    .S1    3EA20000h, A4
  11803B4C  008E0C02                  MPYSP   .M1    A4, A3, A4
  11803B50  A88FC20F                  MVK     .S1    0FFFF851Fh, A31
  11803B54  E891A00F                  MVKH    .S1    41230000h, A31
  11803B58  00000000                  NOP
  11803B5C  01EE9301                  MPYSP   .M1    A31, A4, A3
  11803B60  9099F90F          ||      B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  11803B64  281C4402                  MVK     .S1    0FFFF8838h, A4
  11803B68  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818838:unk_11818838
  11803B6C  62218501                  ADDKPC  .S2    loc_11803B74, B3, 1  ; XREF OUT: 0x11803B74:loc_11803B74
  11803B70  DA1F0C02                  MV      .L2X   A3, B4
loc_11803B74:
  ; XREF IN: 0x11803B6C(Code_Near_Jump)
  11803B74  A83BDF01                  MVK     .S1    0FFFFBE77h, A3
  11803B78  E8BF9F01                  MVKH    .S1    3F7F0000h, A3
  11803B7C  608E0C00                  CMPGTSP .S1    A4, A3, A0
  11803B80  D80F0CC2            [A0]  MV      .L1    A3, A4
  11803B84  A08E2C00                  CMPLTSP .S1    A4, A11, A0
  11803B88  D80F2CC2            [A0]  MV      .L1    A11, A4
  11803B8C  28FFFF01                  MVK     .S1    0FFFFFFFEh, A3
  11803B90  E87FA501                  MVKH    .S1    4AFF0000h, A3
  11803B94  006E9001                  MPYSP   .M1    A3, A4, A3
  11803B98  00400000                  NOP            3
  11803B9C  78018C01                  SPTRUNC .L1    A3, A3
  11803BA0  6E4C                      NOP            3
  11803BA2  820D                      SHL     .S1    A3, 8, A3
  11803BA4  F402B001                  STW     .D2    A3, *B12
  11803BA8  E6023002                  LDW     .D2    *B12, B4
  11803BAC  00600000                  NOP            4
  11803BB0  76023402                  STW     .D1    B4, *A13
  11803BB4  2A083002                  MVK     .S2    6010h, B4
  11803BB8  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816010:unk_11816010
  11803BBC  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11803BC0  4D10                      LDW     .D2    *B4, B4
  11803BC2  9312                      MVK     .S2    16, B5
  11803BC4  00400000                  NOP            3
  11803BC8  0A181202                  EXTU    .S2    B4, 16, 24, B4
  11803BCC  7A8A1400                  CMPEQ   .L2    B4, B5, B0
  11803BD0  20A17020            [B0]  BNOP    .S1    loc_11803CA0, 5  ; XREF OUT: 0x11803CA0:loc_11803CA0
  11803BD4  6E7C0002                  LDW     .D2    *B14(1F0h), B4  ; XREF OUT: 0x1182D6F8:dword_1182D6F8
  11803BD8  A605                      MVK     .L1    0, A3
  11803BDA  A2F9                      SET     .S1    A3, 31, 31, A3
  11803BDC  000020E8          .fphead n, l, W, BU, nobr, nosat, 1000001b
  11803BE0  90C1FD0F                  B       .S1    sub_118029EC  ; XREF OUT: 0x118029EC:sub_118029EC
  11803BE4  F87DA801                  XOR     .L1X   A3, B10, A3
  11803BE8  007E1002                  MPYSP   .M1X   A3, B4, A4
  11803BEC  62418401                  ADDKPC  .S2    loc_11803BF0, B3, 2  ; XREF OUT: 0x11803BF0:loc_11803BF0
loc_11803BF0:
  ; XREF IN: 0x11803BEC(Code_Near_Jump)
  11803BF0  CDFD                      LDW     .D2    *-B15(3Ch), A8
  11803BF2  6E6C                      NOP            4
  11803BF4  7A601102                  ADD     .L2    B11, B4, B4
  11803BF8  526E0102                  ADDK    .S2    732, B4
  11803BFC  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11803C00  F4021002                  STW     .D2    A4, *B4
  11803C04  28084402                  MVK     .S1    0FFFF8810h, A4
  11803C08  9385F91F                  CALLP   .S2    sub_1180082C, B3  ; XREF OUT: 0x1180082C:sub_1180082C
  11803C0C  E9C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818810:unk_11818810
  11803C10  DA0F2802          ||      MV      .L2    B10, B4
  11803C14  2A333302                  MVK     .S2    6666h, B4
  11803C18  6AF31F02                  MVKH    .S2    3FE60000h, B4
  11803C1C  00000000                  NOP
  11803C20  009E9001                  MPYSP   .M1X   A4, B4, A3
  11803C24  2A083002                  MVK     .S2    6010h, B4
  11803C28  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816010:unk_11816010
  11803C2C  C29D9002                  SUBAW   .D2    B4, 4, B5
  11803C30  CD10                      LDW     .D2    *B5, B4
  11803C32  6E6C                      NOP            4
  11803C34  A2299002                  SHRU    .S2    B4, 1, B5
  11803C38  FA8F1402                  OR      .L2    B4, B5, B4
  11803C3C  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11803C40  0ADF1100                  EXTU    .S2    B4, 14, 31, B0
  11803C44  20A10D20            [B0]  BNOP    .S1    loc_11803C74, 5  ; XREF OUT: 0x11803C74:loc_11803C74
  11803C48  907DF90F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  11803C4C  28944402                  MVK     .S1    0FFFF8928h, A4
  11803C50  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818928:unk_11818928
  11803C54  62218701                  ADDKPC  .S2    loc_11803C5C, B3, 1  ; XREF OUT: 0x11803C5C:loc_11803C5C
  11803C58  DA1F0C02                  MV      .L2X   A3, B4
loc_11803C5C:
  ; XREF IN: 0x11803C54(Code_Near_Jump)
  11803C5C  6E7C0002                  LDW     .D2    *B14(1F0h), B4  ; XREF OUT: 0x1182D6F8:dword_1182D6F8
  11803C60  00400000                  NOP            3
  11803C64  10140000                  B       .S1    loc_11803D00  ; XREF OUT: 0x11803D00:loc_11803D00
  11803C68  009E9001                  MPYSP   .M1X   A4, B4, A3
  11803C6C  00400000                  NOP            3
  11803C70  7402B001                  STW     .D1    A3, *A12
loc_11803C74:
  ; XREF IN: 0x11803C44(Code_Near_Jump)
  11803C74  9079F90F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  11803C78  28804402                  MVK     .S1    0FFFF8900h, A4
  11803C7C  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818900:unk_11818900
  11803C80  62218201                  ADDKPC  .S2    loc_11803C88, B3, 1  ; XREF OUT: 0x11803C88:loc_11803C88
  11803C84  DA1F0C02                  MV      .L2X   A3, B4
loc_11803C88:
  ; XREF IN: 0x11803C80(Code_Near_Jump)
  11803C88  6E7C0002                  LDW     .D2    *B14(1F0h), B4  ; XREF OUT: 0x1182D6F8:dword_1182D6F8
  11803C8C  009E9001                  MPYSP   .M1X   A4, B4, A3
  11803C90  00400000                  NOP            3
  11803C94  7402B001                  STW     .D1    A3, *A12
  11803C98  20A14000                  BNOP    .S1    loc_11803D00, 5  ; XREF OUT: 0x11803D00:loc_11803D00
  11803C9C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
loc_11803CA0:
  ; XREF IN: 0x11803BD0(Code_Near_Jump)
  11803CA0  7A603502                  ADD     .L2    B11, B13, B4
  11803CA4  E6021202                  LDW     .D2    *B4(40h), B4
  11803CA8  5AA38002                  MVK     .L2    0, B5
  11803CAC  8A9D9702                  SET     .S2    B5, 28, 29, B5
  11803CB0  00200000                  NOP            2
  11803CB4  5A091002                  INTSP   .L2    B4, B4
  11803CB8  00400000                  NOP            3
  11803CBC  02AE1002                  MPYSP   .M2    B5, B4, B4
  11803CC0  906DF90F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  11803CC4  28304402                  MVK     .S1    0FFFF8860h, A4
  11803CC8  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818860:unk_11818860
  11803CCC  62418401                  ADDKPC  .S2    loc_11803CD0, B3, 2  ; XREF OUT: 0x11803CD0:loc_11803CD0
loc_11803CD0:
  ; XREF IN: 0x11803CCC(Code_Near_Jump)
  11803CD0  A866E601                  MVK     .S1    0FFFFCCCDh, A3
  11803CD4  68A69E01                  MVKH    .S1    3D4C0000h, A3
  11803CD8  006E9001                  MPYSP   .M1    A3, A4, A3
  11803CDC  2A944402                  MVK     .S2    0FFFF8928h, B4
  11803CE0  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11818928:unk_11818928
  11803CE4  6E2C                      NOP            2
  11803CE6  4692                      MV      .L1X   B4, A4
  11803CE8  9369F91F          ||      CALLP   .S2    sub_1180082C, B3  ; XREF OUT: 0x1180082C:sub_1180082C
  11803CEC  DA1F0C02          ||      MV      .L2X   A3, B4
  11803CF0  18829001                  ADDSP   .L1    A4, A4, A3
  11803CF4  00400000                  NOP            3
  11803CF8  7402B001                  STW     .D1    A3, *A12
  11803CFC  080040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
loc_11803D00:
  ; XREF IN: 0x11803C64(Code_Near_Jump), 0x11803C98(Code_Near_Jump)
  11803D00  5B00B506                  ADD     .L2    8, B13, B13
  11803D04  59802805          ||      ADD     .L1    4, A10, A10
  11803D08  E6223E02          ||      LDW     .D2    *B15(44h), B4
  11803D0C  E6E2BD0F                  LDW     .D2    *B15(3Ch), B31
  11803D10  58803006                  ADD     .L1    4, A12, A12
  11803D14  5A003106                  ADD     .L2    8, B12, B12
  11803D18  5800B506                  ADD     .L1    8, A13, A13
  11803D1C  59F01300                  SUB     .L1X   A4, 1, A0
  11803D20  51EE              ||      ADD     .L2    -1, B4, B5
  11803D22  55BE                      STW     .D2    A9, *-B15(44h)
  11803D24  5B807C02          ||      ADD     .L2    4, B31, B4
  11803D28  208172CD          ||[A0]  BNOP    .S1    loc_11803804, 4  ; XREF OUT: 0x11803804:loc_11803804
  11803D2C  F6E23D02                  STW     .D2    B4, *B15(3Ch)
  11803D30  2EC10200                  LDB     .D2    *B14(2C1h), B0  ; XREF OUT: 0x1182D7C9:byte_1182D7C9
  11803D34  20A12630            [!B0] BNOP    .S1    loc_11803D6C, 5  ; XREF OUT: 0x11803D6C:loc_11803D6C
  11803D38  10F7F80F                  B       .S1    sub_118004D8  ; XREF OUT: 0x118004D8:sub_118004D8
  11803D3C  020030E0          .fphead p, l, W, BU, nobr, nosat, 0000001b
  11803D40  2AF64202                  MVK     .S2    0FFFF85ECh, B4
  11803D44  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118185EC:off_118185EC
  11803D48  28BC4202                  MVK     .S1    0FFFF8578h, A4
  11803D4C  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818578:unk_11818578
  11803D50  62018501                  ADDKPC  .S2    loc_11803D54, B3, 0  ; XREF OUT: 0x11803D54:loc_11803D54
loc_11803D54:
  ; XREF IN: 0x11803D50(Code_Near_Jump)
  11803D54  58A38001                  MVK     .L1    0, A3
  11803D58  7CBC8001                  STW     .D2    A3, *B14(2F0h)  ; XREF OUT: 0x1182D7F8:dword_1182D7F8
  11803D5C  7CBD8001                  STW     .D2    A3, *B14(2F4h)  ; XREF OUT: 0x1182D7FC:dword_1182D7FC
  11803D60  DA1F0C02                  MV      .L2X   A3, B4
  11803D64  7EBE0002                  STW     .D2    B4, *B14(2F8h)  ; XREF OUT: 0x1182D800:dword_1182D800
  11803D68  3EC10202                  STB     .D2    B4, *B14(2C1h)  ; XREF OUT: 0x1182D7C9:byte_1182D7C9
loc_11803D6C:
  ; XREF IN: 0x11803D34(Code_Near_Jump)
  11803D6C  AA2F8006                  MVK     .S2    5Fh, B13
  11803D70  2B1C4302                  MVK     .S2    0FFFF8638h, B4
  11803D74  A9991906          ||      MVK     .S1    3333h, A12
  11803D78  58A31005          ||      MVK     .L1    4, A10
  11803D7C  EBC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11818638:unk_11818638
  11803D80  28BCC206          ||      MVK     .S1    0FFFF8578h, A13
  11803D84  2B00F005                  MVK     .S2    0FFFFE000h, B11
  11803D88  295C8F05          ||      MVK     .S1    1EB8h, A11
  11803D8C  5A801305          ||      SUB     .L2    B4, 4, B10
  11803D90  E9591F06                  MVKH    .S1    3EB30000h, A12
  11803D94  6AC9A205          ||      MVKH    .S2    45920000h, B11
  11803D98  E8C08806                  MVKH    .S1    11810000h, A13  ; XREF OUT: 0x11818578:unk_11818578
  11803D9C  E802A005                  MVKH    .S1    40050000h, A11
loc_11803DA0:
  ; XREF IN: 0x11803EB4(Code_Near_Jump)
  11803DA0  9051F90F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  11803DA4  E6322802                  LDW     .D2    *++B10(4), B4
  11803DA8  62418401                  ADDKPC  .S2    loc_11803DB0, B3, 2  ; XREF OUT: 0x11803DB0:loc_11803DB0
  11803DAC  D80F3402                  MV      .L1    A13, A4
loc_11803DB0:
  ; XREF IN: 0x11803DA8(Code_Near_Jump)
  11803DB0  6FBE0003                  LDW     .D2    *B14(2F8h), B6  ; XREF OUT: 0x1182D800:dword_1182D800
  11803DB4  200F9001          ||      ABSSP   .S1    A4, A3
  11803DB8  606E3000                  CMPGTSP .S1    A3, A12, A0
  11803DBC  5AA300D2            [!A0] MVK     .L2    0, B4
  11803DC0  00200000                  NOP            2
  11803DC4  5A2018C3            [A0]  ADD     .L2    1, B6, B6
  11803DC8  7EBE00C3            [A0]  STW     .D2    B6, *B14(2F8h)  ; XREF OUT: 0x1182D800:dword_1182D800
  11803DCC  58A38001                  MVK     .L1    0, A3
  11803DD0  88FD8E01                  SET     .S1    A3, 23, 29, A3
  11803DD4  00000000                  NOP
  11803DD8  DA1F0CC2            [A0]  MV      .L2X   A3, B4
  11803DDC  6EBC8003                  LDW     .D2    *B14(2F0h), B7  ; XREF OUT: 0x1182D7F8:dword_1182D7F8
  11803DE0  6E6C                      NOP            4
  11803DE2  D127                      ADD     .L2    1, B7, B5
  11803DE4  FAEA3400                  CMPLT   .L2    B7, B13, B0
  11803DE8  21A15020            [B0]  BNOP    .S1    loc_11803E80, 5  ; XREF OUT: 0x11803E80:loc_11803E80
  11803DEC  7EBC8022          ||[B0]  STW     .D2    B5, *B14(2F0h)  ; XREF OUT: 0x1182D7F8:dword_1182D7F8
  11803DF0  2800B001                  MVK     .S1    6000h, A3
  11803DF4  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816000:unk_11816000
  11803DF8  64020C02                  LDW     .D1    *A3, A4
  11803DFC  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11803E00  2A80FF03                  MVK     .S2    0FFFFFF00h, B7
  11803E04  6EBD8002                  LDW     .D2    *B14(2F4h), B5  ; XREF OUT: 0x1182D7FC:dword_1182D7FC
  11803E08  B201                      MVK     .S1    32, A3
  11803E0A  6E0C                      NOP
  11803E0C  786F1000                  AND     .L1    A3, A4, A0
  11803E10  5A0918D3            [!A0] INTSP   .L2    B6, B6
  11803E14  A866E6D1            [!A0] MVK     .S1    0FFFFCCCDh, A3
  11803E18  6806A0D1            [!A0] MVKH    .S1    400C0000h, A3
  11803E1C  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11803E20  00200000                  NOP            2
  11803E24  007E98D1            [!A0] MPYSP   .M1X   A3, B6, A3
  11803E28  2A3C30D3            [!A0] MVK     .S2    6078h, B6
  11803E2C  EAC008D3            [!A0] MVKH    .S2    11810000h, B6  ; XREF OUT: 0x11816078:unk_11816078
  11803E30  00000000                  NOP
  11803E34  78018CD1            [!A0] SPTRUNC .L1    A3, A3
  11803E38  00400000                  NOP            3
  11803E3C  B40299D1            [!A0] STB     .D2    A3, *B6(8)
  11803E40  B62299D2            [!A0] STB     .D2    B5, *B6(9)
  11803E44  2B3C30C3            [A0]  MVK     .S2    6078h, B6
  11803E48  A87F80C1          ||[A0]  MVK     .S1    0FFh, A3
  11803E4C  EAC008C3            [A0]  MVKH    .S2    11810000h, B6  ; XREF OUT: 0x11816078:unk_11816078
  11803E50  B40299C1            [A0]  STB     .D2    A3, *B6(8)
  11803E54  B62299C2            [A0]  STB     .D2    B5, *B6(9)
  11803E58  58A38001                  MVK     .L1    0, A3
  11803E5C  7CBC8001                  STW     .D2    A3, *B14(2F0h)  ; XREF OUT: 0x1182D7F8:dword_1182D7F8
  11803E60  7CBE8001                  STW     .D2    A3, *B14(2F8h)  ; XREF OUT: 0x1182D800:dword_1182D800
  11803E64  E126                      ADD     .L2    1, B5, B6
  11803E66  23E7                      SHR     .S2    B6, 7, B6
  11803E68  431F                      SHRU    .S2    B6, 18h, B6
  11803E6A  61A3                      ADD     .L2    B5, B6, B6
  11803E6C  5A201803                  ADD     .L2    1, B6, B6
  11803E70  7AEF1803                  AND     .L2    B7, B6, B6
  11803E74  51AB                      SUB     .L2    B5, B6, B5
  11803E76  D126                      ADD     .L2    1, B5, B5
  11803E78  7EBD8002                  STW     .D2    B5, *B14(2F4h)  ; XREF OUT: 0x1182D7FC:dword_1182D7FC
  11803E7C  0000C0E4          .fphead n, l, W, BU, nobr, nosat, 0100110b
loc_11803E80:
  ; XREF IN: 0x11803DE8(Code_Near_Jump)
  11803E80  6EB80006                  LDW     .D2    *B14(2E0h), B12  ; XREF OUT: 0x1182D7E8:dword_1182D7E8
  11803E84  3B823002                  SUBSP   .L2    B4, B12, B4
  11803E88  10EC2300          ||      B       .S1    sub_11815DE0  ; XREF OUT: 0x11815DE0:sub_11815DE0
  11803E8C  62618501                  ADDKPC  .S2    loc_11803E94, B3, 3  ; XREF OUT: 0x11803E94:loc_11803E94
  11803E90  4692                      MV      .L1X   B4, A4
  11803E92  8785              ||      MV      .L2    B11, B4
loc_11803E94:
  ; XREF IN: 0x11803E8C(Code_Near_Jump)
  11803E94  006E9101                  MPYSP   .M1    A11, A4, A3
  11803E98  00600000                  NOP            4
  11803E9C  000110E2          .fphead p, l, W, BU, nobr, nosat, 0010000b
  11803EA0  1A920D02                  ADDSP   .L2X   B12, A3, B4
  11803EA4  00400000                  NOP            3
  11803EA8  7EB80002                  STW     .D2    B4, *B14(2E0h)  ; XREF OUT: 0x1182D7E8:dword_1182D7E8
  11803EAC  59E02B00                  SUB     .L1    A10, 1, A0
  11803EB0  A0E12B05          ||      ADD     .S1    -1, A10, A10
  11803EB4  20A180CF            [A0]  BNOP    .S1    loc_11803DA0, 5  ; XREF OUT: 0x11803DA0:loc_11803DA0
loc_11803EB8:
  ; XREF IN: 0x118037B8(Code_Near_Jump)
  11803EB8  4DDC                      LDW     .D2    *-B15(8), A8
  11803EBA  A605                      MVK     .L1    0, A3
  11803EBC  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11803EC0  2AD7A302                  MVK     .S2    47AEh, B5
  11803EC4  EA10A002                  MVKH    .S2    40210000h, B5
  11803EC8  88FF8F01                  SET     .S1    A3, 31, 31, A3
  11803ECC  F87D9001                  XOR     .L1X   A3, B4, A3
  11803ED0  007E1402                  MPYSP   .M1X   A3, B5, A4
  11803ED4  52288007                  ADDK    .S2    80, B15
  11803ED8  77C5                      LDDW    .D2    *++B15(8), A11:A10
  11803EDA  77C6                      LDDW    .D2    *++B15(8), A13:A12
  11803EDC  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11803EE0  7767                      LDW     .D2    *++B15(8), A14
  11803EE2  F771                      LDW     .D2    *++B15(8), B3
  11803EE4  77D5                      LDDW    .D2    *++B15(8), B11:B10
  11803EE6  77D6                      LDDW    .D2    *++B15(8), B13:B12
  11803EE8  F767                      LDW     .D2    *++B15(8), A15
  11803EEA  6E0C                      NOP
  11803EEC  62A38C00                  BNOP    .S2    B3, 5
