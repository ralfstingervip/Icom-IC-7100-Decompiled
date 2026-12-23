; ============================================================================
; Function: sub_FFF59DA0
; Address:  0xFFF59DA0 - 0xFFF59DB4 (size=20 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF59F05 (sub_FFF59EF6) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF59D35 (sub_FFF59D35) [Code_Near_Call]
; ============================================================================

sub_FFF59DA0:
  ; XREF IN: 0xFFF59F05(Code_Near_Call)
  FFF59DA0  FB120CD00000      mov.l   #byte_D00C, r1  ; XREF OUT: 0x0000D00C:byte_D00C
  FFF59DA6  754331            mov.l   #31h, r3 ; '1'
  FFF59DA9  754232            mov.l   #32h, r2 ; '2'
  FFF59DAC  3989FF            bsr.w   sub_FFF59D35  ; XREF OUT: 0xFFF59D35:sub_FFF59D35
  FFF59DAF  6011              sub     #1, r1
  FFF59DB1  5B11              movu.b  r1, r1
  FFF59DB3  02                rts
