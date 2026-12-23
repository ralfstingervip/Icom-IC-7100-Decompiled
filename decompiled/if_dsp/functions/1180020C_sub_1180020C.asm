; ============================================================================
; Function: sub_1180020C
; Address:  0x1180020C - 0x11800258 (size=76 bytes, chunks=1)
; Callees (1):
;   -> 0x11815960 (sub_11815960) [Code_Near_Call]
; ============================================================================

sub_1180020C:
  1180020C  F654BC01                  STW     .D2    B3, *B15--(8)
  11800210  6E3D0103                  LDW     .D2    *B14(4F4h), B6  ; XREF OUT: 0x1182D9FC:dword_1182D9FC
  11800214  2A9C4F02                  MVK     .S2    0FFFF9F38h, B4
  11800218  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11819F38:unk_11819F38
  1180021C  00200000                  NOP            2
  11800220  F4CA1002                  STW     .D2    A4, *B4[B6]
  11800224  6E3E8103                  LDW     .D2    *B14(4F8h), B7  ; XREF OUT: 0x1182DA00:dword_1182DA00
  11800228  6E6C                      NOP            4
  1180022A  5DF4                      LDW     .D2    *B4[B7], B5
  1180022C  2AB00402                  MVK     .S2    960h, B4
  11800230  13E82A10                  CALLP   .S2    sub_11815960, B3  ; XREF OUT: 0x11815960:sub_11815960
  11800234  58301802          ||      ADD     .L1X   1, B6, A4
  11800238  7C3D0102                  STW     .D2    A4, *B14(4F4h)  ; XREF OUT: 0x1182D9FC:dword_1182D9FC
  1180023C  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11800240  2AB00402                  MVK     .S2    960h, B4
  11800244  13E42A10                  CALLP   .S2    sub_11815960, B3  ; XREF OUT: 0x11815960:sub_11815960
  11800248  58301C02          ||      ADD     .L1X   1, B7, A4
  1180024C  7C3E0102                  STW     .D2    A4, *B14(4F8h)  ; XREF OUT: 0x1182DA00:dword_1182DA00
  11800250  C692                      MV      .L1X   B5, A4
  11800252  F771                      LDW     .D2    *++B15(8), B3
  11800254  6E6C                      NOP            4
  11800256  EFA1                      BNOP    .S2    B3, 5
