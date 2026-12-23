; ============================================================================
; Function: sub_118120AC
; Address:  0x118120AC - 0x118120D0 (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0x11811FB6 (dsp_init) [Code_Near_Call]
; ============================================================================

sub_118120AC:
  ; XREF IN: 0x11811FB6(Code_Near_Call)
  118120AC  E2030402                  MVC     .S2    CSR, B4
  118120B0  DA6F1002                  OR      .L2    3, B4, B4
  118120B4  A2039000                  MVC     .S2    B4, CSR
  118120B8  00000000                  NOP
  118120BC  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  118120C0  E2030402                  MVC     .S2    CSR, B4
  118120C4  DA2F1002                  OR      .L2    1, B4, B4
  118120C8  A2039000                  MVC     .S2    B4, CSR
  118120CC  6E0C                      NOP
  118120CE  EFA1                      BNOP    .S2    B3, 5
