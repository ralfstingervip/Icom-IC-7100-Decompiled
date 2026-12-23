; ============================================================================
; Function: sub_11809720
; Address:  0x11809720 - 0x1180B428 (size=7432 bytes, chunks=1)
; Callers (1):
;   <- 0x11810684 (sub_1180F498) [Code_Near_Call]
; Callees (11):
;   -> 0x118003C0 (sub_118003C0) [Code_Near_Call]
;   -> 0x118004D8 (sub_118004D8) [Code_Near_Call]
;   -> 0x11815100 (sub_11815100) [Code_Near_Call]
;   -> 0x1180082C (sub_1180082C) [Code_Near_Call]
;   -> 0x1180082C (sub_1180082C) [Code_Near_Jump]
;   -> 0x11815960 (sub_11815960) [Code_Near_Call]
;   -> 0x11815274 (sub_11815274) [Code_Near_Call]
;   -> 0x11800A88 (sub_11800A88) [Code_Near_Call]
;   -> 0x11800C0C (sub_11800C0C) [Code_Near_Call]
;   -> 0x11815BE0 (sub_11815BE0) [Code_Near_Call]
;   -> 0x11815DE0 (sub_11815DE0) [Code_Near_Call]
; ============================================================================

sub_11809720:
  ; XREF IN: 0x11810684(Code_Near_Call)
  11809720  F727                      STW     .D2    A15, *B15--(8)
  11809722  7796                      STDW    .D2    B13:B12, *B15--(8)
  11809724  7795                      STDW    .D2    B11:B10, *B15--(8)
  11809726  F731                      STW     .D2    B3, *B15--(8)
  11809728  7727                      STW     .D2    A14, *B15--(8)
  1180972A  7786                      STDW    .D2    A13:A12, *B15--(8)
  1180972C  C4353C05                  STDW    .D2    A11:A10, *B15--(8)
  11809730  52D4FF07                  ADDK    .S2    -88, B15
  11809734  4746                      MV      .L2    B4, B10
  11809736  4F92              ||      MV      .S2X   A4, B4
  11809738  65EE              ||      STW     .D2    A10, *-B15(4Ch)
  1180973A  45DE                      STW     .D2    A8, *-B15(48h)
  1180973C  000CE0EC          .fphead n, l, W, BU, nobr, nosat, 1100111b
  11809740  2606                      MVK     .L1    0, A4
  11809742  4E12              ||      MV      .S1X   B4, A0
  11809744  F619              ||      MVK     .D1    0, A3
  11809746  4713              ||      MV      .L2X   A6, B0
  11809748  666A                [!A0] MVK     .L1    1, A4
  1180974A  EEE9              ||[!B0] MVK     .S1    1, A3
  1180974C  F86F1000                  OR      .L1    A3, A4, A0
  11809750  909903C0            [A0]  B       .S1    loc_1180B40C  ; XREF OUT: 0x1180B40C:loc_1180B40C
  11809754  00800000                  NOP            5
  11809758  6E080100                  LDW     .D2    *B14(420h), B0  ; XREF OUT: 0x1182D928:dword_1182D928
  1180975C  1700F0E0          .fphead p, l, W, BU, nobr, nosat, 0000111b
  11809760  91050020            [B0]  B       .S1    loc_1180978C  ; XREF OUT: 0x1180978C:loc_1180978C
  11809764  5AA30432          ||[!B0] MVK     .L2    1, B4
  11809768  7E080132            [!B0] STW     .D2    B4, *B14(420h)  ; XREF OUT: 0x1182D928:dword_1182D928
  1180976C  6E090120            [B0]  LDW     .D2    *B14(424h), B0  ; XREF OUT: 0x1182D92C:dword_1182D92C
  11809770  00400000                  NOP            3
  11809774  108CED0F                  B       .S1    sub_118003C0  ; XREF OUT: 0x118003C0:sub_118003C0
  11809778  28A84A02                  MVK     .S1    0FFFF9550h, A4
  1180977C  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11819550:unk_11819550
  11809780  62418101                  ADDKPC  .S2    loc_11809784, B3, 2  ; XREF OUT: 0x11809784:loc_11809784
loc_11809784:
  ; XREF IN: 0x11809780(Code_Near_Jump)
  11809784  6E090100                  LDW     .D2    *B14(424h), B0  ; XREF OUT: 0x1182D92C:dword_1182D92C
  11809788  00400000                  NOP            3
loc_1180978C:
  ; XREF IN: 0x11809760(Code_Near_Jump)
  1180978C  6E0C                      NOP
  1180978E  67EA                [!B0] MVK     .L2    1, B4
  11809790  90070020          ||[B0]  B       .S1    loc_118097BC  ; XREF OUT: 0x118097BC:loc_118097BC
  11809794  7E090132            [!B0] STW     .D2    B4, *B14(424h)  ; XREF OUT: 0x1182D92C:dword_1182D92C
  11809798  6E0A0120            [B0]  LDW     .D2    *B14(428h), B0  ; XREF OUT: 0x1182D930:dword_1182D930
  1180979C  800000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  118097A0  00400000                  NOP            3
  118097A4  1084ED0F                  B       .S1    sub_118003C0  ; XREF OUT: 0x118003C0:sub_118003C0
  118097A8  28BC4A02                  MVK     .S1    0FFFF9578h, A4
  118097AC  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11819578:unk_11819578
  118097B0  62418501                  ADDKPC  .S2    loc_118097B4, B3, 2  ; XREF OUT: 0x118097B4:loc_118097B4
loc_118097B4:
  ; XREF IN: 0x118097B0(Code_Near_Jump)
  118097B4  6E0A0100                  LDW     .D2    *B14(428h), B0  ; XREF OUT: 0x1182D930:dword_1182D930
  118097B8  00400000                  NOP            3
loc_118097BC:
  ; XREF IN: 0x11809790(Code_Near_Jump)
  118097BC  00000000                  NOP
  118097C0  91050020            [B0]  B       .S1    loc_118097EC  ; XREF OUT: 0x118097EC:loc_118097EC
  118097C4  5AA30432          ||[!B0] MVK     .L2    1, B4
  118097C8  7E0A0132            [!B0] STW     .D2    B4, *B14(428h)  ; XREF OUT: 0x1182D930:dword_1182D930
  118097CC  6E0B0120            [B0]  LDW     .D2    *B14(42Ch), B0  ; XREF OUT: 0x1182D934:dword_1182D934
  118097D0  00400000                  NOP            3
  118097D4  1080ED0F                  B       .S1    sub_118003C0  ; XREF OUT: 0x118003C0:sub_118003C0
  118097D8  28D04A02                  MVK     .S1    0FFFF95A0h, A4
  118097DC  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118195A0:unk_118195A0
  118097E0  62418101                  ADDKPC  .S2    loc_118097E4, B3, 2  ; XREF OUT: 0x118097E4:loc_118097E4
loc_118097E4:
  ; XREF IN: 0x118097E0(Code_Near_Jump)
  118097E4  6E0B0100                  LDW     .D2    *B14(42Ch), B0  ; XREF OUT: 0x1182D934:dword_1182D934
  118097E8  00400000                  NOP            3
loc_118097EC:
  ; XREF IN: 0x118097C0(Code_Near_Jump)
  118097EC  6E0C                      NOP
  118097EE  67EA                [!B0] MVK     .L2    1, B4
  118097F0  20813A20          ||[B0]  BNOP    .S1    loc_11809854, 4  ; XREF OUT: 0x11809854:loc_11809854
  118097F4  7E0B0132            [!B0] STW     .D2    B4, *B14(42Ch)  ; XREF OUT: 0x1182D934:dword_1182D934
  118097F8  29E4CA01                  MVK     .S1    0FFFF95C8h, A3
  118097FC  800000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11809800  5AA38002          ||      MVK     .L2    0, B5
  11809804  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x118195C8:unk_118195C8
  11809808  56028C02                  STH     .D1    B5, *A3
  1180980C  138A                      MVK     .S2    12, B4
  1180980E  C191                      ADD     .L2X   B4, A3, B4
  11809810  D6029002                  STH     .D2    B5, *B4
  11809814  A706                      MVK     .L2    0, B5
  11809816  B085              ||      ADD     .L1    4, A3, A3
  11809818  8AFD9602                  SET     .S2    B5, 23, 29, B5
  1180981C  000400E5          .fphead n, l, W, BU, nobr, nosat, 0101000b
  11809820  76028C02                  STW     .D1    B5, *A3
  11809824  29A86102                  MVK     .S1    0FFFFC350h, A4
  11809828  41BD0C03          ||      ADDAW   .D1    A3, 5, A6
  1180982C  58A38002          ||      MVK     .L1    0, A5
  11809830  68000002                  MVKH    .S1    0, A4
  11809834  4401                      STDW    .D1    A5:A4, *A6
  11809836  4186                      ADD     .L2    4, B4, B4
  11809838  2BB03C03          ||      MVK     .S2    7960h, B6
  1180983C  000804E4          .fphead n, l, DW/NDW, W, nobr, nosat, 0100000b
  11809840  42E08303          ||      MVK     .D2    -1, B7
  11809844  6AFF7F03                  MVKH    .S2    0FFFE0000h, B6
  11809848  C6031003                  STDW    .D2    B7:B6, *B4
  1180984C  B0CD                      ADD     .L1    -2, A3, A3
  1180984E  CE82              ||      MV      .S1    A5, A4
  11809850  34020C02                  STB     .D1    A4, *A3
loc_11809854:
  ; XREF IN: 0x118097F0(Code_Near_Jump)
  11809854  6E0C0100                  LDW     .D2    *B14(430h), B0  ; XREF OUT: 0x1182D938:dword_1182D938
  11809858  6E6C                      NOP            4
  1180985A  67EA                [!B0] MVK     .L2    1, B4
  1180985C  402000E9          .fphead n, l, W, BU, nobr, nosat, 1001000b
  11809860  20813220          ||[B0]  BNOP    .S1    loc_118098C4, 4  ; XREF OUT: 0x118098C4:loc_118098C4
  11809864  7E0C0132            [!B0] STW     .D2    B4, *B14(430h)  ; XREF OUT: 0x1182D938:dword_1182D938
  11809868  29F8CA01                  MVK     .S1    0FFFF95F0h, A3
  1180986C  5AA38002          ||      MVK     .L2    0, B5
  11809870  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x118195F0:unk_118195F0
  11809874  56028C02                  STH     .D1    B5, *A3
  11809878  138A                      MVK     .S2    12, B4
  1180987A  C191                      ADD     .L2X   B4, A3, B4
  1180987C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11809880  D6029002                  STH     .D2    B5, *B4
  11809884  A706                      MVK     .L2    0, B5
  11809886  B085              ||      ADD     .L1    4, A3, A3
  11809888  8AFD9602                  SET     .S2    B5, 23, 29, B5
  1180988C  76028C02                  STW     .D1    B5, *A3
  11809890  29A86102                  MVK     .S1    0FFFFC350h, A4
  11809894  41BD0C03          ||      ADDAW   .D1    A3, 5, A6
  11809898  58A38002          ||      MVK     .L1    0, A5
  1180989C  040040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  118098A0  68000002                  MVKH    .S1    0, A4
  118098A4  4401                      STDW    .D1    A5:A4, *A6
  118098A6  4186                      ADD     .L2    4, B4, B4
  118098A8  2BB03C03          ||      MVK     .S2    7960h, B6
  118098AC  42E08303          ||      MVK     .D2    -1, B7
  118098B0  6AFF7F03                  MVKH    .S2    0FFFE0000h, B6
  118098B4  6510                      STDW    .D2    B7:B6, *B4
  118098B6  B0CD                      ADD     .L1    -2, A3, A3
  118098B8  A0061402          ||      MV      .S1    A5, A4
  118098BC  080844E4          .fphead n, l, DW/NDW, W, nobr, nosat, 0100010b
  118098C0  34020C02                  STB     .D1    A4, *A3
loc_118098C4:
  ; XREF IN: 0x11809860(Code_Near_Jump)
  118098C4  6E0D0100                  LDW     .D2    *B14(434h), B0  ; XREF OUT: 0x1182D93C:dword_1182D93C
  118098C8  6E6C                      NOP            4
  118098CA  67EA                [!B0] MVK     .L2    1, B4
  118098CC  20813820          ||[B0]  BNOP    .S1    loc_11809930, 4  ; XREF OUT: 0x11809930:loc_11809930
  118098D0  7E0D0132            [!B0] STW     .D2    B4, *B14(434h)  ; XREF OUT: 0x1182D93C:dword_1182D93C
  118098D4  290CCB01                  MVK     .S1    0FFFF9618h, A3
  118098D8  5AA38002          ||      MVK     .L2    0, B5
  118098DC  200080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  118098E0  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11819618:unk_11819618
  118098E4  56028C02                  STH     .D1    B5, *A3
  118098E8  138A                      MVK     .S2    12, B4
  118098EA  C191                      ADD     .L2X   B4, A3, B4
  118098EC  D6029002                  STH     .D2    B5, *B4
  118098F0  A706                      MVK     .L2    0, B5
  118098F2  B085              ||      ADD     .L1    4, A3, A3
  118098F4  8AFD9602                  SET     .S2    B5, 23, 29, B5
  118098F8  76028C02                  STW     .D1    B5, *A3
  118098FC  000180E2          .fphead n, l, W, BU, nobr, nosat, 0010100b
  11809900  29A86102                  MVK     .S1    0FFFFC350h, A4
  11809904  41BD0C03          ||      ADDAW   .D1    A3, 5, A6
  11809908  58A38002          ||      MVK     .L1    0, A5
  1180990C  68000002                  MVKH    .S1    0, A4
  11809910  4401                      STDW    .D1    A5:A4, *A6
  11809912  4186                      ADD     .L2    4, B4, B4
  11809914  2BB03C03          ||      MVK     .S2    7960h, B6
  11809918  42E08303          ||      MVK     .D2    -1, B7
  1180991C  000204E2          .fphead n, l, DW/NDW, W, nobr, nosat, 0010000b
  11809920  6AFF7F03                  MVKH    .S2    0FFFE0000h, B6
  11809924  C6031003                  STDW    .D2    B7:B6, *B4
  11809928  B0CD                      ADD     .L1    -2, A3, A3
  1180992A  CE82              ||      MV      .S1    A5, A4
  1180992C  34020C02                  STB     .D1    A4, *A3
loc_11809930:
  ; XREF IN: 0x118098CC(Code_Near_Jump)
  11809930  6E0E0100                  LDW     .D2    *B14(438h), B0  ; XREF OUT: 0x1182D940:dword_1182D940
  11809934  6E6C                      NOP            4
  11809936  67EA                [!B0] MVK     .L2    1, B4
  11809938  20814020          ||[B0]  BNOP    .S1    loc_118099A0, 4  ; XREF OUT: 0x118099A0:loc_118099A0
  1180993C  100880E4          .fphead n, l, W, BU, nobr, nosat, 0100100b
  11809940  7E0E0132            [!B0] STW     .D2    B4, *B14(438h)  ; XREF OUT: 0x1182D940:dword_1182D940
  11809944  2920CB01                  MVK     .S1    0FFFF9640h, A3
  11809948  5AA30002          ||      MVK     .L2    0, B4
  1180994C  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11819640:unk_11819640
  11809950  56020C02                  STH     .D1    B4, *A3
  11809954  938A                      MVK     .S2    12, B5
  11809956  D1B1                      ADD     .L2X   B5, A3, B5
  11809958  C512                      STH     .D2    B4, *B5
  1180995A  2706                      MVK     .L2    0, B4
  1180995C  002002EC          .fphead n, l, W, BU, nobr, nosat, 1100000b
  11809960  58808C01          ||      ADD     .L1    4, A3, A3
  11809964  8AFD1202                  SET     .S2    B4, 23, 29, B4
  11809968  76020C02                  STW     .D1    B4, *A3
  1180996C  29A86102                  MVK     .S1    0FFFFC350h, A4
  11809970  41BD0C03          ||      ADDAW   .D1    A3, 5, A6
  11809974  58A38002          ||      MVK     .L1    0, A5
  11809978  68000002                  MVKH    .S1    0, A4
  1180997C  44031802                  STDW    .D1    A5:A4, *A6
  11809980  2BB03C02                  MVK     .S2    7960h, B4
  11809984  43E08302          ||      MVK     .D2    -1, B5
  11809988  5A801403          ||      ADD     .L2    4, B5, B6
  1180998C  6AFF7F02                  MVKH    .S2    0FFFE0000h, B4
  11809990  C6031802                  STDW    .D2    B5:B4, *B6
  11809994  B0CD                      ADD     .L1    -2, A3, A3
  11809996  CE82              ||      MV      .S1    A5, A4
  11809998  34020C02                  STB     .D1    A4, *A3
  1180999C  000400E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
loc_118099A0:
  ; XREF IN: 0x11809938(Code_Near_Jump)
  118099A0  6E0F0100                  LDW     .D2    *B14(43Ch), B0  ; XREF OUT: 0x1182D944:dword_1182D944
  118099A4  6E6C                      NOP            4
  118099A6  67EA                [!B0] MVK     .L2    1, B4
  118099A8  20813620          ||[B0]  BNOP    .S1    loc_11809A0C, 4  ; XREF OUT: 0x11809A0C:loc_11809A0C
  118099AC  7E0F0132            [!B0] STW     .D2    B4, *B14(43Ch)  ; XREF OUT: 0x1182D944:dword_1182D944
  118099B0  2934CB01                  MVK     .S1    0FFFF9668h, A3
  118099B4  5AA30002          ||      MVK     .L2    0, B4
  118099B8  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11819668:unk_11819668
  118099BC  080040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  118099C0  56020C02                  STH     .D1    B4, *A3
  118099C4  938A                      MVK     .S2    12, B5
  118099C6  D1B1                      ADD     .L2X   B5, A3, B5
  118099C8  D6021402                  STH     .D2    B4, *B5
  118099CC  2706                      MVK     .L2    0, B4
  118099CE  B085              ||      ADD     .L1    4, A3, A3
  118099D0  8AFD1202                  SET     .S2    B4, 23, 29, B4
  118099D4  76020C02                  STW     .D1    B4, *A3
  118099D8  29A86102                  MVK     .S1    0FFFFC350h, A4
  118099DC  400040E1          .fphead n, l, W, BU, nobr, nosat, 0001010b
  118099E0  41BD0C03          ||      ADDAW   .D1    A3, 5, A6
  118099E4  58A38002          ||      MVK     .L1    0, A5
  118099E8  68000002                  MVKH    .S1    0, A4
  118099EC  4401                      STDW    .D1    A5:A4, *A6
  118099EE  E186                      ADD     .L2    4, B5, B6
  118099F0  2BB03C02          ||      MVK     .S2    7960h, B4
  118099F4  42E08302          ||      MVK     .D2    -1, B5
  118099F8  6AFF7F02                  MVKH    .S2    0FFFE0000h, B4
  118099FC  800004E1          .fphead n, l, DW/NDW, W, nobr, nosat, 0001000b
  11809A00  C6031802                  STDW    .D2    B5:B4, *B6
  11809A04  B0CD                      ADD     .L1    -2, A3, A3
  11809A06  CE82              ||      MV      .S1    A5, A4
  11809A08  34020C02                  STB     .D1    A4, *A3
loc_11809A0C:
  ; XREF IN: 0x118099A8(Code_Near_Jump)
  11809A0C  6E100100                  LDW     .D2    *B14(440h), B0  ; XREF OUT: 0x1182D948:dword_1182D948
  11809A10  91080020            [B0]  B       .S1    loc_11809A44  ; XREF OUT: 0x11809A44:loc_11809A44
  11809A14  67EA              ||[!B0] MVK     .L2    1, B4
  11809A16  4F20              ||      MV      .S2    B0, B1
  11809A18  7E100132            [!B0] STW     .D2    B4, *B14(440h)  ; XREF OUT: 0x1182D948:dword_1182D948
  11809A1C  040450E4          .fphead p, l, W, BU, nobr, nosat, 0100010b
  11809A20  6E110120            [B0]  LDW     .D2    *B14(444h), B0  ; XREF OUT: 0x1182D94C:dword_1182D94C
  11809A24  5AA30442            [B1]  MVK     .L2    1, B4
  11809A28  00200000                  NOP            2
  11809A2C  1034ED0F                  B       .S1    sub_118003C0  ; XREF OUT: 0x118003C0:sub_118003C0
  11809A30  28484B02                  MVK     .S1    0FFFF9690h, A4
  11809A34  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11819690:unk_11819690
  11809A38  62418701                  ADDKPC  .S2    loc_11809A3C, B3, 2  ; XREF OUT: 0x11809A3C:loc_11809A3C
loc_11809A3C:
  ; XREF IN: 0x11809A38(Code_Near_Jump)
  11809A3C  6E110100                  LDW     .D2    *B14(444h), B0  ; XREF OUT: 0x1182D94C:dword_1182D94C
  11809A40  2726                      MVK     .L2    1, B4
  11809A42  6E2C                      NOP            2
