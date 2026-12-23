; ============================================================================
; Function: sub_FFF123A0
; Address:  0xFFF123A0 - 0xFFF123AC (size=12 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF123AC (sub_FFF123AC) [Code_Near_Jump]
; ============================================================================

sub_FFF123A0:
  ; XREF IN: 0xFFF123AC(Code_Near_Jump)
  FFF123A0  FB52748D0000      mov.l   #byte_8D74, r5  ; XREF OUT: 0x00008D74:byte_8D74
  FFF123A6  F056              bset    #6, [r5].b
  FFF123A8  3C51FF            mov.b   #-1, 1[r5]
  FFF123AB  02                rts
