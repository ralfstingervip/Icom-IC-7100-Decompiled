; ============================================================================
; Function: sub_FFF05D15
; Address:  0xFFF05D15 - 0xFFF05D26 (size=17 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF18F97 (sub_FFF18F4B) [Code_Near_Call]
; ============================================================================

sub_FFF05D15:
  ; XREF IN: 0xFFF18F97(Code_Near_Call)
  FFF05D15  FB52C2890000      mov.l   #byte_89C2, r5  ; XREF OUT: 0x000089C2:byte_89C2
  FFF05D1B  F05E              bclr    #6, [r5].b
  FFF05D1D  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF05D23  F056              bset    #6, [r5].b
  FFF05D25  02                rts