loc_11809A44:
  ; XREF IN: 0x11809A10(Code_Near_Jump)
  11809A44  00000000                  NOP
  11809A48  7E110132            [!B0] STW     .D2    B4, *B14(444h)  ; XREF OUT: 0x1182D94C:dword_1182D94C
  11809A4C  2B5CCB32            [!B0] MVK     .S2    0FFFF96B8h, B5
  11809A50  5AA30032          ||[!B0] MVK     .L2    0, B4
  11809A54  EAC08832            [!B0] MVKH    .S2    11810000h, B5  ; XREF OUT: 0x118196B8:unk_118196B8
  11809A58  F6021432            [!B0] STW     .D2    B4, *B5
  11809A5C  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11809A60  2824B002                  MVK     .S1    6048h, A5
  11809A64  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x11816048:unk_11816048
  11809A68  64029401                  LDW     .D1    *A5, A3
  11809A6C  1E560402                  LDBU    .D2    *B14(456h), B4  ; XREF OUT: 0x1182D95E:byte_1182D95E
  11809A70  6E4C                      NOP            3
  11809A72  E299                      EXTU    .S1    A3, 24, 24, A3
  11809A74  4662                      MV      .L1    A4, A3
  11809A76  6996                      CMPEQ   .L2X   B4, A4, B0
  11809A78  3C568431            [!B0] STB     .D2    A3, *B14(456h)  ; XREF OUT: 0x1182D95E:byte_1182D95E
  11809A7C  000000E6          .fphead n, l, W, BU, nobr, nosat, 0110000b
  11809A80  08188F31            [!B0] EXTU    .S1    A3, 24, 24, A3
  11809A84  38098C31            [!B0] INTSPU  .L1    A3, A3
  11809A88  AA404032            [!B0] MVK     .S2    0FFFF8081h, B4
  11809A8C  6AC01D32            [!B0] MVKH    .S2    3B800000h, B4
  11809A90  2A5CCB32            [!B0] MVK     .S2    0FFFF96B8h, B5
  11809A94  EAC08832            [!B0] MVKH    .S2    11810000h, B5  ; XREF OUT: 0x118196B8:unk_118196B8
  11809A98  029E0C32            [!B0] MPYSP   .M2X   B4, A3, B4
  11809A9C  00400000                  NOP            3
  11809AA0  F6021432            [!B0] STW     .D2    B4, *B5
  11809AA4  7FE80032            [!B0] STW     .D2    B4, *B14(3A0h)  ; XREF OUT: 0x1182D8A8:dword_1182D8A8
  11809AA8  58A30005          ||      MVK     .L1    0, A10
  11809AAC  2E570402                  LDB     .D2    *B14(457h), B4  ; XREF OUT: 0x1182D95F:byte_1182D95F
  11809AB0  580A9001                  CMPEQ   .L1    0, A4, A3
  11809AB4  E6F9                      XOR     .L1    A3, 1, A3
  11809AB6  6E2C                      NOP            2
  11809AB8  7A9A0C00                  CMPEQ   .L2X   B4, A3, B0
  11809ABC  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11809AC0  3C578431            [!B0] STB     .D2    A3, *B14(457h)  ; XREF OUT: 0x1182D95F:byte_1182D95F
  11809AC4  58A38031            [!B0] MVK     .L1    0, A3
  11809AC8  88FD8E31            [!B0] SET     .S1    A3, 23, 29, A3
  11809ACC  7CF48031            [!B0] STW     .D2    A3, *B14(3D0h)  ; XREF OUT: 0x1182D8D8:dword_1182D8D8
  11809AD0  7CF50035            [!B0] STW     .D2    A10, *B14(3D4h)  ; XREF OUT: 0x1182D8DC:dword_1182D8DC
  11809AD4  2E4C0400                  LDB     .D2    *B14(44Ch), B0  ; XREF OUT: 0x1182D954:byte_1182D954
  11809AD8  C05D1606                  SUBAW   .D1    A5, 12h, A12
  11809ADC  2E548402                  LDB     .D2    *B14(454h), B5  ; XREF OUT: 0x1182D95C:byte_1182D95C
  11809AE0  2C558401                  LDB     .D2    *B14(455h), A3  ; XREF OUT: 0x1182D95D:byte_1182D95D
  11809AE4  00000000                  NOP
  11809AE8  21814B30            [!B0] BNOP    .S1    loc_11809C0C, 4  ; XREF OUT: 0x11809C0C:loc_11809C0C
  11809AEC  6402B032          ||[!B0] LDW     .D1    *A12, A5
  11809AF0  DA1F1432            [!B0] MV      .L2X   A5, B4
  11809AF4  113FED0F                  B       .S1    sub_118004D8  ; XREF OUT: 0x118004D8:sub_118004D8
  11809AF8  2A54C605          ||      MVK     .S2    0FFFF8CA8h, B11
  11809AFC  29A8CA05                  MVK     .S1    0FFFF9550h, A11
  11809B00  EAC08805          ||      MVKH    .S2    11810000h, B11  ; XREF OUT: 0x11818CA8:off_11818CA8
  11809B04  DA0F2C02                  MV      .L2    B11, B4
  11809B08  E8C08805                  MVKH    .S1    11810000h, A11  ; XREF OUT: 0x11819550:unk_11819550
  11809B0C  D80F2C02                  MV      .L1    A11, A4
  11809B10  62018501                  ADDKPC  .S2    loc_11809B14, B3, 0  ; XREF OUT: 0x11809B14:loc_11809B14
loc_11809B14:
  ; XREF IN: 0x11809B10(Code_Near_Jump)
  11809B14  28BC4A02                  MVK     .S1    0FFFF9578h, A4
  11809B18  133BED1F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  11809B1C  E9C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11819578:unk_11819578
  11809B20  DA0F2C02          ||      MV      .L2    B11, B4
  11809B24  2A223102                  MVK     .S2    6244h, B4
  11809B28  290C4B02                  MVK     .S1    0FFFF9618h, A4
  11809B2C  EAC00802          ||      MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816244:off_11816244
  11809B30  1337ED1F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  11809B34  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11819618:unk_11819618
  11809B38  2A484602                  MVK     .S2    0FFFF8C90h, B4
  11809B3C  29D04A02                  MVK     .S1    0FFFF95A0h, A4
  11809B40  EAC00802          ||      MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11818C90:off_11818C90
  11809B44  1333ED1F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  11809B48  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118195A0:unk_118195A0
  11809B4C  2A4E4602                  MVK     .S2    0FFFF8C9Ch, B4
  11809B50  29E44A02                  MVK     .S1    0FFFF95C8h, A4
  11809B54  EAC00802          ||      MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11818C9C:off_11818C9C
  11809B58  1333ED1F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  11809B5C  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118195C8:unk_118195C8
  11809B60  2A103102                  MVK     .S2    6220h, B4
  11809B64  29F84A02                  MVK     .S1    0FFFF95F0h, A4
  11809B68  EAC00802          ||      MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816220:off_11816220
  11809B6C  132FED1F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  11809B70  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118195F0:unk_118195F0
  11809B74  2A204B02                  MVK     .S2    0FFFF9640h, B4
  11809B78  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11819640:unk_11819640
  11809B7C  2A1CB105                  MVK     .S2    6238h, B11
  11809B80  EAC08805                  MVKH    .S2    11810000h, B11  ; XREF OUT: 0x11816238:off_11816238
  11809B84  132BED1F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  11809B88  4692              ||      MV      .L1X   B4, A4
  11809B8A  8785              ||      MV      .L2    B11, B4
  11809B8C  28344B02                  MVK     .S1    0FFFF9668h, A4
  11809B90  132BED1F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  11809B94  E9C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11819668:unk_11819668
  11809B98  DA0F2C02          ||      MV      .L2    B11, B4
  11809B9C  100080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11809BA0  2A163102                  MVK     .S2    622Ch, B4
  11809BA4  29484B02                  MVK     .S1    0FFFF9690h, A4
  11809BA8  EAC00802          ||      MVKH    .S2    11810000h, B4  ; XREF OUT: 0x1181622C:off_1181622C
  11809BAC  1327ED1F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  11809BB0  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11819690:unk_11819690
  11809BB4  4402AC01                  LDH     .D1    *A11, A3
  11809BB8  403DAD03                  ADDAW   .D1    A11, 9, A7
  11809BBC  D80FA802                  MV      .L1    A10, A5
  11809BC0  0685                      MV      .L1    A10, A4
  11809BC2  6E0C                      NOP
  11809BC4  A611                      CMPLT   .L1    0, A3, A0
  11809BC6  CEC1              ||      MV      .S1    A3, A6
  11809BC8  212111D0            [!A0] BNOP    .S1    loc_11809BE2, 1  ; XREF OUT: 0x11809BE2:loc_11809BE2
  11809BCC  64029CC1          ||[A0]  LDW     .D1    *A7, A3
  11809BD0  A21398C6            [A0]  MVC     .S2    A6, ILC
  11809BD4  6E4C                      NOP            3
  11809BD6  660C                      SPLOOP         1
  11809BD8  74378C02                  STNDW   .D1    A5:A4, *A3++(8)
  11809BDC  040060E4          .fphead n, l, W, BU, nobr, nosat, 0100011b
  11809BE0  671C                      SPKERNEL        1,0
loc_11809BE2:
  ; XREF IN: 0x11809BC8(Code_Near_Jump)
  11809BE2  A605                      MVK     .L1    0, A3
  11809BE4  3C4C8401                  STB     .D2    A3, *B14(44Ch)  ; XREF OUT: 0x1182D954:byte_1182D954
  11809BE8  66023003                  LDW     .D1    *A12, B6
  11809BEC  0ADF1B02                  EXTU    .S2    B6, 30, 31, B4
  11809BF0  3F540402                  STB     .D2    B4, *B14(454h)  ; XREF OUT: 0x1182D95C:byte_1182D95C
  11809BF4  63AA              ||      EXT     .S2    B4, 24, 24, B4
  11809BF6  46B3                      MV      .L1X   B6, A5
  11809BF8  20411800          ||      BNOP    .S1    loc_11809C10, 2  ; XREF OUT: 0x11809C10:loc_11809C10
  11809BFC  000830E4          .fphead p, l, W, BU, nobr, nosat, 0100001b
  11809C00  08DF9701                  EXTU    .S1    A5, 30, 31, A3
  11809C04  3C558401                  STB     .D2    A3, *B14(455h)  ; XREF OUT: 0x1182D95D:byte_1182D95D
  11809C08  D81F9401                  MV      .L1X   B5, A3
loc_11809C0C:
  ; XREF IN: 0x11809AE8(Code_Near_Jump)
  11809C0C  0ADF1302                  EXTU    .S2    B4, 30, 31, B4
loc_11809C10:
  ; XREF IN: 0x11809BF8(Code_Near_Jump)
  11809C10  09BF1702                  EXTU    .S1    A5, 29, 31, A4
  11809C14  69A6              ||      CMPEQ   .L2    B5, B4, B0
  11809C16  6866                      CMPEQ   .L1    A3, A4, A0
  11809C18  08BF1732          ||[!B0] EXTU    .S1    A5, 29, 31, A4
  11809C1C  000800E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11809C20  58A30030            [!B0] MVK     .L1    0, A0
  11809C24  3E5404D2            [!A0] STB     .D2    B4, *B14(454h)  ; XREF OUT: 0x1182D95C:byte_1182D95C
  11809C28  3C5504D2            [!A0] STB     .D2    A4, *B14(455h)  ; XREF OUT: 0x1182D95D:byte_1182D95D
  11809C2C  5AA304D2            [!A0] MVK     .L2    1, B4
  11809C30  3E4D04D2            [!A0] STB     .D2    B4, *B14(44Dh)  ; XREF OUT: 0x1182D955:byte_1182D955
  11809C34  6E120100                  LDW     .D2    *B14(448h), B0  ; XREF OUT: 0x1182D950:dword_1182D950
  11809C38  2726                      MVK     .L2    1, B4
  11809C3A  6E4C                      NOP            3
  11809C3C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11809C40  7E120132            [!B0] STW     .D2    B4, *B14(448h)  ; XREF OUT: 0x1182D950:dword_1182D950
  11809C44  2A5E4B32            [!B0] MVK     .S2    0FFFF96BCh, B4
  11809C48  EAC00832            [!B0] MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118196BC:unk_118196BC
  11809C4C  F4021035            [!B0] STW     .D2    A10, *B4
  11809C50  40FDB106                  ADDAW   .D1    A12, 0Fh, A13
  11809C54  6402B401                  LDW     .D1    *A13, A3
  11809C58  1E580402                  LDBU    .D2    *B14(458h), B4  ; XREF OUT: 0x1182D960:byte_1182D960
  11809C5C  00400000                  NOP            3
  11809C60  08188D01                  EXTU    .S1    A3, 8, 24, A3
  11809C64  6E0C                      NOP
  11809C66  E995                      CMPEQ   .L2X   B4, A3, B0
  11809C68  20A15020            [B0]  BNOP    .S1    loc_11809D00, 5  ; XREF OUT: 0x11809D00:loc_11809D00
  11809C6C  3C588401                  STB     .D2    A3, *B14(458h)  ; XREF OUT: 0x1182D960:byte_1182D960
  11809C70  3A190C02                  INTSPU  .L2X   A3, B4
  11809C74  5AA38002                  MVK     .L2    0, B5
  11809C78  6A64A102                  MVKH    .S2    42C80000h, B5
  11809C7C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11809C80  00000000                  NOP
  11809C84  628E1400                  CMPGTSP .S2    B4, B5, B0
  11809C88  20A11230            [!B0] BNOP    .S1    loc_11809CC8, 5  ; XREF OUT: 0x11809CC8:loc_11809CC8
  11809C8C  5AA38002                  MVK     .L2    0, B5
  11809C90  6AA4A102                  MVKH    .S2    43480000h, B5
  11809C94  628E1400                  CMPGTSP .S2    B4, B5, B0
  11809C98  7D170125            [B0]  STW     .D2    A10, *B14(45Ch)  ; XREF OUT: 0x1182D964:dword_1182D964
  11809C9C  DA1F2822          ||[B0]  MV      .L2X   A10, B4
  11809CA0  2A85EB32            [!B0] MVK     .S2    0FFFFD70Ah, B5
  11809CA4  EA119E32            [!B0] MVKH    .S2    3C230000h, B5
  11809CA8  02AE1032            [!B0] MPYSP   .M2    B5, B4, B4
  11809CAC  58A38031            [!B0] MVK     .L1    0, A3
  11809CB0  68C0DF31            [!B0] MVKH    .S1    0BF800000h, A3
  11809CB4  00000000                  NOP
  11809CB8  1A920C32            [!B0] ADDSP   .L2X   B4, A3, B4
  11809CBC  00400000                  NOP            3
  11809CC0  7E170132            [!B0] STW     .D2    B4, *B14(45Ch)  ; XREF OUT: 0x1182D964:dword_1182D964
  11809CC4  20A10B00                  BNOP    .S1    loc_11809CEC, 5  ; XREF OUT: 0x11809CEC:loc_11809CEC
loc_11809CC8:
  ; XREF IN: 0x11809C88(Code_Near_Jump)
  11809CC8  2A85EB02                  MVK     .S2    0FFFFD70Ah, B5
  11809CCC  EA519E02                  MVKH    .S2    3CA30000h, B5
  11809CD0  02AE1002                  MPYSP   .M2    B5, B4, B4
  11809CD4  58A38001                  MVK     .L1    0, A3
  11809CD8  6800E001                  MVKH    .S1    0C0000000h, A3
  11809CDC  00000000                  NOP
  11809CE0  1A920C02                  ADDSP   .L2X   B4, A3, B4
  11809CE4  00400000                  NOP            3
  11809CE8  7E170102                  STW     .D2    B4, *B14(45Ch)  ; XREF OUT: 0x1182D964:dword_1182D964
loc_11809CEC:
  ; XREF IN: 0x11809CC4(Code_Near_Jump)
  11809CEC  10841600                  B       .S1    sub_11815100  ; XREF OUT: 0x11815100:sub_11815100
  11809CF0  58A30002                  MVK     .L1    0, A4
  11809CF4  68902002                  MVKH    .S1    41200000h, A4
  11809CF8  62418701                  ADDKPC  .S2    loc_11809CFC, B3, 2  ; XREF OUT: 0x11809CFC:loc_11809CFC
loc_11809CFC:
  ; XREF IN: 0x11809CF8(Code_Near_Jump)
  11809CFC  7C170102                  STW     .D2    A4, *B14(45Ch)  ; XREF OUT: 0x1182D964:dword_1182D964
loc_11809D00:
  ; XREF IN: 0x11809C68(Code_Near_Jump)
  11809D00  E6423E02                  LDW     .D2    *B15(48h), B4
  11809D04  285A8101                  MVK     .S1    2B4h, A3
  11809D08  6E4C                      NOP            3
  11809D0A  3072                      ADD     .L1X   A3, B4, A3
  11809D0C  74020C05                  STW     .D1    A10, *A3
  11809D10  2A408102                  MVK     .S2    280h, B5
  11809D14  7AA01002                  ADD     .L2    B5, B4, B4
  11809D18  F4021005                  STW     .D2    A10, *B4
  11809D1C  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11809D20  6582B001                  LDW     .D1    *A12(10h), A3
  11809D24  E6423E02          ||      LDW     .D2    *B15(48h), B4
  11809D28  364E                      ADDAW   .D1X   B15, 3, A4
  11809D2A  6E4C                      NOP            3
  11809D2C  09188D01                  EXTU    .S1    A3, 8, 24, A3
  11809D30  C29E1002          ||      ADDAD   .D2    B4, 4, B4
  11809D34  58AA0D00                  CMPEQ   .L1    13, A3, A0
  11809D38  2361B0D1            [!A0] BNOP    .S2    loc_1180A080, 3  ; XREF OUT: 0x1180A080:loc_1180A080
  11809D3C  000088E0          .fphead n, h, W, BU, nobr, nosat, 0000100b
  11809D40  2948CBC1          ||[A0]  MVK     .S1    0FFFF9690h, A3
  11809D44  D81F9008          ||      MV      .L1X   B4, A17
  11809D48  E8C088C1            [A0]  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11819690:unk_11819690
  11809D4C  D80F8CC9            [A0]  MV      .L1    A3, A19
  11809D50  6402B001                  LDW     .D1    *A12, A3
  11809D54  584F0C00                  AND     .L1    2, A3, A0
  11809D58  911B00C0            [A0]  B       .S1    loc_11809E1C  ; XREF OUT: 0x11809E1C:loc_11809E1C
  11809D5C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11809D60  E6423ED2          ||[!A0] LDW     .D2    *B15(48h), B4
  11809D64  E442BEC1            [A0]  LDW     .D2    *B15(48h), A3
  11809D68  589094D1            [!A0] ADD     .L1X   4, B5, A3
  11809D6C  589014C2            [A0]  ADD     .L1X   4, B5, A4
  11809D70  00000000                  NOP
  11809D74  591093D8            [!A0] SUB     .L1X   A4, 8, A17
  11809D78  7A908CD4          ||[!A0] ADD     .L2X   B4, A3, B9
  11809D7C  6552C401                  LDW     .D1    *++A17(8), A3
  11809D80  59A30009          ||      MVK     .L1    0, A18
  11809D84  AB666604          ||      MVK     .S2    0FFFFCCCDh, B8
  11809D88  5AA39000          ||      MVK     .L2    4, B1
  11809D8C  889D4B09                  SET     .S1    A18, 28, 29, A18
  11809D90  2A60CB03                  MVK     .S2    0FFFF96C0h, B7
  11809D94  6A662004                  MVKH    .S2    40CC0000h, B8
  11809D98  EAC08803                  MVKH    .S2    11810000h, B7  ; XREF OUT: 0x118196C0:unk_118196C0
  11809D9C  58098C01                  INTSP   .L1    A3, A3
loc_11809DA0:
  ; XREF IN: 0x11809E08(Code_Near_Jump)
  11809DA0  00400000                  NOP            3
  11809DA4  004E8E01                  MPYSP   .M1    A18, A3, A3
  11809DA8  9051ED0F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  11809DAC  62418501                  ADDKPC  .S2    loc_11809DB4, B3, 2  ; XREF OUT: 0x11809DB4:loc_11809DB4
  11809DB0  C791                      MV      .L2X   A3, B4
  11809DB2  8689                      MV      .L1    A19, A4
loc_11809DB4:
  ; XREF IN: 0x11809DAC(Code_Near_Jump)
  11809DB4  6E170102                  LDW     .D2    *B14(45Ch), B4  ; XREF OUT: 0x1182D964:dword_1182D964
  11809DB8  020E1102                  MPYSP   .M2    B8, B4, B4
  11809DBC  000010E2          .fphead p, l, W, BU, nobr, nosat, 0010000b
  11809DC0  00400000                  NOP            3
  11809DC4  029E1002                  MPYSP   .M2X   B4, A4, B4
  11809DC8  6E4C                      NOP            3
  11809DCA  C511                      STW     .D2    B4, *B7
  11809DCC  6422C401                  LDW     .D1    *A17(4), A3
  11809DD0  58098C01                  INTSP   .L1    A3, A3
  11809DD4  00400000                  NOP            3
  11809DD8  004E8E01                  MPYSP   .M1    A18, A3, A3
  11809DDC  000090E0          .fphead p, l, W, BU, nobr, nosat, 0000100b
  11809DE0  6E6C                      NOP            4
  11809DE2  C791                      MV      .L2X   A3, B4
  11809DE4  9349ED1F          ||      CALLP   .S2    sub_1180082C, B3  ; XREF OUT: 0x1180082C:sub_1180082C
  11809DE8  D80F4C02          ||      MV      .L1    A19, A4
  11809DEC  6EE88002                  LDW     .D2    *B14(3A0h), B5  ; XREF OUT: 0x1182D8A8:dword_1182D8A8
  11809DF0  CD1D                      LDW     .D2    *B7++(4), B4
  11809DF2  6E6C                      NOP            4
  11809DF4  02AE1002                  MPYSP   .M2    B5, B4, B4
  11809DF8  00400000                  NOP            3
  11809DFC  020020E2          .fphead n, l, W, BU, nobr, nosat, 0010001b
  11809E00  F6362402                  STW     .D2    B4, *B9++(4)
  11809E04  5AE08700                  SUB     .L2    B1, 1, B1
  11809E08  11F4FF4F            [B1]  B       .S1    loc_11809DA0  ; XREF OUT: 0x11809DA0:loc_11809DA0
  11809E0C  6452C441          ||[B1]  LDW     .D1    *++A17(8), A3
  11809E10  20611E50            [!B1] BNOP    .S1    loc_11809E78, 3  ; XREF OUT: 0x11809E78:loc_11809E78
  11809E14  58098C01                  INTSP   .L1    A3, A3
  11809E18  00000000                  NOP
loc_11809E1C:
  ; XREF IN: 0x11809D58(Code_Near_Jump)
  11809E1C  78800C09                  ADD     .L1    A4, A3, A18
  11809E20  9141ED0F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  11809E24  A784              ||      MVK     .L2    4, B1
  11809E26  0795                      MV      .L2X   A10, B4
  11809E28  D80F4C02                  MV      .L1    A19, A4
  11809E2C  2860CB08                  MVK     .S1    0FFFF96C0h, A17
  11809E30  E8C08808                  MVKH    .S1    11810000h, A17  ; XREF OUT: 0x118196C0:unk_118196C0
loc_11809E34:
  ; XREF IN: 0x11809E64(Code_Near_Jump)
  11809E34  62018601                  ADDKPC  .S2    loc_11809E38, B3, 0  ; XREF OUT: 0x11809E38:loc_11809E38
loc_11809E38:
  ; XREF IN: 0x11809E34(Code_Near_Jump)
  11809E38  74024402                  STW     .D1    A4, *A17
  11809E3C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11809E40  933DED1F                  CALLP   .S2    sub_1180082C, B3  ; XREF OUT: 0x1180082C:sub_1180082C
  11809E44  8689              ||      MV      .L1    A19, A4
  11809E46  0795              ||      MV      .L2X   A10, B4
  11809E48  6536C401                  LDW     .D1    *A17++(4), A3
  11809E4C  6EE80002          ||      LDW     .D2    *B14(3A0h), B4  ; XREF OUT: 0x1182D8A8:dword_1182D8A8
  11809E50  007E9001                  MPYSP   .M1X   A3, B4, A3
  11809E54  00400000                  NOP            3
  11809E58  7436C801                  STW     .D1    A3, *A18++(4)
  11809E5C  040050E0          .fphead p, l, W, BU, nobr, nosat, 0000010b
  11809E60  5AE08700                  SUB     .L2    B1, 1, B1
  11809E64  90FAFF4F            [B1]  B       .S1    loc_11809E34  ; XREF OUT: 0x11809E34:loc_11809E34
  11809E68  9039ED4F            [B1]  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  11809E6C  DA1F2842            [B1]  MV      .L2X   A10, B4
  11809E70  D80F4C42            [B1]  MV      .L1    A19, A4
  11809E74  00200000                  NOP            2
