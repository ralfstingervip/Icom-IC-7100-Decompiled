; ============================================================================
; Function: sub_FFF59DB4
; Address:  0xFFF59DB4 - 0xFFF59DC8 (size=20 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF59EFC (sub_FFF59EF6) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF59D35 (sub_FFF59D35) [Code_Near_Call]
; ============================================================================

sub_FFF59DB4:
  ; XREF IN: 0xFFF59EFC(Code_Near_Call)
  FFF59DB4  FB120CD00000      mov.l   #byte_D00C, r1  ; XREF OUT: 0x0000D00C:byte_D00C
  FFF59DBA  7543FF            mov.l   #-1, r3
  FFF59DBD  754232            mov.l   #32h, r2 ; '2'
  FFF59DC0  3975FF            bsr.w   sub_FFF59D35  ; XREF OUT: 0xFFF59D35:sub_FFF59D35
  FFF59DC3  6011              sub     #1, r1
  FFF59DC5  5B11              movu.b  r1, r1
  FFF59DC7  02                rts
