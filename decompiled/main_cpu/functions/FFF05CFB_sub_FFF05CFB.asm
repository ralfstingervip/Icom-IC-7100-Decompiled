; ============================================================================
; Function: sub_FFF05CFB
; Address:  0xFFF05CFB - 0xFFF05D04 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B882 (sub_FFF1B771) [Code_Near_Call]
; ============================================================================

sub_FFF05CFB:
  ; XREF IN: 0xFFF1B882(Code_Near_Call)
  FFF05CFB  FB52C2890000      mov.l   #byte_89C2, r5  ; XREF OUT: 0x000089C2:byte_89C2
  FFF05D01  F05E              bclr    #6, [r5].b
  FFF05D03  02                rts