loc_11809E78:
  ; XREF IN: 0x11809E10(Code_Near_Jump)
  11809E78  2E1C0400                  LDB     .D2    *B14(41Ch), B0  ; XREF OUT: 0x1182D924:byte_1182D924
  11809E7C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11809E80  23811330            [!B0] BNOP    .S2    loc_11809ECC, 4  ; XREF OUT: 0x11809ECC:loc_11809ECC
  11809E84  2968CA23          ||[B0]  MVK     .S1    0FFFF94D0h, A7
  11809E88  D90FA822          ||[B0]  MV      .L1    A10, A5
  11809E8C  F0082822          ||[B0]  MV      .D1    A10, A4
  11809E90  E8C08823            [B0]  MVKH    .S1    11810000h, A7  ; XREF OUT: 0x118194D0:unk_118194D0
  11809E94  5AA30400                  MVK     .L2    1, B0
  11809E98  01E08320            [B0]  SPLOOPW        2
  11809E9C  00000000          ||      NOP
  11809EA0  E72C                      SPMASK         3
  11809EA2  2607              ||      MVK     .L1    0, A6
  11809EA4  C117              ||      ADD     .L2X   8, A7, B4
  11809EA6  662D                      SPMASK         4
  11809EA8  B201              ||      MVK     .S1    32, A3
  11809EAA  2F16              ||      ADDK    .S2    16, B4
  11809EAC  6087              ||      ADD     .L1    4, A6, A6
  11809EAE  AE17                      ADDK    .S1    16, A7
  11809EB0  C5411022          ||[B0]  STDW    .D2    A5:A4, *-B4(10h)
  11809EB4  88CD              ||      CMPLT   .L1    A6, A3, A0
  11809EB6  6748                [!A0] MVK     .L2    0, B0
  11809EB8  44411C22          ||[B0]  STDW    .D1    A5:A4, *-A7(10h)
  11809EBC  BB08E0E5          .fphead n, l, W, BU, nobr, nosat, 0101111b
  11809EC0  6E2C                      NOP            2
  11809EC2  6E0C                      NOP
  11809EC4  661C                      SPKERNEL        0,0
  11809EC6  2706                      MVK     .L2    0, B4
  11809EC8  3E1C0402                  STB     .D2    B4, *B14(41Ch)  ; XREF OUT: 0x1182D924:byte_1182D924
loc_11809ECC:
  ; XREF IN: 0x11809E80(Code_Near_Jump)
  11809ECC  2BCED403                  MVK     .S2    0FFFFA99Ch, B7
  11809ED0  2968CA01          ||      MVK     .S1    0FFFF94D0h, A3
  11809ED4  6E068102          ||      LDW     .D2    *B14(418h), B5  ; XREF OUT: 0x1182D920:dword_1182D920
  11809ED8  AB561104                  MVK     .S2    22ADh, B8
  11809EDC  000060E0          .fphead n, l, W, BU, nobr, nosat, 0000011b
  11809EE0  E8C08801          ||      MVKH    .S1    11810000h, A3  ; XREF OUT: 0x118194D0:unk_118194D0
  11809EE4  EAB41F04                  MVKH    .S2    3F690000h, B8
  11809EE8  6AC79E03                  MVKH    .S2    3D8E0000h, B7
  11809EEC  2960CB08                  MVK     .S1    0FFFF96C0h, A17
  11809EF0  2727              ||      MVK     .L2    1, B6
  11809EF2  E70D                      SPLOOPD        4
  11809EF4  E9C08808          ||      MVKH    .S1    11810000h, A17  ; XREF OUT: 0x118196C0:unk_118196C0
  11809EF8  A2039806          ||      MVC     .S2    B6, ILC
  11809EFC  000200E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11809F00  64374403                  LDDW    .D1    *A17++(8), A7:A6
  11809F04  00800000                  NOP            5
  11809F08  00DE9C02                  MPYSP   .M1X   A6, B7, A5
  11809F0C  02FE1C03                  MPYSP   .M2X   B7, A7, B6
  11809F10  00400000                  NOP            3
  11809F14  00BE2004                  MPYSP   .M1X   A5, B8, A8
  11809F18  6E0C                      NOP
  11809F1A  2604                      MVK     .L1    0, A0
  11809F1C  000008E8          .fphead n, h, W, BU, nobr, nosat, 1000000b
  11809F20  01000B00                  SPMASK         L2
  11809F24  DB1FA804          ||      MV      .L2X   A10, B9
  11809F28  89FF4303          ||      SET     .S1    A16, 31, 31, A6
  11809F2C  59A38004          ||      MVK     .L1    0, A9
  11809F30  020E1909          ||      MPYSP   .M2    B8, B6, B18
  11809F34  88FFA704                  SET     .S1    A9, 31, 31, A9
  11809F38  662E                      SPMASK         8
  11809F3A  CF91              ||      MV      .S2X   A3, B4
  11809F3C  003000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11809F40  F90D9902          ||      XOR     .L1    A8, A6, A5
  11809F44  611E2500          ||      CMPGTSP .S1X   A8, B9, A0
  11809F48  5A201408          ||      ADD     .L2    1, B5, B16
  11809F4C  662D                      SPMASK         4
  11809F4E  CE92              ||      MV      .S1X   B5, A4
  11809F50  F5AA90D2          ||[!A0] STW     .D2    A5, *B4[B5]
  11809F54  0A7B4308          ||      EXTU    .S2    B16, 27, 27, B16
  11809F58  FB5DA608                  XOR     .L2X   B18, A9, B17
  11809F5C  C00000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11809F60  758A0CC4          ||[A0]  STW     .D1    A8, *A3[A4]
  11809F64  4329C002          ||      ADD     .D2    B16, 1, B5
  11809F68  624E2600          ||      CMPGTSP .S2    B18, B9, B0
  11809F6C  0B7B9702                  EXTU    .S2    B5, 27, 27, B5
  11809F70  F60A1229          ||[B0]  STW     .D2    B18, *B4[B16]
  11809F74  F60A9238            [!B0] STW     .D2    B17, *B4[B16]
  11809F78  669D                      SPKERNEL        18,0
  11809F7A  CE92              ||      MV      .S1X   B5, A4
  11809F7C  001000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11809F80  00000000                  NOP
  11809F84  D81F2405                  MV      .L1X   B9, A10
  11809F88  6EAC                      NOP            6
  11809F8A  6E0C                      NOP
  11809F8C  DA1F1002                  MV      .L2X   A4, B4
  11809F90  7E060102                  STW     .D2    B4, *B14(418h)  ; XREF OUT: 0x1182D920:dword_1182D920
  11809F94  28347403                  MVK     .S1    0FFFFE868h, A6
  11809F98  E80F1E03                  MVKH    .S1    3C1F0000h, A6
  11809F9C  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11809FA0  7C050103                  STW     .D2    A6, *B14(414h)  ; XREF OUT: 0x1182D91C:dword_1182D91C
  11809FA4  0795                      MV      .L2X   A10, B4
  11809FA6  C6A1              ||      MV      .L1    A3, A5
  11809FA8  5AA30400                  MVK     .L2    1, B0
  11809FAC  00E08321            [B0]  SPLOOPW        4
  11809FB0  E62C                      SPMASK         2
  11809FB2  A706              ||      MVK     .L2    0, B5
  11809FB4  662E                      SPMASK         8
  11809FB6  3303              ||      MVK     .S2    32, B6
  11809FB8  65369421          ||[B0]  LDW     .D1    *A5++(4), A3
  11809FBC  040D40E6          .fphead n, l, W, BU, nobr, nosat, 0110010b
  11809FC0  D126              ||      ADD     .L2    1, B5, B5
  11809FC2  672C                      SPMASK         1
  11809FC4  FBAA1802          ||      CMPLT   .L2    B5, B6, B4
  11809FC8  4692              ||      MV      .L1X   B4, A4
  11809FCA  4702                      MV      .L2    B4, B0
  11809FCC  00200000                  NOP            2
  11809FD0  606E1000                  CMPGTSP .S1    A3, A4, A0
  11809FD4  01400300                  SPKERNEL        0,0
  11809FD8  D80F0CC2          ||[A0]  MV      .L1    A3, A4
  11809FDC  0200A0E0          .fphead n, l, W, BU, nobr, nosat, 0000101b
  11809FE0  6E0C                      NOP
  11809FE2  4792                      MV      .L2X   A4, B4
  11809FE4  7E030102                  STW     .D2    B4, *B14(40Ch)  ; XREF OUT: 0x1182D914:dword_1182D914
  11809FE8  283CB001                  MVK     .S1    6078h, A3
  11809FEC  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816078:unk_11816078
  11809FF0  14028C02                  LDBU    .D1    *A3, A5
  11809FF4  6E048102                  LDW     .D2    *B14(410h), B5  ; XREF OUT: 0x1182D918:dword_1182D918
  11809FF8  6E4C                      NOP            3
  11809FFA  E29A                      EXTU    .S1    A5, 24, 24, A5
  11809FFC  000020E8          .fphead n, l, W, BU, nobr, nosat, 1000001b
  1180A000  580F1100                  AND     .L1    8, A4, A0
  1180A004  2A4171D3            [!A0] MVK     .S2    0FFFFE282h, B6
  1180A008  EA231ED3            [!A0] MVKH    .S2    3C470000h, B6
  1180A00C  7E0401D3            [!A0] STW     .D2    B6, *B14(410h)  ; XREF OUT: 0x1182D918:dword_1182D918
  1180A010  628E18D0            [!A0] CMPGTSP .S2    B4, B6, B0
  1180A014  214191D3            [!A0] BNOP    .S1    loc_1180AE44, 2  ; XREF OUT: 0x1180AE44:loc_1180AE44
  1180A018  5AA300C0          ||[A0]  MVK     .L2    0, B0
  1180A01C  D80F1122            [B0]  OR      .L1    8, A4, A4
  1180A020  D80F8C23            [B0]  MV      .L1    A3, A7
  1180A024  34021C22            [B0]  STB     .D1    A4, *A7
  1180A028  A28E1400                  CMPLTSP .S2    B4, B5, B0
  1180A02C  20A11330            [!B0] BNOP    .S1    loc_1180A06C, 5  ; XREF OUT: 0x1180A06C:loc_1180A06C
  1180A030  AA3B5F03                  MVK     .S2    0FFFFBE77h, B6
  1180A034  EABF1F03                  MVKH    .S2    3F7F0000h, B6
  1180A038  02CE9402                  MPYSP   .M2    B6, B5, B5
  1180A03C  00400000                  NOP            3
  1180A040  7E048102                  STW     .D2    B5, *B14(410h)  ; XREF OUT: 0x1182D918:dword_1182D918
  1180A044  628E1400                  CMPGTSP .S2    B4, B5, B0
  1180A048  20A10820            [B0]  BNOP    .S1    loc_1180A060, 5  ; XREF OUT: 0x1180A060:loc_1180A060
  1180A04C  A29E1800                  CMPLTSP .S2X   B4, A6, B0
  1180A050  23618103                  BNOP    .S2    loc_1180AE44, 3  ; XREF OUT: 0x1180AE44:loc_1180AE44
  1180A054  A87B0022          ||[B0]  MVK     .S1    0F7h, A4
  1180A058  788F1422            [B0]  AND     .L1    A4, A5, A4
  1180A05C  34020C22            [B0]  STB     .D1    A4, *A3
loc_1180A060:
  ; XREF IN: 0x1180A048(Code_Near_Jump)
  1180A060  D80F1502                  OR      .L1    8, A5, A4
  1180A064  34020C02                  STB     .D1    A4, *A3
  1180A068  20A17903                  BNOP    .S1    loc_1180AE44, 5  ; XREF OUT: 0x1180AE44:loc_1180AE44
loc_1180A06C:
  ; XREF IN: 0x1180A02C(Code_Near_Jump)
  1180A06C  21817903                  BNOP    .S1    loc_1180AE44, 4  ; XREF OUT: 0x1180AE44:loc_1180AE44
  1180A070  D80F1502          ||      OR      .L1    8, A5, A4
  1180A074  35020C02                  STB     .D1    A4, *A3
  1180A078  01000000          ||      NOP
  1180A07C  00000000          ||      NOP
loc_1180A080:
  ; XREF IN: 0x11809D38(Code_Near_Jump)
  1180A080  6536C401                  LDW     .D1    *A17++(4), A3
  1180A084  2706              ||      MVK     .L2    0, B4
  1180A086  9308              ||      MVK     .S2    8, B1
  1180A088  28F69F09          ||      MVK     .S1    3FECh, A19
  1180A08C  8B9D1302                  SET     .S2    B4, 28, 29, B4
  1180A090  28A84A09          ||      MVK     .S1    0FFFF9550h, A18
  1180A094  68919F09                  MVKH    .S1    3F220000h, A19
  1180A098  E8C00809                  MVKH    .S1    11810000h, A18  ; XREF OUT: 0x11819550:unk_11819550
  1180A09C  0C0040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  1180A0A0  D81F900A                  MV      .L1X   B4, A21
  1180A0A4  58098C01                  INTSP   .L1    A3, A3
loc_1180A0A8:
  ; XREF IN: 0x1180A0CC(Code_Near_Jump)
  1180A0A8  00400000                  NOP            3
  1180A0AC  006E8E01                  MPYSP   .M1    A19, A3, A3
  1180A0B0  00400000                  NOP            3
  1180A0B4  00AE8E01                  MPYSP   .M1    A21, A3, A3
  1180A0B8  90F1EC0F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180A0BC  62418901                  ADDKPC  .S2    loc_1180A0C4, B3, 2  ; XREF OUT: 0x1180A0C4:loc_1180A0C4
  1180A0C0  C791                      MV      .L2X   A3, B4
  1180A0C2  0689                      MV      .L1    A18, A4
loc_1180A0C4:
  ; XREF IN: 0x1180A0BC(Code_Near_Jump)
  1180A0C4  74365002                  STW     .D1    A4, *A20++(4)
  1180A0C8  5AE08700                  SUB     .L2    B1, 1, B1
  1180A0CC  2181F44F            [B1]  BNOP    .S1    loc_1180A0A8, 4  ; XREF OUT: 0x1180A0A8:loc_1180A0A8
  1180A0D0  6436C441          ||[B1]  LDW     .D1    *A17++(4), A3
  1180A0D4  58098C01                  INTSP   .L1    A3, A3
  1180A0D8  00400000                  NOP            3
  1180A0DC  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  1180A0E0  28BCCA01                  MVK     .S1    0FFFF9578h, A3
  1180A0E4  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11819578:unk_11819578
  1180A0E8  8681                      MV      .L1    A3, A4
  1180A0EA  06C6                      MV      .L1    A12, A6
  1180A0EC  6402D801                  LDW     .D1    *A22, A3
  1180A0F0  00600000                  NOP            4
  1180A0F4  584F0C00                  AND     .L1    2, A3, A0
  1180A0F8  21A13CC0            [A0]  BNOP    .S1    loc_1180A158, 5  ; XREF OUT: 0x1180A158:loc_1180A158
  1180A0FC  000088E0          .fphead n, h, W, BU, nobr, nosat, 0000100b
  1180A100  E442BED8          ||[!A0] LDW     .D2    *B15(48h), A17
  1180A104  6436C401                  LDW     .D1    *A17++(4), A3
  1180A108  5810BD09                  ADD     .L1X   8, B15, A19
  1180A10C  5AA3A000                  MVK     .L2    8, B1
  1180A110  28F62809                  MVK     .S1    51ECh, A18
  1180A114  68042009                  MVKH    .S1    40080000h, A18
  1180A118  58098C01                  INTSP   .L1    A3, A3
loc_1180A11C:
  ; XREF IN: 0x1180A148(Code_Near_Jump)
  1180A11C  00400000                  NOP            3
  1180A120  004E8E01                  MPYSP   .M1    A18, A3, A3
  1180A124  00400000                  NOP            3
  1180A128  00AE8E01                  MPYSP   .M1    A21, A3, A3
  1180A12C  90E1EC0F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180A130  62418601                  ADDKPC  .S2    loc_1180A138, B3, 2  ; XREF OUT: 0x1180A138:loc_1180A138
  1180A134  C791                      MV      .L2X   A3, B4
  1180A136  068A                      MV      .L1    A20, A4
loc_1180A138:
  ; XREF IN: 0x1180A130(Code_Near_Jump)
  1180A138  74364C02                  STW     .D1    A4, *A19++(4)
  1180A13C  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  1180A140  5AE08700                  SUB     .L2    B1, 1, B1
  1180A144  6536C441            [B1]  LDW     .D1    *A17++(4), A3
  1180A148  90FBFF4F          ||[B1]  B       .S1    loc_1180A11C  ; XREF OUT: 0x1180A11C:loc_1180A11C
  1180A14C  20611350            [!B1] BNOP    .S1    loc_1180A18C, 3  ; XREF OUT: 0x1180A18C:loc_1180A18C
  1180A150  58098C01                  INTSP   .L1    A3, A3
  1180A154  00000000                  NOP
loc_1180A158:
  ; XREF IN: 0x1180A0F8(Code_Near_Jump)
  1180A158  90DDEC0F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180A15C  5AA3A000                  MVK     .L2    8, B1
  1180A160  5810BD08                  ADD     .L1X   8, B15, A17
  1180A164  0795                      MV      .L2X   A10, B4
  1180A166  068A                      MV      .L1    A20, A4
loc_1180A168:
  ; XREF IN: 0x1180A174(Code_Near_Jump)
  1180A168  62018301                  ADDKPC  .S2    loc_1180A16C, B3, 0  ; XREF OUT: 0x1180A16C:loc_1180A16C
loc_1180A16C:
  ; XREF IN: 0x1180A168(Code_Near_Jump)
  1180A16C  74364402                  STW     .D1    A4, *A17++(4)
  1180A170  5AE08700                  SUB     .L2    B1, 1, B1
  1180A174  10010040            [B1]  B       .S1    loc_1180A168  ; XREF OUT: 0x1180A168:loc_1180A168
  1180A178  90D9EC4F            [B1]  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180A17C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  1180A180  DA1F2842            [B1]  MV      .L2X   A10, B4
  1180A184  D80F5042            [B1]  MV      .L1    A20, A4
  1180A188  00200000                  NOP            2
loc_1180A18C:
  ; XREF IN: 0x1180A14C(Code_Near_Jump)
  1180A18C  5DDD                      LDW     .D2    *-B15(28h), A9
  1180A18E  C6F2                      MV      .L1X   B5, A7
  1180A190  A0EE2800                  CMPLTSP .S1    A7, A10, A0
  1180A194  5AA300C2            [A0]  MVK     .L2    0, B4
  1180A198  8AFF13C2            [A0]  SET     .S2    B4, 31, 31, B4
  1180A19C  000010E1          .fphead p, l, W, BU, nobr, nosat, 0001000b
  1180A1A0  FA9D9CC2            [A0]  XOR     .L2X   B4, A7, B5
  1180A1A4  2ACDCC06                  MVK     .S2    0FFFF999Ah, B13
  1180A1A8  EA4C9F06                  MVKH    .S2    3E990000h, B13
  1180A1AC  02AE2902                  MPYSP   .M2    B13, B10, B4
  1180A1B0  00600000                  NOP            4
  1180A1B4  605E1100                  CMPGTSP .S1X   A10, B4, A0
  1180A1B8  58A380C1            [A0]  MVK     .L1    0, A3
  1180A1BC  88FF8FC1            [A0]  SET     .S1    A3, 31, 31, A3
  1180A1C0  00000000                  NOP
  1180A1C4  FA9D0CC2            [A0]  XOR     .L2X   B4, A3, B4
  1180A1C8  283C3003                  MVK     .S1    6078h, A6
  1180A1CC  E8C00803                  MVKH    .S1    11810000h, A6  ; XREF OUT: 0x11816078:unk_11816078
  1180A1D0  14021802                  LDBU    .D1    *A6, A4
  1180A1D4  6E420100                  LDW     .D2    *B14(508h), B0  ; XREF OUT: 0x1182DA10:dword_1182DA10
  1180A1D8  6E3F0103                  LDW     .D2    *B14(4FCh), B6  ; XREF OUT: 0x1182DA04:dword_1182DA04
  1180A1DC  00200000                  NOP            2
  1180A1E0  D80F9001                  MV      .L1    A4, A3
  1180A1E4  20A13420            [B0]  BNOP    .S1    loc_1180A2B0, 5  ; XREF OUT: 0x1180A2B0:loc_1180A2B0
  1180A1E8  2A300002                  MVK     .S2    60h, B4
  1180A1EC  7E420102                  STW     .D2    B4, *B14(508h)  ; XREF OUT: 0x1182DA10:dword_1182DA10
  1180A1F0  AB999903                  MVK     .S2    3333h, B7
  1180A1F4  6E410102          ||      LDW     .D2    *B14(504h), B4  ; XREF OUT: 0x1182DA0C:dword_1182DA0C
  1180A1F8  A866E602                  MVK     .S1    0FFFFCCCDh, A5
  1180A1FC  68A69E02                  MVKH    .S1    3D4C0000h, A5
  1180A200  EAB99F03                  MVKH    .S2    3F730000h, B7
  1180A204  02DE9402                  MPYSP   .M2X   B6, A5, B5
  1180A208  02EE1002                  MPYSP   .M2    B7, B4, B4
  1180A20C  00400000                  NOP            3
  1180A210  1AA21002                  ADDSP   .L2    B5, B4, B4
  1180A214  00400000                  NOP            3
  1180A218  7E410102                  STW     .D2    B4, *B14(504h)  ; XREF OUT: 0x1182DA0C:dword_1182DA0C
  1180A21C  29108002                  MVK     .S1    20h, A5
  1180A220  6E398102          ||      LDW     .D2    *B14(4E4h), B5  ; XREF OUT: 0x1182D9EC:dword_1182D9EC
  1180A224  085F1300                  EXTU    .S1    A4, 26, 31, A0
  1180A228  6C3701D4            [!A0] LDW     .D2    *B14(4DCh), A8  ; XREF OUT: 0x1182D9E4:dword_1182D9E4
  1180A22C  00600000                  NOP            4
  1180A230  A01E91D0            [!A0] CMPLTSP .S1X   A8, B4, A1
  1180A234  58A380C0            [A0]  MVK     .L1    0, A1
  1180A238  F8AF1082            [A1]  OR      .L1    A5, A4, A4
  1180A23C  08189381            [A1]  EXTU    .S1    A4, 24, 24, A3
  1180A240  A28E14C0            [A0]  CMPLTSP .S2    B4, B5, B0
  1180A244  5AA300D0            [!A0] MVK     .L2    0, B0
  1180A248  AA6F0022            [B0]  MVK     .S2    0DFh, B4
  1180A24C  00000000                  NOP
  1180A250  787F9021            [B0]  AND     .L1X   A3, B4, A3
  1180A254  2EE80400                  LDB     .D2    *B14(4E8h), B0  ; XREF OUT: 0x1182D9F0:byte_1182D9F0
  1180A258  52FE                      MVK     .S1    223, A4
  1180A25A  6E4C                      NOP            3
  1180A25C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180A260  788F8C21            [B0]  AND     .L1    A4, A3, A3
  1180A264  6E380102                  LDW     .D2    *B14(4E0h), B4  ; XREF OUT: 0x1182D9E8:dword_1182D9E8
  1180A268  6E408102                  LDW     .D2    *B14(500h), B5  ; XREF OUT: 0x1182DA08:dword_1182DA08
  1180A26C  00600000                  NOP            4
  1180A270  62AE1000                  CMPGTSP .S2    B5, B4, B0
  1180A274  20A11A30            [!B0] BNOP    .S1    loc_1180A294, 5  ; XREF OUT: 0x1180A294:loc_1180A294
  1180A278  A281                      SET     .S1    A3, 4, 4, A3
  1180A27A  E279                      EXTU    .S1    A3, 24, 24, A3
  1180A27C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180A280  2EE90400                  LDB     .D2    *B14(4E9h), B0  ; XREF OUT: 0x1182D9F1:byte_1182D9F1
  1180A284  34029831            [!B0] STB     .D1    A3, *A6
  1180A288  23811200                  BNOP    .S2    loc_1180A2A4, 4  ; XREF OUT: 0x1180A2A4:loc_1180A2A4
  1180A28C  C8A58C21          ||[B0]  CLR     .S1    A3, 5, 5, A3
  1180A290  34029821            [B0]  STB     .D1    A3, *A6
