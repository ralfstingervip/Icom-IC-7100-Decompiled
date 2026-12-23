; ============================================================================
; Function: sub_11811604
; Address:  0x11811604 - 0x11811650 (size=76 bytes, chunks=1)
; Callers (1):
;   <- 0x11811FDC (dsp_init) [Code_Near_Call]
; ============================================================================

sub_11811604:
  ; XREF IN: 0x11811FDC(Code_Near_Call)
  11811604  28108F01                  MVK     .S1    1E20h, A3
  11811608  68C18801                  MVKH    .S1    11820000h, A3  ; XREF OUT: 0x11821E20:flt_11821E20
  1181160C  64820C02                  LDW     .D1    *A3(10h), A4
  11811610  2A543002                  MVK     .S2    60A8h, B4
  11811614  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118160A8:unk_118160A8
  11811618  6E2C                      NOP            2
  1181161A  4500                      STW     .D2    A4, *B4
  1181161C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11811620  64A28C01                  LDW     .D1    *A3(14h), A3
  11811624  3520                      STW     .D2    A3, *B4(4)
  11811626  F281                      MVK     .S1    100, A3
  11811628  7C018001                  STW     .D2    A3, *B14(4)  ; XREF OUT: 0x1182D50C:dword_1182D50C
  1181162C  28648001                  MVK     .S1    0C8h, A3
  11811630  7C028001                  STW     .D2    A3, *B14(8)  ; XREF OUT: 0x1182D510:dword_1182D510
  11811634  5AA30002                  MVK     .L2    0, B4
  11811638  7E070002                  STW     .D2    B4, *B14(1Ch)  ; XREF OUT: 0x1182D524:dword_1182D524
  1181163C  000050E0          .fphead p, l, W, BU, nobr, nosat, 0000010b
  11811640  AA1E0502                  MVK     .S2    0A3Dh, B4
  11811644  EAAB1F02                  MVKH    .S2    3F570000h, B4
  11811648  7E060002                  STW     .D2    B4, *B14(18h)  ; XREF OUT: 0x1182D520:dword_1182D520
  1181164C  62A38C00                  BNOP    .S2    B3, 5
