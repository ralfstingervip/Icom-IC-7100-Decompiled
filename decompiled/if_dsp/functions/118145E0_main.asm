; ============================================================================
; Function: main
; Address:  0x118145E0 - 0x11814600 (size=32 bytes, chunks=1)
; Callers (1):
;   <- 0x11815E96 (_args_main) [Code_Near_Jump]
; Callees (2):
;   -> 0x11811F60 (dsp_init) [Code_Near_Call]
;   -> 0x118113A8 (dsp_main_loop) [Code_Near_Call]
; ============================================================================

main:
  ; XREF IN: 0x11815E96(Code_Near_Jump), 0x11815E8C(Data_Offset)
  118145E0  F654BC01                  STW     .D2    B3, *B15--(8)
  118145E4  1230FB1F                  CALLP   .S2    dsp_init, B3  ; XREF OUT: 0x11811F60:dsp_init
  118145E8  12B9F91F                  CALLP   .S2    dsp_main_loop, B3  ; XREF OUT: 0x118113A8:dsp_main_loop
  118145EC  58A30002                  MVK     .L1    0, A4
  118145F0  E652BC01                  LDW     .D2    *++B15(8), B3
  118145F4  00600000                  NOP            4
  118145F8  62A38C00                  BNOP    .S2    B3, 5
  118145FC  00000000                  NOP