loc_1180A294:
  ; XREF IN: 0x1180A274(Code_Near_Jump)
  1180A294  A8770002                  MVK     .S1    0EFh, A4
  1180A298  788F8C01                  AND     .L1    A4, A3, A3
  1180A29C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180A2A0  34029801                  STB     .D1    A3, *A6
loc_1180A2A4:
  ; XREF IN: 0x1180A288(Code_Near_Jump)
  1180A2A4  7C3F0105                  STW     .D2    A10, *B14(4FCh)  ; XREF OUT: 0x1182DA04:dword_1182DA04
  1180A2A8  21A11800                  BNOP    .S1    loc_1180A2D0, 5  ; XREF OUT: 0x1180A2D0:loc_1180A2D0
  1180A2AC  7C400105          ||      STW     .D2    A10, *B14(500h)  ; XREF OUT: 0x1182DA08:dword_1182DA08
loc_1180A2B0:
  ; XREF IN: 0x1180A1E4(Code_Near_Jump)
  1180A2B0  62AE9800                  CMPGTSP .S2    B5, B6, B1
  1180A2B4  7E3F8142            [B1]  STW     .D2    B5, *B14(4FCh)  ; XREF OUT: 0x1182DA04:dword_1182DA04
  1180A2B8  6E408102                  LDW     .D2    *B14(500h), B5  ; XREF OUT: 0x1182DA08:dword_1182DA08
  1180A2BC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180A2C0  628E9400                  CMPGTSP .S2    B4, B5, B1
  1180A2C4  7E400142            [B1]  STW     .D2    B4, *B14(500h)  ; XREF OUT: 0x1182DA08:dword_1182DA08
  1180A2C8  5AE00302                  SUB     .L2    B0, 1, B4
  1180A2CC  7E420102                  STW     .D2    B4, *B14(508h)  ; XREF OUT: 0x1182DA10:dword_1182DA10
loc_1180A2D0:
  ; XREF IN: 0x1180A2A8(Code_Near_Jump)
  1180A2D0  D80FD801                  MV      .L1    A22, A3
  1180A2D4  64020C03                  LDW     .D1    *A3, A6
  1180A2D8  B58E                      STW     .D2    A7, *-B15(50h)
  1180A2DA  6E4C                      NOP            3
  1180A2DC  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180A2E0  588F1800                  AND     .L1    4, A6, A0
  1180A2E4  D80FA8C3            [A0]  MV      .L1    A10, A7
  1180A2E8  6E3D0102                  LDW     .D2    *B14(4F4h), B4  ; XREF OUT: 0x1182D9FC:dword_1182D9FC
  1180A2EC  2A9C4F03                  MVK     .S2    0FFFF9F38h, B6
  1180A2F0  EAC00803                  MVKH    .S2    11810000h, B6  ; XREF OUT: 0x11819F38:unk_11819F38
  1180A2F4  6E2C                      NOP            2
  1180A2F6  7585                      STW     .D2    A7, *B6[B4]
  1180A2F8  6E3E8102                  LDW     .D2    *B14(4F8h), B5  ; XREF OUT: 0x1182DA00:dword_1182DA00
  1180A2FC  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  1180A300  6E6C                      NOP            4
  1180A302  6DB5                      LDW     .D2    *B6[B5], B6
  1180A304  10CC1600                  B       .S1    sub_11815960  ; XREF OUT: 0x11815960:sub_11815960
  1180A308  58301002                  ADD     .L1X   1, B4, A4
  1180A30C  2AB00402                  MVK     .S2    960h, B4
  1180A310  62418501                  ADDKPC  .S2    loc_1180A314, B3, 2  ; XREF OUT: 0x1180A314:loc_1180A314
loc_1180A314:
  ; XREF IN: 0x1180A310(Code_Near_Jump)
  1180A314  7C3D0102                  STW     .D2    A4, *B14(4F4h)  ; XREF OUT: 0x1182D9FC:dword_1182D9FC
  1180A318  2AB00402                  MVK     .S2    960h, B4
  1180A31C  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  1180A320  13C81610                  CALLP   .S2    sub_11815960, B3  ; XREF OUT: 0x11815960:sub_11815960
  1180A324  58301402          ||      ADD     .L1X   1, B5, A4
  1180A328  7C3E0102                  STW     .D2    A4, *B14(4F8h)  ; XREF OUT: 0x1182DA00:dword_1182DA00
  1180A32C  E442BE01                  LDW     .D2    *B15(48h), A3
  1180A330  286C0102                  MVK     .S1    2D8h, A4
  1180A334  6E4C                      NOP            3
  1180A336  B081                      ADD     .L1    A4, A3, A3
  1180A338  64028C01                  LDW     .D1    *A3, A3
  1180A33C  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  1180A340  00600000                  NOP            4
  1180A344  1AD20C02                  ADDSP   .L2X   B6, A3, B4
  1180A348  6E4C                      NOP            3
  1180A34A  45DD                      STW     .D2    A8, *-B15(28h)
  1180A34C  2E4D0400                  LDB     .D2    *B14(44Dh), B0  ; XREF OUT: 0x1182D955:byte_1182D955
  1180A350  00600000                  NOP            4
  1180A354  20A14031            [!B0] BNOP    .S1    loc_1180A5C0, 5  ; XREF OUT: 0x1180A5C0:loc_1180A5C0
  1180A358  4402D001                  LDH     .D1    *A20, A3
  1180A35C  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  1180A360  403DD103                  ADDAW   .D1    A20, 9, A7
  1180A364  0685                      MV      .L1    A10, A4
  1180A366  06A5                      MV      .L1    A10, A5
  1180A368  6E0C                      NOP
  1180A36A  A611                      CMPLT   .L1    0, A3, A0
  1180A36C  CEC1              ||      MV      .S1    A3, A6
  1180A36E  3A25                [!A0] BNOP    .S1    loc_1180A388, 1  ; XREF OUT: 0x1180A388:loc_1180A388
  1180A370  64029CC1          ||[A0]  LDW     .D1    *A7, A3
  1180A374  A21398C6            [A0]  MVC     .S2    A6, ILC
  1180A378  6E4C                      NOP            3
  1180A37A  660C                      SPLOOP         1
  1180A37C  A080C0E9          .fphead n, l, W, BU, br, nosat, 1001110b
  1180A380  74378C02                  STNDW   .D1    A5:A4, *A3++(8)
  1180A384  00400308                  SPKERNEL        1,0
loc_1180A388:
  ; XREF IN: 0x1180A36E(Code_Near_Jump)
  1180A388  280CCB02                  MVK     .S1    0FFFF9618h, A5
  1180A38C  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x11819618:unk_11819618
  1180A390  BC02                      LDH     .D1    *A5, A3
  1180A392  3382                      MVK     .S2    36, B4
  1180A394  C192                      ADD     .L2X   B4, A5, B4
  1180A396  0685                      MV      .L1    A10, A4
  1180A398  06A5                      MV      .L1    A10, A5
  1180A39A  A611                      CMPLT   .L1    0, A3, A0
  1180A39C  002003EE          .fphead n, l, W, HU, nobr, nosat, 1110000b
  1180A3A0  CEC1              ||      MV      .S1    A3, A6
  1180A3A2  3A23                [!A0] BNOP    .S1    loc_1180A3B8, 1  ; XREF OUT: 0x1180A3B8:loc_1180A3B8
  1180A3A4  E40290C1          ||[A0]  LDW     .D2    *B4, A3
  1180A3A8  A21398C6            [A0]  MVC     .S2    A6, ILC
  1180A3AC  6E4C                      NOP            3
  1180A3AE  660C                      SPLOOP         1
  1180A3B0  74378C02                  STNDW   .D1    A5:A4, *A3++(8)
  1180A3B4  00400308                  SPKERNEL        1,0
loc_1180A3B8:
  ; XREF IN: 0x1180A3A2(Code_Near_Jump)
  1180A3B8  28D0CA02                  MVK     .S1    0FFFF95A0h, A5
  1180A3BC  028020E1          .fphead n, l, W, BU, br, nosat, 0001001b
  1180A3C0  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x118195A0:unk_118195A0
  1180A3C4  BC02                      LDH     .D1    *A5, A3
  1180A3C6  3382                      MVK     .S2    36, B4
  1180A3C8  C192                      ADD     .L2X   B4, A5, B4
  1180A3CA  0685                      MV      .L1    A10, A4
  1180A3CC  06A5                      MV      .L1    A10, A5
  1180A3CE  A611                      CMPLT   .L1    0, A3, A0
  1180A3D0  CEC1              ||      MV      .S1    A3, A6
  1180A3D2  BA25                [!A0] BNOP    .S1    loc_1180A3EC, 1  ; XREF OUT: 0x1180A3EC:loc_1180A3EC
  1180A3D4  E40290C1          ||[A0]  LDW     .D2    *B4, A3
  1180A3D8  A21398C6            [A0]  MVC     .S2    A6, ILC
  1180A3DC  8082C3E3          .fphead n, l, W, HU, br, nosat, 0011110b
  1180A3E0  6E4C                      NOP            3
  1180A3E2  660C                      SPLOOP         1
  1180A3E4  74378C02                  STNDW   .D1    A5:A4, *A3++(8)
  1180A3E8  00400308                  SPKERNEL        1,0
loc_1180A3EC:
  ; XREF IN: 0x1180A3D2(Code_Near_Jump)
  1180A3EC  28E4CA02                  MVK     .S1    0FFFF95C8h, A5
  1180A3F0  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x118195C8:unk_118195C8
  1180A3F4  BC02                      LDH     .D1    *A5, A3
  1180A3F6  3382                      MVK     .S2    36, B4
  1180A3F8  C192                      ADD     .L2X   B4, A5, B4
  1180A3FA  0685                      MV      .L1    A10, A4
  1180A3FC  000023EC          .fphead n, l, W, HU, nobr, nosat, 1100001b
  1180A400  06A5                      MV      .L1    A10, A5
  1180A402  A611                      CMPLT   .L1    0, A3, A0
  1180A404  CEC1              ||      MV      .S1    A3, A6
  1180A406  3A24                [!A0] BNOP    .S1    loc_1180A420, 1  ; XREF OUT: 0x1180A420:loc_1180A420
  1180A408  E40290C1          ||[A0]  LDW     .D2    *B4, A3
  1180A40C  A21398C6            [A0]  MVC     .S2    A6, ILC
  1180A410  6E4C                      NOP            3
  1180A412  660C                      SPLOOP         1
  1180A414  74378C02                  STNDW   .D1    A5:A4, *A3++(8)
  1180A418  00400308                  SPKERNEL        1,0
  1180A41C  0A8060E2          .fphead n, l, W, BU, br, nosat, 0010011b
loc_1180A420:
  ; XREF IN: 0x1180A406(Code_Near_Jump)
  1180A420  28F8CA02                  MVK     .S1    0FFFF95F0h, A5
  1180A424  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x118195F0:unk_118195F0
  1180A428  BC02                      LDH     .D1    *A5, A3
  1180A42A  3382                      MVK     .S2    36, B4
  1180A42C  C192                      ADD     .L2X   B4, A5, B4
  1180A42E  0685                      MV      .L1    A10, A4
  1180A430  06A5                      MV      .L1    A10, A5
  1180A432  A611                      CMPLT   .L1    0, A3, A0
  1180A434  CEC1              ||      MV      .S1    A3, A6
  1180A436  3A26                [!A0] BNOP    .S1    loc_1180A450, 1  ; XREF OUT: 0x1180A450:loc_1180A450
  1180A438  E40290C1          ||[A0]  LDW     .D2    *B4, A3
  1180A43C  008A83E7          .fphead n, l, W, HU, br, nosat, 0111100b
  1180A440  A21398C6            [A0]  MVC     .S2    A6, ILC
  1180A444  6E4C                      NOP            3
  1180A446  660C                      SPLOOP         1
  1180A448  74378C02                  STNDW   .D1    A5:A4, *A3++(8)
  1180A44C  00400308                  SPKERNEL        1,0
loc_1180A450:
  ; XREF IN: 0x1180A436(Code_Near_Jump)
  1180A450  2820CB02                  MVK     .S1    0FFFF9640h, A5
  1180A454  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x11819640:unk_11819640
  1180A458  BC02                      LDH     .D1    *A5, A3
  1180A45A  3382                      MVK     .S2    36, B4
  1180A45C  000043E8          .fphead n, l, W, HU, nobr, nosat, 1000010b
  1180A460  C192                      ADD     .L2X   B4, A5, B4
  1180A462  0685                      MV      .L1    A10, A4
  1180A464  06A5                      MV      .L1    A10, A5
  1180A466  A611                      CMPLT   .L1    0, A3, A0
  1180A468  CEC1              ||      MV      .S1    A3, A6
  1180A46A  BA24                [!A0] BNOP    .S1    loc_1180A484, 1  ; XREF OUT: 0x1180A484:loc_1180A484
  1180A46C  E40290C1          ||[A0]  LDW     .D2    *B4, A3
  1180A470  A21398C6            [A0]  MVC     .S2    A6, ILC
  1180A474  6E4C                      NOP            3
  1180A476  660C                      SPLOOP         1
  1180A478  74378C02                  STNDW   .D1    A5:A4, *A3++(8)
  1180A47C  2880E0E4          .fphead n, l, W, BU, br, nosat, 0100111b
  1180A480  00400308                  SPKERNEL        1,0
loc_1180A484:
  ; XREF IN: 0x1180A46A(Code_Near_Jump)
  1180A484  2848CB02                  MVK     .S1    0FFFF9690h, A5
  1180A488  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x11819690:unk_11819690
  1180A48C  BC02                      LDH     .D1    *A5, A3
  1180A48E  3382                      MVK     .S2    36, B4
  1180A490  C192                      ADD     .L2X   B4, A5, B4
  1180A492  0685                      MV      .L1    A10, A4
  1180A494  06A5                      MV      .L1    A10, A5
  1180A496  A611                      CMPLT   .L1    0, A3, A0
  1180A498  CEC1              ||      MV      .S1    A3, A6
  1180A49A  BA26                [!A0] BNOP    .S1    loc_1180A4B4, 1  ; XREF OUT: 0x1180A4B4:loc_1180A4B4
  1180A49C  00A803EF          .fphead n, l, W, HU, br, nosat, 1111000b
  1180A4A0  E40290C1          ||[A0]  LDW     .D2    *B4, A3
  1180A4A4  A21398C6            [A0]  MVC     .S2    A6, ILC
  1180A4A8  6E4C                      NOP            3
  1180A4AA  660C                      SPLOOP         1
  1180A4AC  74378C02                  STNDW   .D1    A5:A4, *A3++(8)
  1180A4B0  00400308                  SPKERNEL        1,0
loc_1180A4B4:
  ; XREF IN: 0x1180A49A(Code_Near_Jump)
  1180A4B4  2884CE02                  MVK     .S1    0FFFF9D08h, A5
  1180A4B8  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x11819D08:unk_11819D08
  1180A4BC  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  1180A4C0  BC02                      LDH     .D1    *A5, A3
  1180A4C2  3382                      MVK     .S2    36, B4
  1180A4C4  C192                      ADD     .L2X   B4, A5, B4
  1180A4C6  0685                      MV      .L1    A10, A4
  1180A4C8  06A5                      MV      .L1    A10, A5
  1180A4CA  A611                      CMPLT   .L1    0, A3, A0
  1180A4CC  CEC1              ||      MV      .S1    A3, A6
  1180A4CE  3A25                [!A0] BNOP    .S1    loc_1180A4E8, 1  ; XREF OUT: 0x1180A4E8:loc_1180A4E8
  1180A4D0  E40290C1          ||[A0]  LDW     .D2    *B4, A3
  1180A4D4  A21398C6            [A0]  MVC     .S2    A6, ILC
  1180A4D8  6E4C                      NOP            3
  1180A4DA  660C                      SPLOOP         1
  1180A4DC  A080E3E9          .fphead n, l, W, HU, br, nosat, 1001111b
  1180A4E0  74378C02                  STNDW   .D1    A5:A4, *A3++(8)
  1180A4E4  00400308                  SPKERNEL        1,0
loc_1180A4E8:
  ; XREF IN: 0x1180A4CE(Code_Near_Jump)
  1180A4E8  28B4CB02                  MVK     .S1    0FFFF9768h, A5
  1180A4EC  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x11819768:unk_11819768
  1180A4F0  BC02                      LDH     .D1    *A5, A3
  1180A4F2  3382                      MVK     .S2    36, B4
  1180A4F4  C192                      ADD     .L2X   B4, A5, B4
  1180A4F6  0685                      MV      .L1    A10, A4
  1180A4F8  06A5                      MV      .L1    A10, A5
  1180A4FA  A611                      CMPLT   .L1    0, A3, A0
  1180A4FC  002003EE          .fphead n, l, W, HU, nobr, nosat, 1110000b
  1180A500  CEC1              ||      MV      .S1    A3, A6
  1180A502  3A23                [!A0] BNOP    .S1    loc_1180A518, 1  ; XREF OUT: 0x1180A518:loc_1180A518
  1180A504  E40290C1          ||[A0]  LDW     .D2    *B4, A3
  1180A508  A21398C6            [A0]  MVC     .S2    A6, ILC
  1180A50C  6E4C                      NOP            3
  1180A50E  660C                      SPLOOP         1
  1180A510  74378C02                  STNDW   .D1    A5:A4, *A3++(8)
  1180A514  00400308                  SPKERNEL        1,0
loc_1180A518:
  ; XREF IN: 0x1180A502(Code_Near_Jump)
  1180A518  28C8CB02                  MVK     .S1    0FFFF9790h, A5
  1180A51C  028020E1          .fphead n, l, W, BU, br, nosat, 0001001b
  1180A520  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x11819790:unk_11819790
  1180A524  BC02                      LDH     .D1    *A5, A3
  1180A526  3382                      MVK     .S2    36, B4
  1180A528  C192                      ADD     .L2X   B4, A5, B4
  1180A52A  0685                      MV      .L1    A10, A4
  1180A52C  06A5                      MV      .L1    A10, A5
  1180A52E  A611                      CMPLT   .L1    0, A3, A0
  1180A530  CEC1              ||      MV      .S1    A3, A6
  1180A532  BA25                [!A0] BNOP    .S1    loc_1180A54C, 1  ; XREF OUT: 0x1180A54C:loc_1180A54C
  1180A534  E40290C1          ||[A0]  LDW     .D2    *B4, A3
  1180A538  A21398C6            [A0]  MVC     .S2    A6, ILC
  1180A53C  8082C3E3          .fphead n, l, W, HU, br, nosat, 0011110b
  1180A540  6E4C                      NOP            3
  1180A542  660C                      SPLOOP         1
  1180A544  74378C02                  STNDW   .D1    A5:A4, *A3++(8)
  1180A548  00400308                  SPKERNEL        1,0
loc_1180A54C:
  ; XREF IN: 0x1180A532(Code_Near_Jump)
  1180A54C  28DCCB02                  MVK     .S1    0FFFF97B8h, A5
  1180A550  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x118197B8:unk_118197B8
  1180A554  BC02                      LDH     .D1    *A5, A3
  1180A556  3382                      MVK     .S2    36, B4
  1180A558  C192                      ADD     .L2X   B4, A5, B4
  1180A55A  0685                      MV      .L1    A10, A4
  1180A55C  000023EC          .fphead n, l, W, HU, nobr, nosat, 1100001b
  1180A560  06A5                      MV      .L1    A10, A5
  1180A562  A611                      CMPLT   .L1    0, A3, A0
  1180A564  CEC1              ||      MV      .S1    A3, A6
  1180A566  3A24                [!A0] BNOP    .S1    loc_1180A580, 1  ; XREF OUT: 0x1180A580:loc_1180A580
  1180A568  E40290C1          ||[A0]  LDW     .D2    *B4, A3
  1180A56C  A21398C6            [A0]  MVC     .S2    A6, ILC
  1180A570  6E4C                      NOP            3
  1180A572  660C                      SPLOOP         1
  1180A574  74378C02                  STNDW   .D1    A5:A4, *A3++(8)
  1180A578  00400308                  SPKERNEL        1,0
  1180A57C  0A8060E2          .fphead n, l, W, BU, br, nosat, 0010011b
