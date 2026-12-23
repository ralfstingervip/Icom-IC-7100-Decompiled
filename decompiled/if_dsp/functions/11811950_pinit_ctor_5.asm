; ============================================================================
; Function: pinit_ctor_5
; Address:  0x11811950 - 0x118119E0 (size=144 bytes, chunks=1)
; Callees (1):
;   -> 0x11815E40 (sub_11815E40) [Code_Near_Call]
; ============================================================================

pinit_ctor_5:
  ; XREF IN: 0x1182DB6C(Data_Offset)
  11811950  7735                      STW     .D2    B10, *B15--(8)
  11811952  35BC                      STW     .D2    A7, *-B15(4)
  11811954  282EB101                  MVK     .S1    625Ch, A3
  11811958  E9C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x1181625C:unk_1181625C
  1181195C  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11811960  5AA30005          ||      MVK     .L2    0, B10
  11811964  76020C05                  STW     .D1    B10, *A3
  11811968  58808C01                  ADD     .L1    4, A3, A3
  1181196C  76020C05                  STW     .D1    B10, *A3
  11811970  2606                      MVK     .L1    0, A4
  11811972  130A              ||      MVK     .S2    8, B4
  11811974  69C05F02                  MVKH    .S1    0BF800000h, A4
  11811978  C191              ||      ADD     .L2X   B4, A3, B4
  1181197A  4500                      STW     .D2    A4, *B4
  1181197C  000100EA          .fphead n, l, W, BU, nobr, nosat, 1010000b
  11811980  5A809302                  SUB     .L2    B4, 4, B5
  11811984  F6021405                  STW     .D2    B10, *B5
  11811988  AA666603                  MVK     .S2    0FFFFCCCDh, B6
  1181198C  6BE61E03                  MVKH    .S2    3DCC0000h, B6
  11811990  427D1402          ||      ADDAW   .D2    B5, 3, B4
  11811994  F6021003                  STW     .D2    B6, *B4
  11811998  28463402                  MVK     .S1    688Ch, A4
  1181199C  13980810                  CALLP   .S2    sub_11815E40, B3  ; XREF OUT: 0x11815E40:sub_11815E40
  118119A0  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x1181688C:unk_1181688C
  118119A4  2A3AB102                  MVK     .S2    6274h, B5
  118119A8  2A3E3102                  MVK     .S2    627Ch, B4
  118119AC  293CB101                  MVK     .S1    6278h, A3
  118119B0  EAC08802          ||      MVKH    .S2    11810000h, B5  ; XREF OUT: 0x11816274:unk_11816274
  118119B4  2B403103                  MVK     .S2    6280h, B6
  118119B8  E9C08801          ||      MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816278:unk_11816278
  118119BC  F6021405          ||      STW     .D2    B10, *B5
  118119C0  EBC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x1181627C:unk_1181627C
  118119C4  76020C05          ||      STW     .D1    B10, *A3
  118119C8  EBC00803                  MVKH    .S2    11810000h, B6  ; XREF OUT: 0x11816280:unk_11816280
  118119CC  F6021005          ||      STW     .D2    B10, *B4
  118119D0  F6021805                  STW     .D2    B10, *B6
  118119D4  3DBC                      LDW     .D2    *-B15(4), A7
  118119D6  6E4C                      NOP            3
  118119D8  7775                      LDW     .D2    *++B15(8), B10
  118119DA  EFA1                      BNOP    .S2    B3, 5
  118119DC  000000EC          .fphead n, l, W, BU, nobr, nosat, 1100000b
