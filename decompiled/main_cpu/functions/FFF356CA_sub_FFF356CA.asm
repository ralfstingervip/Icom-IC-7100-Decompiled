; ============================================================================
; Function: sub_FFF356CA
; Address:  0xFFF356CA - 0xFFF356D7 (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF34D3C (sub_FFF34D00) [Code_Near_Call]
; ============================================================================

sub_FFF356CA:
  ; XREF IN: 0xFFF34D3C(Code_Near_Call)
  FFF356CA  FB423C340000      mov.l   #byte_343C, r4  ; XREF OUT: 0x0000343C:byte_343C
  FFF356D0  B9CD              movu.w  0Eh[r4], r5
  FFF356D2  6A65              shar    #6, r5
  FFF356D4  5F51              movu.w  r5, r1
  FFF356D6  02                rts