loc_1180A580:
  ; XREF IN: 0x1180A566(Code_Near_Jump)
  1180A580  28F0CB02                  MVK     .S1    0FFFF97E0h, A5
  1180A584  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x118197E0:unk_118197E0
  1180A588  BC02                      LDH     .D1    *A5, A3
  1180A58A  3382                      MVK     .S2    36, B4
  1180A58C  C192                      ADD     .L2X   B4, A5, B4
  1180A58E  0685                      MV      .L1    A10, A4
  1180A590  06A5                      MV      .L1    A10, A5
  1180A592  A611                      CMPLT   .L1    0, A3, A0
  1180A594  CEC1              ||      MV      .S1    A3, A6
  1180A596  3A26                [!A0] BNOP    .S1    loc_1180A5B0, 1  ; XREF OUT: 0x1180A5B0:loc_1180A5B0
  1180A598  E40290C1          ||[A0]  LDW     .D2    *B4, A3
  1180A59C  008A83E7          .fphead n, l, W, HU, br, nosat, 0111100b
  1180A5A0  A21398C6            [A0]  MVC     .S2    A6, ILC
  1180A5A4  6E4C                      NOP            3
  1180A5A6  660C                      SPLOOP         1
  1180A5A8  74378C02                  STNDW   .D1    A5:A4, *A3++(8)
  1180A5AC  00400308                  SPKERNEL        1,0
loc_1180A5B0:
  ; XREF IN: 0x1180A596(Code_Near_Jump)
  1180A5B0  7D140105                  STW     .D2    A10, *B14(450h)  ; XREF OUT: 0x1182D958:dword_1182D958
  1180A5B4  D80FB001          ||      MV      .L1    A12, A3
  1180A5B8  64020C03                  LDW     .D1    *A3, A6
  1180A5BC  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
loc_1180A5C0:
  ; XREF IN: 0x1180A354(Code_Near_Jump)
  1180A5C0  6E180100                  LDW     .D2    *B14(460h), B0  ; XREF OUT: 0x1182D968:dword_1182D968
  1180A5C4  5AA38402                  MVK     .L2    1, B5
  1180A5C8  2A684B02                  MVK     .S2    0FFFF96D0h, B4
  1180A5CC  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118196D0:unk_118196D0
  1180A5D0  00000000                  NOP
  1180A5D4  7E188132            [!B0] STW     .D2    B5, *B14(460h)  ; XREF OUT: 0x1182D968:dword_1182D968
  1180A5D8  D91F9031            [!B0] MV      .L1X   B4, A3
  1180A5DC  A1062832          ||[!B0] MV      .S1    A10, A4
  1180A5E0  E4021022          ||[B0]  LDW     .D2    *B4, A4
  1180A5E4  74020C35            [!B0] STW     .D1    A10, *A3
  1180A5E8  6402B401                  LDW     .D1    *A13, A3
  1180A5EC  1E648402                  LDBU    .D2    *B14(464h), B5  ; XREF OUT: 0x1182D96C:byte_1182D96C
  1180A5F0  6E4C                      NOP            3
  1180A5F2  E279                      EXTU    .S1    A3, 24, 24, A3
  1180A5F4  6E0C                      NOP
  1180A5F6  E9B5                      CMPEQ   .L2X   B5, A3, B0
  1180A5F8  08188F33            [!B0] EXTU    .S1    A3, 24, 24, A7
  1180A5FC  000000E6          .fphead n, l, W, BU, nobr, nosat, 0110000b
  1180A600  38099C31            [!B0] INTSPU  .L1    A7, A3
  1180A604  A840C032            [!B0] MVK     .S1    0FFFF8081h, A5
  1180A608  68C09D32            [!B0] MVKH    .S1    3B800000h, A5
  1180A60C  00000000                  NOP
  1180A610  00AE0C32            [!B0] MPYSP   .M1    A5, A3, A4
  1180A614  00400000                  NOP            3
  1180A618  F4021032            [!B0] STW     .D2    A4, *B4
  1180A61C  3C648433            [!B0] STB     .D2    A7, *B14(464h)  ; XREF OUT: 0x1182D96C:byte_1182D96C
  1180A620  E642BC02                  LDW     .D2    *B15(8), B5
  1180A624  6E170103                  LDW     .D2    *B14(45Ch), B6  ; XREF OUT: 0x1182D964:dword_1182D964
  1180A628  4DDD                      LDW     .D2    *-B15(28h), A8
  1180A62A  6E4C                      NOP            3
  1180A62C  02CE9402                  MPYSP   .M2    B6, B5, B5
  1180A630  009E9001                  MPYSP   .M1X   A4, B4, A3
  1180A634  00400000                  NOP            3
  1180A638  18729407                  ADDSP   .L1X   A3, B5, A15
  1180A63C  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  1180A640  590F1900                  AND     .L1    8, A6, A0
  1180A644  6EFF0002          ||      LDW     .D2    *B14(3FCh), B4  ; XREF OUT: 0x1182D904:dword_1182D904
  1180A648  20A162C0            [A0]  BNOP    .S1    loc_1180A704, 5  ; XREF OUT: 0x1180A704:loc_1180A704
  1180A64C  40FD3402                  ADDAW   .D1    A13, 7, A4
  1180A650  4C00                      LDW     .D1    *A4, A4
  1180A652  6E6C                      NOP            4
  1180A654  027A                      EXTU    .S1    A4, 27, 31, A0
  1180A656  674A                [!A0] MVK     .L2    0, B4
  1180A658  204196D0          ||[!A0] BNOP    .S1    loc_1180A76C, 2  ; XREF OUT: 0x1180A76C:loc_1180A76C
  1180A65C  000800E6          .fphead n, l, W, BU, nobr, nosat, 0110000b
  1180A660  6AD060D2            [!A0] MVKH    .S2    0C1A00000h, B4
  1180A664  6C1481D1            [!A0] LDW     .D2    *B14(450h), A3  ; XREF OUT: 0x1182D958:dword_1182D958
  1180A668  D81F9005                  MV      .L1X   B4, A11
  1180A66C  5BA30006                  MVK     .L2    0, B12
  1180A670  D80F2807          ||      MV      .L1    A10, A14
  1180A674  8ADE3306                  SET     .S2    B12, 30, 30, B12
  1180A678  5BA38005                  MVK     .L2    0, B11
  1180A67C  2B604805          ||      MVK     .S2    0FFFF90C0h, B10
  1180A680  43400002          ||      MVK     .D2    2, B4
  1180A684  2862CA05          ||      MVK     .S1    0FFFF94C4h, A11
  1180A688  8BFDAE05                  SET     .S2    B11, 23, 29, B11
  1180A68C  E9C08805          ||      MVKH    .S1    11810000h, A11  ; XREF OUT: 0x118194C4:unk_118194C4
  1180A690  F6A23E02          ||      STW     .D2    B4, *B15(54h)
  1180A694  EAC00805                  MVKH    .S2    11810000h, B10  ; XREF OUT: 0x118190C0:unk_118190C0
  1180A698  64322C02                  LDW     .D1    *++A11(4), A4
  1180A69C  A8ED8701                  MVK     .S1    0FDBh, A3
  1180A6A0  E824A001                  MVKH    .S1    40490000h, A3
  1180A6A4  907A1500                  B       .S1    sub_11815274  ; XREF OUT: 0x11815274:sub_11815274
  1180A6A8  62018501                  ADDKPC  .S2    loc_1180A6B4, B3, 0  ; XREF OUT: 0x1180A6B4:loc_1180A6B4
  1180A6AC  006E1002                  MPYSP   .M1    A3, A4, A4
  1180A6B0  00400000                  NOP            3
loc_1180A6B4:
  ; XREF IN: 0x1180A6A8(Code_Near_Jump)
  1180A6B4  18823807                  ADDSP   .L1    A4, A14, A14
  1180A6B8  E7362802                  LDW     .D2    *B10++(4), B4
  1180A6BC  6402AC01          ||      LDW     .D1    *A11, A3
  1180A6C0  00600000                  NOP            4
  1180A6C4  1A920C02                  ADDSP   .L2X   B4, A3, B4
  1180A6C8  00400000                  NOP            3
  1180A6CC  76022C02                  STW     .D1    B4, *A11
  1180A6D0  628E2C00                  CMPGTSP .S2    B4, B11, B0
  1180A6D4  3A823022            [B0]  SUBSP   .L2    B4, B12, B4
  1180A6D8  00400000                  NOP            3
  1180A6DC  76022C22            [B0]  STW     .D1    B4, *A11
  1180A6E0  CDBE                      LDW     .D2    *-B15(54h), A8
  1180A6E2  6E6C                      NOP            4
  1180A6E4  00FE                      ADD     .L1X   -1, B4, A0
  1180A6E6  41EE              ||      ADD     .L2    -1, B4, B4
  1180A6E8  2AB7                [A0]  BNOP    .S1    loc_1180A798, 5  ; XREF OUT: 0x1180A798:loc_1180A798
  1180A6EA  C5BE              ||      STW     .D2    A8, *-B15(54h)
  1180A6EC  23414600                  BNOP    .S2    loc_1180A76C, 2  ; XREF OUT: 0x1180A76C:loc_1180A76C
  1180A6F0  2895D101          ||      MVK     .S1    0FFFFA32Ah, A3
  1180A6F4  E8CC9D01                  MVKH    .S1    3B990000h, A3
  1180A6F8  006EB805                  MPYSP   .M1    A3, A14, A11
  1180A6FC  1480E0E0          .fphead n, l, W, BU, br, nosat, 0000111b
  1180A700  6C148101                  LDW     .D2    *B14(450h), A3  ; XREF OUT: 0x1182D958:dword_1182D958
loc_1180A704:
  ; XREF IN: 0x1180A648(Code_Near_Jump)
  1180A704  A9ED8701                  MVK     .S1    0FDBh, A3
  1180A708  926E1500          ||      B       .S2    sub_11815274  ; XREF OUT: 0x11815274:sub_11815274
  1180A70C  E824A001                  MVKH    .S1    40490000h, A3
  1180A710  007E1002                  MPYSP   .M1X   A3, B4, A4
  1180A714  62418601                  ADDKPC  .S2    loc_1180A718, B3, 2  ; XREF OUT: 0x1180A718:loc_1180A718
loc_1180A718:
  ; XREF IN: 0x1180A714(Code_Near_Jump)
  1180A718  6EFF0002                  LDW     .D2    *B14(3FCh), B4  ; XREF OUT: 0x1182D904:dword_1182D904
  1180A71C  AAAAAA02                  MVK     .S2    5555h, B5
  1180A720  EA4A9F02                  MVKH    .S2    3E950000h, B5
  1180A724  00200000                  NOP            2
  1180A728  1AA21002                  ADDSP   .L2    B5, B4, B4
  1180A72C  6E0C                      NOP
  1180A72E  A706                      MVK     .L2    0, B5
  1180A730  8AFD9602                  SET     .S2    B5, 23, 29, B5
  1180A734  628E1400                  CMPGTSP .S2    B4, B5, B0
  1180A738  7EFF0032            [!B0] STW     .D2    B4, *B14(3FCh)  ; XREF OUT: 0x1182D904:dword_1182D904
  1180A73C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  1180A740  58A38021            [B0]  MVK     .L1    0, A3
  1180A744  88DE8F21            [B0]  SET     .S1    A3, 30, 30, A3
  1180A748  00000000                  NOP
  1180A74C  3A920C22            [B0]  SUBSP   .L2X   B4, A3, B4
  1180A750  00400000                  NOP            3
  1180A754  7EFF0022            [B0]  STW     .D2    B4, *B14(3FCh)  ; XREF OUT: 0x1182D904:dword_1182D904
  1180A758  2AB64102                  MVK     .S2    0FFFF836Ch, B4
  1180A75C  6AF51D02                  MVKH    .S2    3BEA0000h, B4
  1180A760  6C148101                  LDW     .D2    *B14(450h), A3  ; XREF OUT: 0x1182D958:dword_1182D958
  1180A764  009E9005                  MPYSP   .M1X   A4, B4, A11
  1180A768  00000000                  NOP
loc_1180A76C:
  ; XREF IN: 0x1180A658(Code_Near_Jump), 0x1180A6EC(Code_Near_Jump)
  1180A76C  5AA30005                  MVK     .L2    0, B10
  1180A770  6A906005                  MVKH    .S2    0C1200000h, B10
  1180A774  625E2D00                  CMPGTSP .S2X   B10, A11, B0
  1180A778  D80FAC37            [!B0] MV      .L1    A11, A15
  1180A77C  E6423E02                  LDW     .D2    *B15(48h), B4
  1180A780  A8991902                  MVK     .S1    3333h, A4
  1180A784  2A5A8102                  MVK     .S2    2B4h, B5
  1180A788  E8991F02                  MVKH    .S1    3F330000h, A4
  1180A78C  008E3C02                  MPYSP   .M1    A4, A15, A4
  1180A790  41A2                      ADD     .L2    B5, B4, B4
  1180A792  5D10                      LDW     .D2    *B4, B5
  1180A794  1AB29002                  ADDSP   .L2X   B5, A4, B5
loc_1180A798:
  ; XREF IN: 0x1180A6E8(Code_Near_Jump)
  1180A798  6E4C                      NOP            3
  1180A79A  5510                      STW     .D2    B5, *B4
  1180A79C  000010EA          .fphead p, l, W, BU, nobr, nosat, 1010000b
  1180A7A0  006E1002                  MPYSP   .M1    A3, A4, A4
  1180A7A4  2A0A5702                  MVK     .S2    0FFFFAE14h, B4
  1180A7A8  EAA31F02                  MVKH    .S2    3F470000h, B4
  1180A7AC  00000000                  NOP
  1180A7B0  009E1007                  MPYSP   .M1X   A4, B4, A14
  1180A7B4  288A5D02                  MVK     .S1    0FFFFBB14h, A4
  1180A7B8  E8BD1F02                  MVKH    .S1    3F7B0000h, A4
  1180A7BC  A06E1000                  CMPLTSP .S1    A3, A4, A0
  1180A7C0  2AAC7FD2            [!A0] MVK     .S2    0FFFFFF58h, B4
  1180A7C4  EABF1FD2            [!A0] MVKH    .S2    3F7F0000h, B4
  1180A7C8  7E1401D2            [!A0] STW     .D2    B4, *B14(450h)  ; XREF OUT: 0x1182D958:dword_1182D958
  1180A7CC  A84444C2            [A0]  MVK     .S1    0FFFF8889h, A4
  1180A7D0  68441EC2            [A0]  MVKH    .S1    3C880000h, A4
  1180A7D4  18828CC1            [A0]  ADDSP   .L1    A4, A3, A3
  1180A7D8  00400000                  NOP            3
  1180A7DC  7C1481C1            [A0]  STW     .D2    A3, *B14(450h)  ; XREF OUT: 0x1182D958:dword_1182D958
  1180A7E0  D80FB001                  MV      .L1    A12, A3
  1180A7E4  64028C01                  LDW     .D1    *A3, A3
  1180A7E8  6E6C                      NOP            4
  1180A7EA  8209                      EXTU    .S1    A3, 8, 31, A0
  1180A7EC  20A132D3            [!A0] BNOP    .S1    loc_1180AE44, 5  ; XREF OUT: 0x1180AE44:loc_1180AE44
  1180A7F0  6E1A0100                  LDW     .D2    *B14(468h), B0  ; XREF OUT: 0x1182D970:dword_1182D970
  1180A7F4  5AA30402                  MVK     .L2    1, B4
  1180A7F8  286CCB07                  MVK     .S1    0FFFF96D8h, A15
  1180A7FC  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  1180A800  E8C08807                  MVKH    .S1    11810000h, A15  ; XREF OUT: 0x118196D8:unk_118196D8
  1180A804  D80F3C02                  MV      .L1    A15, A4
  1180A808  90030020            [B0]  B       .S1    loc_1180A81C  ; XREF OUT: 0x1180A81C:loc_1180A81C
  1180A80C  1051EC3F            [!B0] B       .S1    sub_11800A88  ; XREF OUT: 0x11800A88:sub_11800A88
  1180A810  00600000                  NOP            4
  1180A814  7F1A0102                  STW     .D2    B4, *B14(468h)  ; XREF OUT: 0x1182D970:dword_1182D970
  1180A818  62018701          ||      ADDKPC  .S2    loc_1180A81C, B3, 0  ; XREF OUT: 0x1180A81C:loc_1180A81C
loc_1180A81C:
  ; XREF IN: 0x1180A808(Code_Near_Jump), 0x1180A818(Code_Near_Jump)
  1180A81C  A07E2900                  CMPLTSP .S1X   A11, B10, A0
  1180A820  100300D0            [!A0] B       .S1    loc_1180A838  ; XREF OUT: 0x1180A838:loc_1180A838
  1180A824  907DECCF            [A0]  B       .S1    sub_11800C0C  ; XREF OUT: 0x11800C0C:sub_11800C0C
  1180A828  07F7                      MV      .L2X   A14, B7
  1180A82A  8687                      MV      .L1    A15, A4
  1180A82C  0797                      MV      .L2X   A14, B4
  1180A82E  6E0C                      NOP
  1180A830  62018501                  ADDKPC  .S2    loc_1180A834, B3, 0  ; XREF OUT: 0x1180A834:loc_1180A834
loc_1180A834:
  ; XREF IN: 0x1180A830(Code_Near_Jump)
  1180A834  DA1F9003                  MV      .L2X   A4, B7
loc_1180A838:
  ; XREF IN: 0x1180A820(Code_Near_Jump)
  1180A838  9001EC0F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180A83C  000080E1          .fphead n, l, W, BU, nobr, nosat, 0001100b
  1180A840  28D04A02                  MVK     .S1    0FFFF95A0h, A4
  1180A844  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118195A0:unk_118195A0
  1180A848  62218401                  ADDKPC  .S2    loc_1180A850, B3, 1  ; XREF OUT: 0x1180A850:loc_1180A850
  1180A84C  DA0F1C02                  MV      .L2    B7, B4
loc_1180A850:
  ; XREF IN: 0x1180A848(Code_Near_Jump)
  1180A850  5BA30002                  MVK     .L2    0, B4
  1180A854  6EE78002          ||      LDW     .D2    *B14(39Ch), B5  ; XREF OUT: 0x1182D8A4:dword_1182D8A4
  1180A858  6A402002                  MVKH    .S2    40800000h, B4
  1180A85C  029E1002                  MPYSP   .M2X   B4, A4, B4
  1180A860  00400000                  NOP            3
  1180A864  02AE9002                  MPYSP   .M2    B5, B4, B5
  1180A868  A605                      MVK     .L1    0, A3
  1180A86A  A2F9                      SET     .S1    A3, 31, 31, A3
  1180A86C  00000000                  NOP
  1180A870  FABD0C03                  XOR     .L2X   B5, A3, B6
  1180A874  605E1500                  CMPGTSP .S1X   A10, B5, A0
  1180A878  DA0F14D3            [!A0] MV      .L2    B5, B6
  1180A87C  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  1180A880  6EF50002                  LDW     .D2    *B14(3D4h), B4  ; XREF OUT: 0x1182D8DC:dword_1182D8DC
  1180A884  A28E1800                  CMPLTSP .S2    B4, B6, B0
  1180A888  20A12220            [B0]  BNOP    .S1    loc_1180A8C4, 5  ; XREF OUT: 0x1180A8C4:loc_1180A8C4
  1180A88C  3A829804                  SUBSP   .L2    B4, B6, B9
  1180A890  2AA92404                  MVK     .S2    4952h, B8
  1180A894  EACE1C04                  MVKH    .S2    399D0000h, B8
  1180A898  00000000                  NOP
  1180A89C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180A8A0  030E2503                  MPYSP   .M2    B8, B9, B6
  1180A8A4  3A829804          ||      SUBSP   .L2    B4, B6, B9
  1180A8A8  6E2C                      NOP            2
  1180A8AA  0A09                      BNOP    .S1    loc_1180A8E8, 0  ; XREF OUT: 0x1180A8E8:loc_1180A8E8
  1180A8AC  030E2504                  MPYSP   .M2    B8, B9, B8
  1180A8B0  3A821803          ||      SUBSP   .L2    B4, B6, B6
  1180A8B4  00400000                  NOP            3
  1180A8B8  7FF50003                  STW     .D2    B6, *B14(3D4h)  ; XREF OUT: 0x1182D8DC:dword_1182D8DC
  1180A8BC  008080E0          .fphead n, l, W, BU, br, nosat, 0000100b
  1180A8C0  3A822002          ||      SUBSP   .L2    B4, B8, B4
loc_1180A8C4:
  ; XREF IN: 0x1180A888(Code_Near_Jump)
  1180A8C4  3A821803                  SUBSP   .L2    B4, B6, B6
  1180A8C8  AA666604                  MVK     .S2    0FFFFCCCDh, B8
  1180A8CC  6A261F04                  MVKH    .S2    3E4C0000h, B8
  1180A8D0  00000000                  NOP
  1180A8D4  020E1903                  MPYSP   .M2    B8, B6, B6
  1180A8D8  00400000                  NOP            3
  1180A8DC  3A821802                  SUBSP   .L2    B4, B6, B4
  1180A8E0  00400000                  NOP            3
  1180A8E4  7EF50002                  STW     .D2    B4, *B14(3D4h)  ; XREF OUT: 0x1182D8DC:dword_1182D8DC
