; ============================================================================
; Function: sub_11812020
; Address:  0x11812020 - 0x11812060 (size=64 bytes, chunks=1)
; Callers (1):
;   <- 0x11811F94 (dsp_init) [Code_Near_Call]
; ============================================================================

sub_11812020:
  ; XREF IN: 0x11811F94(Code_Near_Call)
  11812020  6C528101                  LDW     .D2    *B14(548h), A3  ; XREF OUT: 0x1182DA50:pGPIO_REGS
  11812024  A87F8002                  MVK     .S1    0FFh, A5
  11812028  68CFFF02                  MVKH    .S1    0FF9E0000h, A5
  1181202C  00200000                  NOP            2
  11812030  C03E8E01                  ADDAD   .D1    A3, 11h, A3
  11812034  64020C02                  LDW     .D1    *A3, A4
  11812038  00600000                  NOP            4
  1181203C  78AF1002                  AND     .L1    A5, A4, A4
  11812040  74020C02                  STW     .D1    A4, *A3
  11812044  6E520102                  LDW     .D2    *B14(548h), B4  ; XREF OUT: 0x1182DA50:pGPIO_REGS
  11812048  00600000                  NOP            4
  1181204C  C23E1202                  ADDAD   .D2    B4, 11h, B4
  11812050  5D10                      LDW     .D2    *B4, B5
  11812052  6E6C                      NOP            4
  11812054  A31A                      SET     .S2    B5, 24, 24, B5
  11812056  5510                      STW     .D2    B5, *B4
  11812058  62A38C00                  BNOP    .S2    B3, 5
  1181205C  000000E6          .fphead n, l, W, BU, nobr, nosat, 0110000b