loc_1180A8E8:
  ; XREF IN: 0x1180A8AA(Code_Near_Jump)
  1180A8E8  6EF40003                  LDW     .D2    *B14(3D0h), B6  ; XREF OUT: 0x1182D8D8:dword_1182D8D8
  1180A8EC  028E1802                  MPYSP   .M2    B4, B6, B4
  1180A8F0  A8558201                  MVK     .S1    4ABh, A3
  1180A8F4  E8859E01                  MVKH    .S1    3D0B0000h, A3
  1180A8F8  AA47E104                  MVK     .S2    0FFFFC28Fh, B9
  1180A8FC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180A900  EA3A9E04                  MVKH    .S2    3C750000h, B9
  1180A904  B8920C03                  SUBSP   .L1X   B4, A3, A6
  1180A908  B8928C02                  SUBSP   .L1X   B4, A3, A5
  1180A90C  629E0C00                  CMPGTSP .S2X   B4, A3, B0
  1180A910  00000000                  NOP
  1180A914  00DE980F                  MPYSP   .M1X   A6, B6, A31
  1180A918  00000000                  NOP
  1180A91C  02DE1404                  MPYSP   .M2X   B6, A5, B8
  1180A920  00200000                  NOP            2
  1180A924  023EFD04                  MPYSP   .M2X   B9, A31, B9
  1180A928  02AE2104                  MPYSP   .M2    B13, B8, B8
  1180A92C  00200000                  NOP            2
  1180A930  3AC22433            [!B0] SUBSP   .L2    B6, B9, B6
  1180A934  3AC22023            [B0]  SUBSP   .L2    B6, B8, B6
  1180A938  00600000                  NOP            4
  1180A93C  607E1800                  CMPGTSP .S1X   A3, B6, A0
  1180A940  DA1F0CC3            [A0]  MV      .L2X   A3, B6
  1180A944  5AA38005                  MVK     .L2    0, B11
  1180A948  8AFDAE05                  SET     .S2    B11, 23, 29, B11
  1180A94C  62CE2C00                  CMPGTSP .S2    B6, B11, B0
  1180A950  7EF40033            [!B0] STW     .D2    B6, *B14(3D0h)  ; XREF OUT: 0x1182D8D8:dword_1182D8D8
  1180A954  DB0F2C23            [B0]  MV      .L2    B11, B6
  1180A958  7EF48025          ||[B0]  STW     .D2    B11, *B14(3D0h)  ; XREF OUT: 0x1182D8D8:dword_1182D8D8
  1180A95C  02CE1402                  MPYSP   .M2    B6, B5, B4
  1180A960  28649201                  MVK     .S1    24C8h, A3
  1180A964  E642BE0F                  LDW     .D2    *B15(48h), B31
  1180A968  6EE88002                  LDW     .D2    *B14(3A0h), B5  ; XREF OUT: 0x1182D8A8:dword_1182D8A8
  1180A96C  E80FA001                  MVKH    .S1    401F0000h, A3
  1180A970  007E9001                  MPYSP   .M1X   A3, B4, A3
  1180A974  2A400103                  MVK     .S2    280h, B6
  1180A978  7AC07C02                  ADD     .L2    B6, B31, B4
  1180A97C  E6021003                  LDW     .D2    *B4, B6
  1180A980  007E9401                  MPYSP   .M1X   A3, B5, A3
  1180A984  00400000                  NOP            3
  1180A988  18729801                  ADDSP   .L1X   A3, B6, A3
  1180A98C  6E4C                      NOP            3
  1180A98E  3500                      STW     .D2    A3, *B4
  1180A990  2824B001                  MVK     .S1    6048h, A3
  1180A994  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816048:unk_11816048
  1180A998  C0DD8D07                  SUBAW   .D1    A3, 0Eh, A15
  1180A99C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  1180A9A0  6402BC01                  LDW     .D1    *A15, A3
  1180A9A4  08188D01                  EXTU    .S1    A3, 8, 24, A3
  1180A9A8  588A8D02                  CMPEQ   .L1    12, A3, A5
  1180A9AC  5A7A0D02                  CMPEQ   .L2X   11, A3, B4
  1180A9B0  6E0C                      NOP
  1180A9B2  28B6                      OR      .L1X   A5, B4, A0
  1180A9B4  20A120D0            [!A0] BNOP    .S1    loc_1180A9E0, 5  ; XREF OUT: 0x1180A9E0:loc_1180A9E0
  1180A9B8  90D1EB0F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180A9BC  000010E2          .fphead p, l, W, BU, nobr, nosat, 0010000b
  1180A9C0  28E44A02                  MVK     .S1    0FFFF95C8h, A4
  1180A9C4  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118195C8:unk_118195C8
  1180A9C8  62218401                  ADDKPC  .S2    loc_1180A9D0, B3, 1  ; XREF OUT: 0x1180A9D0:loc_1180A9D0
  1180A9CC  DA0F1C02                  MV      .L2    B7, B4
loc_1180A9D0:
  ; XREF IN: 0x1180A9C8(Code_Near_Jump)
  1180A9D0  21810800                  BNOP    .S1    loc_1180A9E0, 4  ; XREF OUT: 0x1180A9E0:loc_1180A9E0
  1180A9D4  6402BC01          ||      LDW     .D1    *A15, A3
  1180A9D8  09188D01                  EXTU    .S1    A3, 8, 24, A3
  1180A9DC  00000000          ||      NOP
loc_1180A9E0:
  ; XREF IN: 0x1180A9B4(Code_Near_Jump), 0x1180A9D0(Code_Near_Jump)
  1180A9E0  594A8D02                  CMPEQ   .L1    10, A3, A5
  1180A9E4  2808000F          ||      MVK     .S1    10h, A30
  1180A9E8  5B9A0D02                  CMPEQ   .L2X   12, A3, B4
  1180A9EC  586A8D0F          ||      CMPEQ   .L1    11, A3, A31
  1180A9F0  5ABA8D0F                  CMPEQ   .L2X   13, A3, B31
  1180A9F4  F8BF1003                  OR      .L1X   A5, B4, A6
  1180A9F8  F8EF1B03                  OR      .L1    A31, A6, A6
  1180A9FC  786AF801                  CMPEQ   .L1    A3, A30, A3
  1180AA00  FAFF1B02                  OR      .L2X   B31, A6, B4
  1180AA04  FA9F0C00                  OR      .L2X   B4, A3, B0
  1180AA08  20A1D830            [!B0] BNOP    .S1    loc_1180ABB0, 5  ; XREF OUT: 0x1180ABB0:loc_1180ABB0
  1180AA0C  D80F9005                  MV      .L1    A4, A11
  1180AA10  2EDC0300                  LDB     .D2    *B14(3DCh), B0  ; XREF OUT: 0x1182D8E4:byte_1182D8E4
  1180AA14  20A13A30            [!B0] BNOP    .S1    loc_1180AA74, 5  ; XREF OUT: 0x1180AA74:loc_1180AA74
  1180AA18  06A5                      MV      .L1    A10, A5
  1180AA1A  0E85              ||      MV      .S1    A10, A4
  1180AA1C  001010E8          .fphead p, l, W, BU, nobr, nosat, 1000000b
  1180AA20  3302                      MVK     .S2    32, B4
  1180AA22  418E                      ADD     .L2    -4, B4, B4
  1180AA24  2B644803          ||      MVK     .S2    0FFFF90C8h, B6
  1180AA28  D7B2              ||      MV      .D2X   A5, B5
  1180AA2A  6FDA                      MVC     .S2    B4, ILC
  1180AA2C  EAC00803                  MVKH    .S2    11810000h, B6  ; XREF OUT: 0x118190C8:unk_118190C8
  1180AA30  670C                      SPLOOPD        1
  1180AA32  4792              ||      MV      .L2X   A4, B4
  1180AA34  3017              ||      ADD     .L1X   8, B6, A3
  1180AA36  453D                      STDW    .D2    B5:B4, *B6++(10h)
  1180AA38  44570C02          ||      STDW    .D1    A5:A4, *A3++(10h)
  1180AA3C  020BA4E6          .fphead n, l, DW/NDW, W, nobr, nosat, 0110101b
  1180AA40  00400308                  SPKERNEL        1,0
  1180AA44  2A100002                  MVK     .S2    20h, B4
  1180AA48  2A644903                  MVK     .S2    0FFFF92C8h, B6
  1180AA4C  EBC00803                  MVKH    .S2    11810000h, B6  ; XREF OUT: 0x118192C8:unk_118192C8
  1180AA50  5A809303          ||      SUB     .L2    B4, 4, B7
  1180AA54  DB1F1002                  MV      .L2X   A4, B4
  1180AA58  A3039C06          ||      MVC     .S2    B7, ILC
  1180AA5C  00000000          ||      NOP
  1180AA60  670C                      SPLOOPD        1
  1180AA62  C7B2              ||      MV      .L2X   A5, B5
  1180AA64  3017              ||      ADD     .L1X   8, B6, A3
  1180AA66  453D                      STDW    .D2    B5:B4, *B6++(10h)
  1180AA68  44570C02          ||      STDW    .D1    A5:A4, *A3++(10h)
  1180AA6C  671C                      SPKERNEL        1,0
  1180AA6E  2706                      MVK     .L2    0, B4
  1180AA70  3EDC0302                  STB     .D2    B4, *B14(3DCh)  ; XREF OUT: 0x1182D8E4:byte_1182D8E4
loc_1180AA74:
  ; XREF IN: 0x1180AA14(Code_Near_Jump)
  1180AA74  D80FAC01                  MV      .L1    A11, A3
  1180AA78  A06E2800                  CMPLTSP .S1    A3, A10, A0
  1180AA7C  0B0064E1          .fphead n, l, DW/NDW, W, nobr, nosat, 0001011b
  1180AA80  58A300C2            [A0]  MVK     .L1    0, A4
  1180AA84  88FF13C2            [A0]  SET     .S1    A4, 31, 31, A4
  1180AA88  F86D90C1            [A0]  XOR     .L1    A3, A4, A3
  1180AA8C  6EF60002                  LDW     .D2    *B14(3D8h), B4  ; XREF OUT: 0x1182D8E0:dword_1182D8E0
  1180AA90  2A64C802                  MVK     .S2    0FFFF90C8h, B5
  1180AA94  EAC08802                  MVKH    .S2    11810000h, B5  ; XREF OUT: 0x118190C8:unk_118190C8
  1180AA98  6E2C                      NOP            2
  1180AA9A  B584                      STW     .D2    A3, *B5[B4]
  1180AA9C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180AAA0  5A201002                  ADD     .L2    1, B4, B4
  1180AAA4  0A391302                  EXTU    .S2    B4, 25, 25, B4
  1180AAA8  7EF60002                  STW     .D2    B4, *B14(3D8h)  ; XREF OUT: 0x1182D8E0:dword_1182D8E0
  1180AAAC  A1062807                  MV      .S1    A10, A14
  1180AAB0  C6B2              ||      MV      .L1X   B5, A5
  1180AAB2  1306                      MVK     .S2    128, B4
  1180AAB4  41CE                      ADD     .L2    -2, B4, B4
  1180AAB6  E70C                      SPLOOPD        2
  1180AAB8  6FDA              ||      MVC     .S2    B4, ILC
  1180AABA  BC0C                      LDW     .D1    *A5++(4), A3
  1180AABC  000800EE          .fphead n, l, W, BU, nobr, nosat, 1110000b
  1180AAC0  6E4C                      NOP            3
  1180AAC2  672C                      SPMASK         1
  1180AAC4  D80F3802          ||      MV      .L1    A14, A4
  1180AAC8  A08E0C00                  CMPLTSP .S1    A4, A3, A0
  1180AACC  01404304                  SPKERNEL        2,1
  1180AAD0  D80F0CC2          ||[A0]  MV      .L1    A3, A4
  1180AAD4  D80F1007                  MV      .L1    A4, A14
  1180AAD8  006EAD01                  MPYSP   .M1    A11, A11, A3
  1180AADC  020020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  1180AAE0  58A30002                  MVK     .L1    0, A4
  1180AAE4  885D1302                  SET     .S1    A4, 26, 29, A4
  1180AAE8  6EF80002                  LDW     .D2    *B14(3E0h), B4  ; XREF OUT: 0x1182D8E8:dword_1182D8E8
  1180AAEC  008E8C01                  MPYSP   .M1    A4, A3, A3
  1180AAF0  2A64C902                  MVK     .S2    0FFFF92C8h, B5
  1180AAF4  EAC08802                  MVKH    .S2    11810000h, B5  ; XREF OUT: 0x118192C8:unk_118192C8
  1180AAF8  6E0C                      NOP
  1180AAFA  B584                      STW     .D2    A3, *B5[B4]
  1180AAFC  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180AB00  6126                      ADD     .L2    1, B4, B6
  1180AB02  23C7                      SHR     .S2    B6, 6, B6
  1180AB04  433F                      SHRU    .S2    B6, 19h, B6
  1180AB06  6183                      ADD     .L2    B4, B6, B6
  1180AB08  5A201803                  ADD     .L2    1, B6, B6
  1180AB0C  CA061803                  CLR     .S2    B6, 0, 6, B6
  1180AB10  418B                      SUB     .L2    B4, B6, B4
  1180AB12  4126                      ADD     .L2    1, B4, B4
  1180AB14  7EF80002                  STW     .D2    B4, *B14(3E0h)  ; XREF OUT: 0x1182D8E8:dword_1182D8E8
  1180AB18  6EF90003                  LDW     .D2    *B14(3E4h), B6  ; XREF OUT: 0x1182D8EC:dword_1182D8EC
  1180AB1C  000060E2          .fphead n, l, W, BU, nobr, nosat, 0010011b
  1180AB20  CD94                      LDW     .D2    *B5[B4], B4
  1180AB22  6E4C                      NOP            3
  1180AB24  1AD28C02                  ADDSP   .L2X   B6, A3, B5
  1180AB28  00400000                  NOP            3
  1180AB2C  3AA21002                  SUBSP   .L2    B5, B4, B4
  1180AB30  00400000                  NOP            3
  1180AB34  7EF90002                  STW     .D2    B4, *B14(3E4h)  ; XREF OUT: 0x1182D8EC:dword_1182D8EC
  1180AB38  13181610                  CALLP   .S2    sub_11815BE0, B3  ; XREF OUT: 0x11815BE0:sub_11815BE0
  1180AB3C  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  1180AB40  D81F1002          ||      MV      .L1X   B4, A4
  1180AB44  287A8201                  MVK     .S1    4F4h, A3
  1180AB48  E8DA9F01                  MVKH    .S1    3FB50000h, A3
  1180AB4C  006E9001                  MPYSP   .M1    A3, A4, A3
  1180AB50  64023C02                  LDW     .D1    *A15, A4
  1180AB54  9212                      MVK     .S1    16, A5
  1180AB56  6E2C                      NOP            2
  1180AB58  606EB80F                  CMPGTSP .S1    A3, A14, A31
  1180AB5C  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  1180AB60  08181102                  EXTU    .S1    A4, 8, 24, A4
  1180AB64  788A1402                  CMPEQ   .L1    A4, A5, A4
  1180AB68  D82D9002                  XOR     .L1    1, A4, A5
  1180AB6C  78AF7C00                  AND     .L1    A5, A31, A0
  1180AB70  D80F0CC7            [A0]  MV      .L1    A3, A14
  1180AB74  AA476102                  MVK     .S2    0FFFFC28Fh, B4
  1180AB78  EAFA1D02                  MVKH    .S2    3BF50000h, B4
  1180AB7C  00000000                  NOP
  1180AB80  60DE1100                  CMPGTSP .S1X   A14, B4, A0
  1180AB84  21A115D0            [!A0] BNOP    .S1    loc_1180ABAA, 5  ; XREF OUT: 0x1180ABAA:loc_1180ABAA
  1180AB88  DA1F2CD5          ||[!A0] MV      .L2X   A11, B10
  1180AB8C  104C1600                  B       .S1    sub_11815DE0  ; XREF OUT: 0x11815DE0:sub_11815DE0
  1180AB90  62618601                  ADDKPC  .S2    loc_1180AB98, B3, 3  ; XREF OUT: 0x1180AB98:loc_1180AB98
  1180AB94  4692                      MV      .L1X   B4, A4
  1180AB96  0797              ||      MV      .L2X   A14, B4
loc_1180AB98:
  ; XREF IN: 0x1180AB90(Code_Near_Jump)
  1180AB98  DA1F1002                  MV      .L2X   A4, B4
  1180AB9C  000400E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  1180ABA0  7EFA0002                  STW     .D2    B4, *B14(3E8h)  ; XREF OUT: 0x1182D8F0:dword_1182D8F0
  1180ABA4  029E2C05                  MPYSP   .M2X   B4, A11, B10
  1180ABA8  6E4C                      NOP            3
loc_1180ABAA:
  ; XREF IN: 0x1180AB84(Code_Near_Jump)
  1180ABAA  8AA2                      BNOP    .S1    loc_1180ABB4, 5  ; XREF OUT: 0x1180ABB4:loc_1180ABB4
  1180ABAC  7E1B0105          ||      STW     .D2    B10, *B14(46Ch)  ; XREF OUT: 0x1182D974:dword_1182D974
loc_1180ABB0:
  ; XREF IN: 0x1180AA08(Code_Near_Jump)
  1180ABB0  7C1B0102                  STW     .D2    A4, *B14(46Ch)  ; XREF OUT: 0x1182D974:dword_1182D974
loc_1180ABB4:
  ; XREF IN: 0x1180ABAA(Code_Near_Jump)
  1180ABB4  7EE78005                  STW     .D2    B11, *B14(39Ch)  ; XREF OUT: 0x1182D8A4:dword_1182D8A4
  1180ABB8  E482BE05                  LDW     .D2    *B15(50h), A11
  1180ABBC  208090E0          .fphead p, l, W, BU, br, nosat, 0000100b
  1180ABC0  66022C03                  LDW     .D1    *A11, B6
  1180ABC4  6E6C                      NOP            4
  1180ABC6  038B                      EXTU    .S2    B6, 12, 31, B0
  1180ABC8  20A17430            [!B0] BNOP    .S1    loc_1180ACA8, 5  ; XREF OUT: 0x1180ACA8:loc_1180ACA8
  1180ABCC  6EED0002                  LDW     .D2    *B14(3B4h), B4  ; XREF OUT: 0x1182D8BC:dword_1182D8BC
  1180ABD0  2A2C8002                  MVK     .S2    58h, B5
  1180ABD4  6CEC0002                  LDW     .D2    *B14(3B0h), A4  ; XREF OUT: 0x1182D8B8:dword_1182D8B8
  1180ABD8  6E2C                      NOP            2
  1180ABDA  E986                      CMPEQ   .L2    B4, B5, B0
  1180ABDC  002040E8          .fphead n, l, W, BU, nobr, nosat, 1000010b
  1180ABE0  A2211002          ||      ADD     .S2    1, B4, B4
  1180ABE4  21A10A30            [!B0] BNOP    .S1    loc_1180AC08, 5  ; XREF OUT: 0x1180AC08:loc_1180AC08
  1180ABE8  7EED0032          ||[!B0] STW     .D2    B4, *B14(3B4h)  ; XREF OUT: 0x1182D8BC:dword_1182D8BC
  1180ABEC  10B01500                  B       .S1    sub_11815960  ; XREF OUT: 0x11815960:sub_11815960
  1180ABF0  AA0B0002                  MVK     .S2    17h, B4
  1180ABF4  62418701                  ADDKPC  .S2    loc_1180ABFC, B3, 2  ; XREF OUT: 0x1180ABFC:loc_1180ABFC
  1180ABF8  58201002                  ADD     .L1    1, A4, A4
loc_1180ABFC:
  ; XREF IN: 0x1180ABF4(Code_Near_Jump)
  1180ABFC  7CEC0002                  STW     .D2    A4, *B14(3B0h)  ; XREF OUT: 0x1182D8B8:dword_1182D8B8
  1180AC00  5AA30002                  MVK     .L2    0, B4
  1180AC04  7EED0002                  STW     .D2    B4, *B14(3B4h)  ; XREF OUT: 0x1182D8BC:dword_1182D8BC
loc_1180AC08:
  ; XREF IN: 0x1180ABE4(Code_Near_Jump)
  1180AC08  6EEB0002                  LDW     .D2    *B14(3ACh), B4  ; XREF OUT: 0x1182D8B4:dword_1182D8B4
  1180AC0C  A625                      MVK     .L1    1, A3
  1180AC0E  E285                      SHL     .S1    A3, A4, A3
  1180AC10  6E2C                      NOP            2
  1180AC12  0876                      AND     .L1X   A3, B4, A0
  1180AC14  A82454D2            [!A0] MVK     .S1    0FFFFA849h, A4
  1180AC18  E8275DD2            [!A0] MVKH    .S1    0BA4F0000h, A4
  1180AC1C  000000E3          .fphead n, l, W, BU, nobr, nosat, 0011000b
  1180AC20  AA2454C2            [A0]  MVK     .S2    0FFFFA849h, B4
  1180AC24  EA271DC2            [A0]  MVKH    .S2    3A4F0000h, B4
  1180AC28  00000000                  NOP
  1180AC2C  D81F10C2            [A0]  MV      .L1X   B4, A4
  1180AC30  6E008102                  LDW     .D2    *B14(400h), B5  ; XREF OUT: 0x1182D908:dword_1182D908
  1180AC34  3AB21002                  SUBSP   .L2X   B5, A4, B4
  1180AC38  FA040008                  SUB     .L2    B0, B0, B17:B16
  1180AC3C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180AC40  00200000                  NOP            2
  1180AC44  A2001004                  SPDP    .S2    B4, B9:B8
  1180AC48  00000000                  NOP
  1180AC4C  A20A4100                  CMPLTDP .S2    B9:B8, B17:B16, B0
  1180AC50  58A38001                  MVK     .L1    0, A3
  1180AC54  88FF8F21            [B0]  SET     .S1    A3, 31, 31, A3
  1180AC58  00000000                  NOP
  1180AC5C  FA9D0C22            [B0]  XOR     .L2X   B4, A3, B4
  1180AC60  AA0B9B03                  MVK     .S2    3617h, B7
  1180AC64  6A0C9C03                  MVKH    .S2    38180000h, B7
  1180AC68  6E0C                      NOP
  1180AC6A  C673                      MV      .L1X   B7, A3
  1180AC6C  A07E9000                  CMPLTSP .S1X   A3, B4, A1
  1180AC70  DA1F9092            [!A1] MV      .L2X   A4, B5
  1180AC74  7E008192            [!A1] STW     .D2    B5, *B14(400h)  ; XREF OUT: 0x1182D908:dword_1182D908
  1180AC78  609E1480            [A1]  CMPGTSP .S1X   A4, B5, A0
  1180AC7C  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  1180AC80  58A30490            [!A1] MVK     .L1    1, A0
  1180AC84  3AB28CD2            [!A0] SUBSP   .L2X   B5, A3, B5
  1180AC88  00400000                  NOP            3
  1180AC8C  7F0081D2            [!A0] STW     .D2    B5, *B14(400h)  ; XREF OUT: 0x1182D908:dword_1182D908
  1180AC90  58A30090          ||[!A1] MVK     .L1    0, A0
  1180AC94  1AB28CC2            [A0]  ADDSP   .L2X   B5, A3, B5
  1180AC98  00400000                  NOP            3
  1180AC9C  7E0081C2            [A0]  STW     .D2    B5, *B14(400h)  ; XREF OUT: 0x1182D908:dword_1182D908
  1180ACA0  4AA0                      BNOP    .S1    loc_1180ACA2, 5  ; XREF OUT: 0x1180ACA2:loc_1180ACA2
loc_1180ACA2:
  ; XREF IN: 0x1180ACA0(Code_Near_Jump)
  1180ACA2  8AA1                      BNOP    .S1    loc_1180ACAC, 5  ; XREF OUT: 0x1180ACAC:loc_1180ACAC
  1180ACA4  1AB22805          ||      ADDSP   .L2X   B5, A10, B10
loc_1180ACA8:
  ; XREF IN: 0x1180ABC8(Code_Near_Jump)
  1180ACA8  DA1F2805                  MV      .L2X   A10, B10
loc_1180ACAC:
  ; XREF IN: 0x1180ACA2(Code_Near_Jump)
  1180ACAC  5A2F1800                  AND     .L2    1, B6, B0
  1180ACB0  20A15430            [!B0] BNOP    .S1    loc_1180AD48, 5  ; XREF OUT: 0x1180AD48:loc_1180AD48
  1180ACB4  6E010102                  LDW     .D2    *B14(404h), B4  ; XREF OUT: 0x1182D90C:dword_1182D90C
  1180ACB8  A8ED8701                  MVK     .S1    0FDBh, A3
  1180ACBC  028020E0          .fphead n, l, W, BU, br, nosat, 0000001b
  1180ACC0  E824A001                  MVKH    .S1    40490000h, A3
  1180ACC4  90B61400                  B       .S1    sub_11815274  ; XREF OUT: 0x11815274:sub_11815274
  1180ACC8  62018501                  ADDKPC  .S2    loc_1180ACD4, B3, 0  ; XREF OUT: 0x1180ACD4:loc_1180ACD4
  1180ACCC  007E1002                  MPYSP   .M1X   A3, B4, A4
  1180ACD0  00400000                  NOP            3
loc_1180ACD4:
  ; XREF IN: 0x1180ACC8(Code_Near_Jump)
  1180ACD4  6EF10002                  LDW     .D2    *B14(3C4h), B4  ; XREF OUT: 0x1182D8CC:dword_1182D8CC
  1180ACD8  6E6C                      NOP            4
  1180ACDA  4126                      ADD     .L2    1, B4, B4
  1180ACDC  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180ACE0  7EF10002                  STW     .D2    B4, *B14(3C4h)  ; XREF OUT: 0x1182D8CC:dword_1182D8CC
  1180ACE4  6E010102                  LDW     .D2    *B14(404h), B4  ; XREF OUT: 0x1182D90C:dword_1182D90C
  1180ACE8  2A03F803                  MVK     .S2    0FFFFF006h, B7
  1180ACEC  AA635D03                  MVK     .S2    0FFFFBAC7h, B6
  1180ACF0  6ACB9F03                  MVKH    .S2    3F960000h, B7
  1180ACF4  6ADC4603                  MVKH    .S2    8DB80000h, B6
  1180ACF8  A2001002                  SPDP    .S2    B4, B5:B4
  1180ACFC  00800000                  NOP            5
  1180AD00  1AC31002                  ADDDP   .L2    B7:B6, B5:B4, B5:B4
  1180AD04  00A00000                  NOP            6
  1180AD08  3A811402                  DPSP    .L2    B5:B4, B4
  1180AD0C  00400000                  NOP            3
  1180AD10  628E2C00                  CMPGTSP .S2    B4, B11, B0
  1180AD14  7E010132            [!B0] STW     .D2    B4, *B14(404h)  ; XREF OUT: 0x1182D90C:dword_1182D90C
  1180AD18  58A38021            [B0]  MVK     .L1    0, A3
  1180AD1C  88DE8F21            [B0]  SET     .S1    A3, 30, 30, A3
  1180AD20  00000000                  NOP
  1180AD24  3A920C22            [B0]  SUBSP   .L2X   B4, A3, B4
  1180AD28  00400000                  NOP            3
  1180AD2C  7E010122            [B0]  STW     .D2    B4, *B14(404h)  ; XREF OUT: 0x1182D90C:dword_1182D90C
  1180AD30  A824D401                  MVK     .S1    0FFFFA849h, A3
  1180AD34  E8279D01                  MVKH    .S1    3A4F0000h, A3
  1180AD38  008E8C01                  MPYSP   .M1    A4, A3, A3
  1180AD3C  66022C03                  LDW     .D1    *A11, B6
  1180AD40  00400000                  NOP            3
  1180AD44  1A520D05                  ADDSP   .L2X   B10, A3, B10
loc_1180AD48:
  ; XREF IN: 0x1180ACB0(Code_Near_Jump)
  1180AD48  0A7F1900                  EXTU    .S2    B6, 11, 31, B0
  1180AD4C  20A12330            [!B0] BNOP    .S1    loc_1180ADCC, 5  ; XREF OUT: 0x1180ADCC:loc_1180ADCC
  1180AD50  6E020102                  LDW     .D2    *B14(408h), B4  ; XREF OUT: 0x1182D910:dword_1182D910
  1180AD54  A8ED8701                  MVK     .S1    0FDBh, A3
  1180AD58  E824A001                  MVKH    .S1    40490000h, A3
  1180AD5C  90A61400                  B       .S1    sub_11815274  ; XREF OUT: 0x11815274:sub_11815274
  1180AD60  62018301                  ADDKPC  .S2    loc_1180AD6C, B3, 0  ; XREF OUT: 0x1180AD6C:loc_1180AD6C
  1180AD64  007E1002                  MPYSP   .M1X   A3, B4, A4
  1180AD68  00400000                  NOP            3
loc_1180AD6C:
  ; XREF IN: 0x1180AD60(Code_Near_Jump)
  1180AD6C  6E020102                  LDW     .D2    *B14(408h), B4  ; XREF OUT: 0x1182D910:dword_1182D910
  1180AD70  6EF38002                  LDW     .D2    *B14(3CCh), B5  ; XREF OUT: 0x1182D8D4:dword_1182D8D4
  1180AD74  00600000                  NOP            4
  1180AD78  1AA21002                  ADDSP   .L2    B5, B4, B4
  1180AD7C  00400000                  NOP            3
  1180AD80  628E2C00                  CMPGTSP .S2    B4, B11, B0
  1180AD84  7E020132            [!B0] STW     .D2    B4, *B14(408h)  ; XREF OUT: 0x1182D910:dword_1182D910
  1180AD88  58A38021            [B0]  MVK     .L1    0, A3
  1180AD8C  88DE8F21            [B0]  SET     .S1    A3, 30, 30, A3
  1180AD90  B8928C21            [B0]  SUBSP   .L1X   B4, A3, A3
  1180AD94  00400000                  NOP            3
  1180AD98  7C028121            [B0]  STW     .D2    A3, *B14(408h)  ; XREF OUT: 0x1182D910:dword_1182D910
  1180AD9C  6402BC01                  LDW     .D1    *A15, A3
  1180ADA0  00600000                  NOP            4
  1180ADA4  08188D01                  EXTU    .S1    A3, 8, 24, A3
  1180ADA8  586A0D00                  CMPEQ   .L1    11, A3, A0
  1180ADAC  AA8E2DD2            [!A0] MVK     .S2    5B1Dh, B4
  1180ADB0  EA271DD2            [!A0] MVKH    .S2    3A4F0000h, B4
  1180ADB4  029E10D2            [!A0] MPYSP   .M2X   B4, A4, B4
  1180ADB8  2A1713C2            [A0]  MVK     .S2    262Eh, B4
  1180ADBC  EA481DC2            [A0]  MVKH    .S2    3A910000h, B4
  1180ADC0  029E10C2            [A0]  MPYSP   .M2X   B4, A4, B4
  1180ADC4  00400000                  NOP            3
  1180ADC8  1A822805                  ADDSP   .L2    B4, B10, B10
loc_1180ADCC:
  ; XREF IN: 0x1180AD4C(Code_Near_Jump)
  1180ADCC  6E1B0102                  LDW     .D2    *B14(46Ch), B4  ; XREF OUT: 0x1182D974:dword_1182D974
  1180ADD0  1A429102                  ADDSP   .L2    B10, B4, B5
  1180ADD4  00400000                  NOP            3
  1180ADD8  7E1B8102                  STW     .D2    B5, *B14(46Ch)  ; XREF OUT: 0x1182D974:dword_1182D974
  1180ADDC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180ADE0  2BCD4C02                  MVK     .S2    0FFFF999Ah, B4
  1180ADE4  9049EB0F          ||      B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180ADE8  EA0C2002                  MVKH    .S2    40190000h, B4
  1180ADEC  028E1402                  MPYSP   .M2    B4, B5, B4
  1180ADF0  28F84A02                  MVK     .S1    0FFFF95F0h, A4
  1180ADF4  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118195F0:unk_118195F0
  1180ADF8  62018701                  ADDKPC  .S2    loc_1180ADFC, B3, 0  ; XREF OUT: 0x1180ADFC:loc_1180ADFC
loc_1180ADFC:
  ; XREF IN: 0x1180ADF8(Code_Near_Jump)
  1180ADFC  2860CB01                  MVK     .S1    0FFFF96C0h, A3
  1180AE00  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x118196C0:unk_118196C0
  1180AE04  59808C08                  ADD     .L1    4, A3, A17
  1180AE08  74020C02          ||      STW     .D1    A4, *A3
  1180AE0C  9045EB0F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180AE10  28F84A02                  MVK     .S1    0FFFF95F0h, A4
  1180AE14  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118195F0:unk_118195F0
  1180AE18  0795                      MV      .L2X   A10, B4
  1180AE1A  A764                      MVK     .L2    3, B1
  1180AE1C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
loc_1180AE20:
  ; XREF IN: 0x1180AE2C(Code_Near_Jump)
  1180AE20  62018101                  ADDKPC  .S2    loc_1180AE24, B3, 0  ; XREF OUT: 0x1180AE24:loc_1180AE24
loc_1180AE24:
  ; XREF IN: 0x1180AE20(Code_Near_Jump)
  1180AE24  74364402                  STW     .D1    A4, *A17++(4)
  1180AE28  5AE08700                  SUB     .L2    B1, 1, B1
  1180AE2C  10000040            [B1]  B       .S1    loc_1180AE20  ; XREF OUT: 0x1180AE20:loc_1180AE20
  1180AE30  9041EB4F            [B1]  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180AE34  DA1F2842            [B1]  MV      .L2X   A10, B4
  1180AE38  28F84A42            [B1]  MVK     .S1    0FFFF95F0h, A4
  1180AE3C  E8C00842            [B1]  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118195F0:unk_118195F0
  1180AE40  00000000                  NOP
loc_1180AE44:
  ; XREF IN: 0x1180A014(Code_Near_Jump), 0x1180A050(Code_Near_Jump), 0x1180A068(Code_Near_Jump), 0x1180A06C(Code_Near_Jump), 0x1180A7EC(Code_Near_Jump)
  1180AE44  6402B001                  LDW     .D1    *A12, A3
  1180AE48  6E6A8002                  LDW     .D2    *B14(1A8h), B5  ; XREF OUT: 0x1182D6B0:off_1182D6B0
  1180AE4C  6E4C                      NOP            3
  1180AE4E  8209                      EXTU    .S1    A3, 8, 31, A0
  1180AE50  20A16EC1            [A0]  BNOP    .S1    loc_1180B11C, 5  ; XREF OUT: 0x1180B11C:loc_1180B11C
  1180AE54  0685                      MV      .L1    A10, A4
  1180AE56  5DCE              ||      LDW     .D2    *-B15(48h), A9
  1180AE58  5AA30402                  MVK     .L2    1, B4
  1180AE5C  000400E5          .fphead n, l, W, BU, nobr, nosat, 0101000b
  1180AE60  28420103                  MVK     .S1    284h, A6
  1180AE64  E462BE01                  LDW     .D2    *B15(4Ch), A3
  1180AE68  3E4D0402                  STB     .D2    B4, *B14(44Dh)  ; XREF OUT: 0x1182D955:byte_1182D955
  1180AE6C  F0C2                      ADD     .L1    A6, A5, A7
  1180AE6E  0EA5              ||      MV      .S1    A10, A5
  1180AE70  16C5              ||      MV      .D1    A10, A6
  1180AE72  2706                      MVK     .L2    0, B4
  1180AE74  6FDA                      MVC     .S2    B4, ILC
  1180AE76  670C                      SPLOOPD        1
  1180AE78  74378C02                  STNDW   .D1    A5:A4, *A3++(8)
  1180AE7C  C00000E7          .fphead n, l, W, BU, nobr, nosat, 0111000b
  1180AE80  671C                      SPKERNEL        1,0
  1180AE82  5DDE                      LDW     .D2    *-B15(48h), A9
  1180AE84  2A400102                  MVK     .S2    280h, B4
  1180AE88  C663                      MV      .L1    A7, A3
  1180AE8A  6E2C                      NOP            2
  1180AE8C  7A801402                  ADD     .L2    B4, B5, B4
  1180AE90  F4021005                  STW     .D2    A10, *B4
  1180AE94  2706                      MVK     .L2    0, B4
  1180AE96  6FDA                      MVC     .S2    B4, ILC
  1180AE98  670C                      SPLOOPD        1
  1180AE9A  4683              ||      MV      .L1    A6, A4
  1180AE9C  0010A0EC          .fphead n, l, W, BU, nobr, nosat, 1100101b
  1180AEA0  74360C02                  STW     .D1    A4, *A3++(4)
  1180AEA4  00400308                  SPKERNEL        1,0
  1180AEA8  C0FDB402                  SUBAW   .D1    A13, 7, A5
  1180AEAC  BC00                      LDW     .D1    *A5, A3
  1180AEAE  E279                      EXTU    .S1    A3, 24, 24, A3
  1180AEB0  1EEC0302                  LDBU    .D2    *B14(3ECh), B4  ; XREF OUT: 0x1182D8F4:byte_1182D8F4
  1180AEB4  7A9A0C00                  CMPEQ   .L2X   B4, A3, B0
  1180AEB8  38090C32            [!B0] INTSPU  .L1    A3, A4
  1180AEBC  000010E1          .fphead p, l, W, BU, nobr, nosat, 0001000b
  1180AEC0  5AA30032            [!B0] MVK     .L2    0, B4
  1180AEC4  6AC01D32            [!B0] MVKH    .S2    3B800000h, B4
  1180AEC8  00200000                  NOP            2
  1180AECC  029E1032            [!B0] MPYSP   .M2X   B4, A4, B4
  1180AED0  58A30032            [!B0] MVK     .L1    0, A4
  1180AED4  88DD1232            [!B0] SET     .S1    A4, 22, 29, A4
  1180AED8  00000000                  NOP
  1180AEDC  028E1032            [!B0] MPYSP   .M2    B4, B4, B4
  1180AEE0  00400000                  NOP            3
  1180AEE4  029E1032            [!B0] MPYSP   .M2X   B4, A4, B4
  1180AEE8  00400000                  NOP            3
  1180AEEC  7EE90032            [!B0] STW     .D2    B4, *B14(3A4h)  ; XREF OUT: 0x1182D8AC:dword_1182D8AC
  1180AEF0  3CEC8331            [!B0] STB     .D2    A3, *B14(3ECh)  ; XREF OUT: 0x1182D8F4:byte_1182D8F4
  1180AEF4  2A080002                  MVK     .S2    10h, B4
  1180AEF8  FAB21002                  SUB     .L2X   A5, B4, B4
  1180AEFC  E6021002                  LDW     .D2    *B4, B4
  1180AF00  00600000                  NOP            4
  1180AF04  0A181104                  EXTU    .S2    B4, 8, 24, B8
  1180AF08  5A4A2100                  CMPEQ   .L2    10, B8, B0
  1180AF0C  A877F73A            [!B0] MVK     .S1    0FFFFEEEFh, A21
  1180AF10  68F79C3A            [!B0] MVKH    .S1    39EE0000h, A21
  1180AF14  00000000                  NOP
  1180AF18  DA1F5432            [!B0] MV      .L2X   A21, B4
  1180AF1C  7EFD0032            [!B0] STW     .D2    B4, *B14(3F4h)  ; XREF OUT: 0x1182D8FC:dword_1182D8FC
  1180AF20  2A073A22            [B0]  MVK     .S2    740Eh, B4
  1180AF24  6AAD1C22            [B0]  MVKH    .S2    395A0000h, B4
  1180AF28  7EFD0022            [B0]  STW     .D2    B4, *B14(3F4h)  ; XREF OUT: 0x1182D8FC:dword_1182D8FC
  1180AF2C  D81F902A            [B0]  MV      .L1X   B4, A21
  1180AF30  5AA30002                  MVK     .L2    0, B4
  1180AF34  8AFD1202                  SET     .S2    B4, 23, 29, B4
  1180AF38  6E0C                      NOP
  1180AF3A  463A                      MV      .L1X   B4, A17
  1180AF3C  002000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180AF40  3A925403          ||      SUBSP   .L2X   B4, A21, B6
  1180AF44  28ACFF09                  MVK     .S1    0FFFFFF58h, A19
  1180AF48  5B4AA002                  CMPEQ   .L2    2, B8, B5
  1180AF4C  2B904B02          ||      MVK     .S2    0FFFF9720h, B4
  1180AF50  E8BFDF09          ||      MVKH    .S1    0BF7F0000h, A19
  1180AF54  EBC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11819720:unk_11819720
  1180AF58  597AA001          ||      CMPEQ   .L1X   3, B8, A3
  1180AF5C  287C4B02          ||      MVK     .S1    0FFFF96F8h, A4
  1180AF60  F97F1401                  OR      .L1X   A3, B5, A2
  1180AF64  6FFE8003          ||      LDW     .D2    *B14(3F8h), B7  ; XREF OUT: 0x1182D900:dword_1182D900
  1180AF68  B20D              ||      MVK     .S1    168, A3
  1180AF6A  561A                      MV      .D1X   B4, A16
  1180AF6C  F9200E09          ||      SUB     .L1    A17, A3, A18
  1180AF70  E9C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118196F8:unk_118196F8
  1180AF74  6DFC000A          ||      LDW     .D2    *B14(3F0h), A20  ; XREF OUT: 0x1182D8F8:dword_1182D8F8
  1180AF78  5AA39000          ||      MVK     .L2    4, B1
  1180AF7C  200080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
loc_1180AF80:
  ; XREF IN: 0x1180B10C(Code_Near_Jump)
  1180AF80  64331004                  LDDW    .D1    *++A4(8), A9:A8
  1180AF84  20A129A0            [A2]  BNOP    .S1    loc_1180B024, 5  ; XREF OUT: 0x1180B024:loc_1180B024
  1180AF88  7A0A1D00                  CMPEQ   .L2    B8, B7, B0
  1180AF8C  D80F283A            [!B0] MV      .L1    A10, A20
  1180AF90  DA0FA003                  MV      .L2    B8, B7
  1180AF94  7EFE8003                  STW     .D2    B7, *B14(3F8h)  ; XREF OUT: 0x1182D900:dword_1182D900
  1180AF98  2800B001                  MVK     .S1    6000h, A3
  1180AF9C  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816000:unk_11816000
  1180AFA0  64028C01                  LDW     .D1    *A3, A3
  1180AFA4  A83CB002                  MVK     .S1    6079h, A5
  1180AFA8  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x11816079:unk_11816079
  1180AFAC  1402140C                  LDBU    .D1    *A5, A24
  1180AFB0  00000000                  NOP
  1180AFB4  087F8F00                  EXTU    .S1    A3, 27, 31, A1
  1180AFB8  ABAAAA92            [!A1] MVK     .S2    5555h, B5
  1180AFBC  A0005093          ||[!A1] SPDP    .S1    A20, A7:A6
  1180AFC0  AAAA2A92            [!A1] MVK     .S2    5555h, B4
  1180AFC4  EABA9F92            [!A1] MVKH    .S2    3F750000h, B5
  1180AFC8  EAAA2A92            [!A1] MVKH    .S2    55550000h, B4
  1180AFCC  00000000                  NOP
  1180AFD0  38D31093            [!A1] SUBDP   .L1X   A7:A6, B5:B4, A7:A6
  1180AFD4  00A00000                  NOP            6
  1180AFD8  38C11C9B            [!A1] DPSP    .L1    A7:A6, A22
  1180AFDC  00400000                  NOP            3
  1180AFE0  60CE2A90            [!A1] CMPGTSP .S1    A22, A10, A0
  1180AFE4  58A30080            [A1]  MVK     .L1    0, A0
  1180AFE8  88FFE0C1            [A0]  SET     .S1    A24, 7, 31, A3
  1180AFEC  340294C1            [A0]  STB     .D1    A3, *A5
  1180AFF0  D80F58CA            [A0]  MV      .L1    A22, A20
  1180AFF4  58A30480            [A1]  MVK     .L1    1, A0
  1180AFF8  0939E3D1            [!A0] EXTU    .S1    A24, 25, 25, A3
  1180AFFC  DA1F14D2          ||[!A0] MV      .L2X   A5, B4
  1180B000  B40290D1            [!A0] STB     .D2    A3, *B4
  1180B004  D80F28DA            [!A0] MV      .L1    A10, A20
  1180B008  20A10A90            [!A1] BNOP    .S1    loc_1180B028, 5  ; XREF OUT: 0x1180B028:loc_1180B028
  1180B00C  62DE5000                  CMPGTSP .S2X   B6, A20, B0
  1180B010  D90F443A            [!B0] MV      .L1    A17, A20
  1180B014  18AE522A          ||[B0]  ADDSP   .S1    A21, A20, A20
  1180B018  88FFE001                  SET     .S1    A24, 7, 31, A3
  1180B01C  34029401                  STB     .D1    A3, *A5
  1180B020  22A10200                  BNOP    .S2    loc_1180B028, 5  ; XREF OUT: 0x1180B028:loc_1180B028
loc_1180B024:
  ; XREF IN: 0x1180AF84(Code_Near_Jump)
  1180B024  D80F440A                  MV      .L1    A17, A20
loc_1180B028:
  ; XREF IN: 0x1180B008(Code_Near_Jump), 0x1180B020(Code_Near_Jump)
  1180B028  008EA201                  MPYSP   .M1    A20, A8, A3
  1180B02C  00400000                  NOP            3
  1180B030  606E4800                  CMPGTSP .S1    A3, A18, A0
  1180B034  D80FC8C1            [A0]  MV      .L1    A18, A3
  1180B038  A06E4C00                  CMPLTSP .S1    A3, A19, A0
  1180B03C  D80FCCC1            [A0]  MV      .L1    A19, A3
  1180B040  7402C001                  STW     .D1    A3, *A16
  1180B044  20A129A0            [A2]  BNOP    .S1    loc_1180B0E4, 5  ; XREF OUT: 0x1180B0E4:loc_1180B0E4
  1180B048  7A0A1D00                  CMPEQ   .L2    B8, B7, B0
  1180B04C  D80F283A            [!B0] MV      .L1    A10, A20
  1180B050  DA0FA003                  MV      .L2    B8, B7
  1180B054  7EFE8003                  STW     .D2    B7, *B14(3F8h)  ; XREF OUT: 0x1182D900:dword_1182D900
  1180B058  2800B001                  MVK     .S1    6000h, A3
  1180B05C  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816000:unk_11816000
  1180B060  64028C01                  LDW     .D1    *A3, A3
  1180B064  A83CB002                  MVK     .S1    6079h, A5
  1180B068  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x11816079:unk_11816079
  1180B06C  14021404                  LDBU    .D1    *A5, A8
  1180B070  00000000                  NOP
  1180B074  087F8F00                  EXTU    .S1    A3, 27, 31, A1
  1180B078  ABAAAA92            [!A1] MVK     .S2    5555h, B5
  1180B07C  A0005093          ||[!A1] SPDP    .S1    A20, A7:A6
  1180B080  AAAA2A92            [!A1] MVK     .S2    5555h, B4
  1180B084  EABA9F92            [!A1] MVKH    .S2    3F750000h, B5
  1180B088  EAAA2A92            [!A1] MVKH    .S2    55550000h, B4
  1180B08C  00000000                  NOP
  1180B090  38D31093            [!A1] SUBDP   .L1X   A7:A6, B5:B4, A7:A6
  1180B094  00A00000                  NOP            6
  1180B098  38C19C9B            [!A1] DPSP    .L1    A7:A6, A23
  1180B09C  00400000                  NOP            3
  1180B0A0  60EE2A90            [!A1] CMPGTSP .S1    A23, A10, A0
  1180B0A4  58A30080            [A1]  MVK     .L1    0, A0
  1180B0A8  88FFA0C1            [A0]  SET     .S1    A8, 7, 31, A3
  1180B0AC  340294C1            [A0]  STB     .D1    A3, *A5
  1180B0B0  D80F5CCA            [A0]  MV      .L1    A23, A20
  1180B0B4  58A30480            [A1]  MVK     .L1    1, A0
  1180B0B8  0939A3D1            [!A0] EXTU    .S1    A8, 25, 25, A3
  1180B0BC  DA1F14D2          ||[!A0] MV      .L2X   A5, B4
  1180B0C0  B40290D1            [!A0] STB     .D2    A3, *B4
  1180B0C4  D80F28DA            [!A0] MV      .L1    A10, A20
  1180B0C8  20A10A90            [!A1] BNOP    .S1    loc_1180B0E8, 5  ; XREF OUT: 0x1180B0E8:loc_1180B0E8
  1180B0CC  62DE5000                  CMPGTSP .S2X   B6, A20, B0
  1180B0D0  D90F443A            [!B0] MV      .L1    A17, A20
  1180B0D4  18AE522A          ||[B0]  ADDSP   .S1    A21, A20, A20
  1180B0D8  88FFA001                  SET     .S1    A8, 7, 31, A3
  1180B0DC  34029401                  STB     .D1    A3, *A5
  1180B0E0  22A10200                  BNOP    .S2    loc_1180B0E8, 5  ; XREF OUT: 0x1180B0E8:loc_1180B0E8
loc_1180B0E4:
  ; XREF IN: 0x1180B044(Code_Near_Jump)
  1180B0E4  D80F440A                  MV      .L1    A17, A20
loc_1180B0E8:
  ; XREF IN: 0x1180B0C8(Code_Near_Jump), 0x1180B0E0(Code_Near_Jump)
  1180B0E8  008EA601                  MPYSP   .M1    A20, A9, A3
  1180B0EC  00400000                  NOP            3
  1180B0F0  606E4800                  CMPGTSP .S1    A3, A18, A0
  1180B0F4  D80FC8C1            [A0]  MV      .L1    A18, A3
  1180B0F8  A06E4C00                  CMPLTSP .S1    A3, A19, A0
  1180B0FC  D80FCCC1            [A0]  MV      .L1    A19, A3
  1180B100  7422C001                  STW     .D1    A3, *A16(4)
  1180B104  5BE08700                  SUB     .L2    B1, 1, B1
  1180B108  58004108          ||      ADD     .L1    8, A16, A16
  1180B10C  11D0FF4F            [B1]  B       .S1    loc_1180AF80  ; XREF OUT: 0x1180AF80:loc_1180AF80
  1180B110  7CFC005A          ||[!B1] STW     .D2    A20, *B14(3F0h)  ; XREF OUT: 0x1182D8F8:dword_1182D8F8
  1180B114  2081C350            [!B1] BNOP    .S1    loc_1180B40C, 4  ; XREF OUT: 0x1180B40C:loc_1180B40C
  1180B118  00000000                  NOP
loc_1180B11C:
  ; XREF IN: 0x1180AE50(Code_Near_Jump)
  1180B11C  28CC9601                  MVK     .S1    2D98h, A3
  1180B120  68C18801                  MVKH    .S1    11820000h, A3  ; XREF OUT: 0x11822D98:flt_11822D98
  1180B124  24238C02                  LDNDW   .D1    *A3(8), A5:A4
  1180B128  24038C03                  LDNDW   .D1    *A3, A7:A6
  1180B12C  FE0A0015                  ADDAW   .D2    B15, 0Ah, B10
  1180B130  00200000                  NOP            2
  1180B134  F423A802                  STNDW   .D2    A5:A4, *B10(8)
  1180B138  F403A803                  STNDW   .D2    A7:A6, *B10
  1180B13C  63031400                  B       .S2    B5
  1180B140  E4423E02          ||      LDW     .D2    *B15(48h), A4
  1180B144  2E4D0403                  LDB     .D2    *B14(44Dh), B6  ; XREF OUT: 0x1182D955:byte_1182D955
  1180B148  D81F2803                  MV      .L1X   B10, A6
  1180B14C  2A604B02                  MVK     .S2    0FFFF96C0h, B4
  1180B150  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118196C0:unk_118196C0
  1180B154  62018601                  ADDKPC  .S2    loc_1180B158, B3, 0  ; XREF OUT: 0x1180B158:loc_1180B158
loc_1180B158:
  ; XREF IN: 0x1180B154(Code_Near_Jump)
  1180B158  2820CB08                  MVK     .S1    0FFFF9640h, A17
  1180B15C  E9C08808                  MVKH    .S1    11810000h, A17  ; XREF OUT: 0x11819640:unk_11819640
  1180B160  D91F3C09          ||      MV      .L1X   B15, A18
  1180B164  40808000          ||      MVK     .D1    4, A1
loc_1180B168:
  ; XREF IN: 0x1180B18C(Code_Near_Jump)
  1180B168  90D9EA0F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180B16C  E6362802                  LDW     .D2    *B10++(4), B4
  1180B170  62418601                  ADDKPC  .S2    loc_1180B178, B3, 2  ; XREF OUT: 0x1180B178:loc_1180B178
  1180B174  D80F4402                  MV      .L1    A17, A4
loc_1180B178:
  ; XREF IN: 0x1180B170(Code_Near_Jump)
  1180B178  74524802                  STW     .D1    A4, *++A18(8)
  1180B17C  93D9EA1F                  CALLP   .S2    sub_1180082C, B3  ; XREF OUT: 0x1180082C:sub_1180082C
  1180B180  8688              ||      MV      .L1    A17, A4
  1180B182  0795              ||      MV      .L2X   A10, B4
  1180B184  74224802                  STW     .D1    A4, *A18(4)
  1180B188  58E08700                  SUB     .L1    A1, 1, A1
  1180B18C  20A1F48F            [A1]  BNOP    .S1    loc_1180B168, 5  ; XREF OUT: 0x1180B168:loc_1180B168
  1180B190  0DEE                      LDW     .D2    *-B15(4Ch), A4
  1180B192  6E6C                      NOP            4
  1180B194  20A142D1            [!A0] BNOP    .S1    loc_1180B404, 5  ; XREF OUT: 0x1180B404:loc_1180B404
  1180B198  C0FD3402                  SUBAW   .D1    A13, 7, A4
  1180B19C  010020E2          .fphead n, l, W, BU, nobr, nosat, 0010001b
  1180B1A0  3C00                      LDW     .D1    *A4, A3
  1180B1A2  E279                      EXTU    .S1    A3, 24, 24, A3
  1180B1A4  1EEC0302                  LDBU    .D2    *B14(3ECh), B4  ; XREF OUT: 0x1182D8F4:byte_1182D8F4
  1180B1A8  7A9A0C00                  CMPEQ   .L2X   B4, A3, B0
  1180B1AC  38098C32            [!B0] INTSPU  .L1    A3, A5
  1180B1B0  5AA30032            [!B0] MVK     .L2    0, B4
  1180B1B4  6AC01D32            [!B0] MVKH    .S2    3B800000h, B4
  1180B1B8  00200000                  NOP            2
  1180B1BC  000030E0          .fphead p, l, W, BU, nobr, nosat, 0000001b
  1180B1C0  029E1432            [!B0] MPYSP   .M2X   B4, A5, B4
  1180B1C4  58A38032            [!B0] MVK     .L1    0, A5
  1180B1C8  88DD9632            [!B0] SET     .S1    A5, 22, 29, A5
  1180B1CC  00000000                  NOP
  1180B1D0  028E1032            [!B0] MPYSP   .M2    B4, B4, B4
  1180B1D4  00400000                  NOP            3
  1180B1D8  029E1432            [!B0] MPYSP   .M2X   B4, A5, B4
  1180B1DC  00400000                  NOP            3
  1180B1E0  7EE90032            [!B0] STW     .D2    B4, *B14(3A4h)  ; XREF OUT: 0x1182D8AC:dword_1182D8AC
  1180B1E4  3CEC8331            [!B0] STB     .D2    A3, *B14(3ECh)  ; XREF OUT: 0x1182D8F4:byte_1182D8F4
  1180B1E8  2A080002                  MVK     .S2    10h, B4
  1180B1EC  FA921002                  SUB     .L2X   A4, B4, B4
  1180B1F0  4D10                      LDW     .D2    *B4, B4
  1180B1F2  6E6C                      NOP            4
  1180B1F4  0A181103                  EXTU    .S2    B4, 8, 24, B6
  1180B1F8  5A4A1900                  CMPEQ   .L2    10, B6, B0
  1180B1FC  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  1180B200  A877F731            [!B0] MVK     .S1    0FFFFEEEFh, A3
  1180B204  68F79C31            [!B0] MVKH    .S1    39EE0000h, A3
  1180B208  D80F0C33            [!B0] MV      .L1    A3, A6
  1180B20C  DA1F0C32            [!B0] MV      .L2X   A3, B4
  1180B210  7EFD0032            [!B0] STW     .D2    B4, *B14(3F4h)  ; XREF OUT: 0x1182D8FC:dword_1182D8FC
  1180B214  2A073A22            [B0]  MVK     .S2    740Eh, B4
  1180B218  6AAD1C22            [B0]  MVKH    .S2    395A0000h, B4
  1180B21C  7EFD0022            [B0]  STW     .D2    B4, *B14(3F4h)  ; XREF OUT: 0x1182D8FC:dword_1182D8FC
  1180B220  D81F1023            [B0]  MV      .L1X   B4, A6
  1180B224  5AA30002                  MVK     .L2    0, B4
  1180B228  8AFD1202                  SET     .S2    B4, 23, 29, B4
  1180B22C  3A929802                  SUBSP   .L2X   B4, A6, B5
  1180B230  465A                      MV      .L1X   B4, A18
  1180B232  1380                      MVK     .S2    4, B0
  1180B234  5B4A1802          ||      CMPEQ   .L2    2, B6, B4
  1180B238  597A9801          ||      CMPEQ   .L1X   3, B6, A3
  1180B23C  000200E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  1180B240  29ACFF02          ||      MVK     .S1    0FFFFFF58h, A5
  1180B244  6FFE8003          ||      LDW     .D2    *B14(3F8h), B7  ; XREF OUT: 0x1182D900:dword_1182D900
  1180B248  5688              ||      MV      .D1    A0, A20
  1180B24A  86F7                      MV      .L1X   B15, A7
  1180B24C  6DFC000B          ||      LDW     .D2    *B14(3F0h), A22  ; XREF OUT: 0x1182D8F8:dword_1182D8F8
  1180B250  E8BFDF02          ||      MVKH    .S1    0BF7F0000h, A5
  1180B254  320E                      MVK     .S1    168, A4
  1180B256  C6AA              ||      MV      .L1    A5, A21
  1180B258  B0781001          ||      OR      .D1X   A3, B4, A2
  1180B25C  200C80E4          .fphead n, l, W, BU, nobr, nosat, 0100100b
  1180B260  F8409209                  SUB     .L1    A18, A4, A19
loc_1180B264:
  ; XREF IN: 0x1180B3FC(Code_Near_Jump)
  1180B264  64331C04                  LDDW    .D1    *++A7(8), A9:A8
  1180B268  20A12BA0            [A2]  BNOP    .S1    loc_1180B30C, 5  ; XREF OUT: 0x1180B30C:loc_1180B30C
  1180B26C  7ACA9C00                  CMPEQ   .L2    B6, B7, B1
  1180B270  D80F285B            [!B1] MV      .L1    A10, A22
  1180B274  DA0F9803                  MV      .L2    B6, B7
  1180B278  7EFE8003                  STW     .D2    B7, *B14(3F8h)  ; XREF OUT: 0x1182D900:dword_1182D900
  1180B27C  2800B001                  MVK     .S1    6000h, A3
  1180B280  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816000:unk_11816000
  1180B284  64028C01                  LDW     .D1    *A3, A3
  1180B288  A83C3002                  MVK     .S1    6079h, A4
  1180B28C  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816079:unk_11816079
  1180B290  5C02                      LDBU    .D1    *A4, A5
  1180B292  6E0C                      NOP
  1180B294  087F8F00                  EXTU    .S1    A3, 27, 31, A1
  1180B298  ABAAAA94            [!A1] MVK     .S2    5555h, B9
  1180B29C  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  1180B2A0  A0005898          ||[!A1] SPDP    .S1    A22, A17:A16
  1180B2A4  AAAA2A94            [!A1] MVK     .S2    5555h, B8
  1180B2A8  EABA9F94            [!A1] MVKH    .S2    3F750000h, B9
  1180B2AC  EAAA2A94            [!A1] MVKH    .S2    55550000h, B8
  1180B2B0  00000000                  NOP
  1180B2B4  38132298            [!A1] SUBDP   .L1X   A17:A16, B9:B8, A17:A16
  1180B2B8  00A00000                  NOP            6
  1180B2BC  38014698            [!A1] DPSP    .L1    A17:A16, A16
  1180B2C0  00400000                  NOP            3
  1180B2C4  600E2A90            [!A1] CMPGTSP .S1    A16, A10, A0
  1180B2C8  58A30080            [A1]  MVK     .L1    0, A0
  1180B2CC  88FF94C1            [A0]  SET     .S1    A5, 7, 31, A3
  1180B2D0  340290C1            [A0]  STB     .D1    A3, *A4
  1180B2D4  D80F40CB            [A0]  MV      .L1    A16, A22
  1180B2D8  58A30480            [A1]  MVK     .L1    1, A0
  1180B2DC  093997D1            [!A0] EXTU    .S1    A5, 25, 25, A3
  1180B2E0  DA1F10D2          ||[!A0] MV      .L2X   A4, B4
  1180B2E4  B40290D1            [!A0] STB     .D2    A3, *B4
  1180B2E8  D80F28DB            [!A0] MV      .L1    A10, A22
  1180B2EC  20A10C90            [!A1] BNOP    .S1    loc_1180B310, 5  ; XREF OUT: 0x1180B310:loc_1180B310
  1180B2F0  62BED800                  CMPGTSP .S2X   B5, A22, B1
  1180B2F4  D90F485B            [!B1] MV      .L1    A18, A22
  1180B2F8  18CE584B          ||[B1]  ADDSP   .S1    A6, A22, A22
  1180B2FC  D90F9001                  MV      .L1    A4, A3
  1180B300  88FF1402          ||      SET     .S1    A5, 7, 31, A4
  1180B304  34020C02                  STB     .D1    A4, *A3
  1180B308  22A10400                  BNOP    .S2    loc_1180B310, 5  ; XREF OUT: 0x1180B310:loc_1180B310
loc_1180B30C:
  ; XREF IN: 0x1180B268(Code_Near_Jump)
  1180B30C  D80F480B                  MV      .L1    A18, A22
loc_1180B310:
  ; XREF IN: 0x1180B2EC(Code_Near_Jump), 0x1180B308(Code_Near_Jump)
  1180B310  00CEA201                  MPYSP   .M1    A22, A8, A3
  1180B314  00400000                  NOP            3
  1180B318  606E4C00                  CMPGTSP .S1    A3, A19, A0
  1180B31C  D80FCCC1            [A0]  MV      .L1    A19, A3
  1180B320  A06E5400                  CMPLTSP .S1    A3, A21, A0
  1180B324  D80FD4C1            [A0]  MV      .L1    A21, A3
  1180B328  7402D001                  STW     .D1    A3, *A20
  1180B32C  20A12CA0            [A2]  BNOP    .S1    loc_1180B3D0, 5  ; XREF OUT: 0x1180B3D0:loc_1180B3D0
  1180B330  7ACA9C00                  CMPEQ   .L2    B6, B7, B1
  1180B334  D80F285B            [!B1] MV      .L1    A10, A22
  1180B338  DA0F9803                  MV      .L2    B6, B7
  1180B33C  7EFE8003                  STW     .D2    B7, *B14(3F8h)  ; XREF OUT: 0x1182D900:dword_1182D900
  1180B340  2800B001                  MVK     .S1    6000h, A3
  1180B344  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816000:unk_11816000
  1180B348  64020C02                  LDW     .D1    *A3, A4
  1180B34C  A83CB001                  MVK     .S1    6079h, A3
  1180B350  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816079:unk_11816079
  1180B354  00200000                  NOP            2
  1180B358  097F9300                  EXTU    .S1    A4, 27, 31, A1
  1180B35C  14020C02          ||      LDBU    .D1    *A3, A4
  1180B360  ABAAAA94            [!A1] MVK     .S2    5555h, B9
  1180B364  A000589C          ||[!A1] SPDP    .S1    A22, A25:A24
  1180B368  AAAA2A94            [!A1] MVK     .S2    5555h, B8
  1180B36C  EABA9F94            [!A1] MVKH    .S2    3F750000h, B9
  1180B370  EAAA2A94            [!A1] MVKH    .S2    55550000h, B8
  1180B374  00000000                  NOP
  1180B378  3813239C            [!A1] SUBDP   .L1X   A25:A24, B9:B8, A25:A24
  1180B37C  00A00000                  NOP            6
  1180B380  3801E79B            [!A1] DPSP    .L1    A25:A24, A23
  1180B384  00400000                  NOP            3
  1180B388  60EE2A90            [!A1] CMPGTSP .S1    A23, A10, A0
  1180B38C  58A30080            [A1]  MVK     .L1    0, A0
  1180B390  88FF90C2            [A0]  SET     .S1    A4, 7, 31, A5
  1180B394  34028CC2            [A0]  STB     .D1    A5, *A3
  1180B398  D80F5CCB            [A0]  MV      .L1    A23, A22
  1180B39C  58A30480            [A1]  MVK     .L1    1, A0
  1180B3A0  DB1F0CD2            [!A0] MV      .L2X   A3, B4
  1180B3A4  083993D1          ||[!A0] EXTU    .S1    A4, 25, 25, A3
  1180B3A8  B40290D1            [!A0] STB     .D2    A3, *B4
  1180B3AC  D80F28DB            [!A0] MV      .L1    A10, A22
  1180B3B0  20A10D90            [!A1] BNOP    .S1    loc_1180B3D4, 5  ; XREF OUT: 0x1180B3D4:loc_1180B3D4
  1180B3B4  62BED800                  CMPGTSP .S2X   B5, A22, B1
  1180B3B8  A106485B            [!B1] MV      .S1    A18, A22
  1180B3BC  18C2584B          ||[B1]  ADDSP   .L1    A6, A22, A22
  1180B3C0  A83CB002                  MVK     .S1    6079h, A5
  1180B3C4  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x11816079:unk_11816079
  1180B3C8  88FF9001                  SET     .S1    A4, 7, 31, A3
  1180B3CC  B402                      STB     .D1    A3, *A5
  1180B3CE  8AA2                      BNOP    .S1    loc_1180B3D4, 5  ; XREF OUT: 0x1180B3D4:loc_1180B3D4
loc_1180B3D0:
  ; XREF IN: 0x1180B32C(Code_Near_Jump)
  1180B3D0  D80F480B                  MV      .L1    A18, A22
loc_1180B3D4:
  ; XREF IN: 0x1180B3B0(Code_Near_Jump), 0x1180B3CE(Code_Near_Jump)
  1180B3D4  00CEA601                  MPYSP   .M1    A22, A9, A3
  1180B3D8  00400000                  NOP            3
  1180B3DC  008000E1          .fphead n, l, W, BU, br, nosat, 0001000b
  1180B3E0  606E4C00                  CMPGTSP .S1    A3, A19, A0
  1180B3E4  D80FCCC1            [A0]  MV      .L1    A19, A3
  1180B3E8  A06E5400                  CMPLTSP .S1    A3, A21, A0
  1180B3EC  D80FD4C1            [A0]  MV      .L1    A21, A3
  1180B3F0  7422D001                  STW     .D1    A3, *A20(4)
  1180B3F4  5BE00300                  SUB     .L2    B0, 1, B0
  1180B3F8  5800510A          ||      ADD     .L1    8, A20, A20
  1180B3FC  21A1A12F            [B0]  BNOP    .S1    loc_1180B264, 5  ; XREF OUT: 0x1180B264:loc_1180B264
  1180B400  7CFC003B          ||[!B0] STW     .D2    A22, *B14(3F0h)  ; XREF OUT: 0x1182D8F8:dword_1182D8F8
loc_1180B404:
  ; XREF IN: 0x1180B194(Code_Near_Jump)
  1180B404  5AA30002                  MVK     .L2    0, B4
  1180B408  3E4D0402                  STB     .D2    B4, *B14(44Dh)  ; XREF OUT: 0x1182D955:byte_1182D955
loc_1180B40C:
  ; XREF IN: 0x11809750(Code_Near_Jump), 0x1180B114(Code_Near_Jump)
  1180B40C  522C8007                  ADDK    .S2    88, B15
  1180B410  77C5                      LDDW    .D2    *++B15(8), A11:A10
  1180B412  77C6                      LDDW    .D2    *++B15(8), A13:A12
  1180B414  7767                      LDW     .D2    *++B15(8), A14
  1180B416  F771                      LDW     .D2    *++B15(8), B3
  1180B418  77D5                      LDDW    .D2    *++B15(8), B11:B10
  1180B41A  77D6                      LDDW    .D2    *++B15(8), B13:B12
  1180B41C  000000EE          .fphead n, l, W, BU, nobr, nosat, 1110000b
  1180B420  F767                      LDW     .D2    *++B15(8), A15
  1180B422  6E0C                      NOP
  1180B424  62A38C00                  BNOP    .S2    B3, 5
