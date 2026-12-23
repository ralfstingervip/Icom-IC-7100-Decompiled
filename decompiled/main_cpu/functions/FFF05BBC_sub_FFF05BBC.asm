; ============================================================================
; Function: sub_FFF05BBC
; Address:  0xFFF05BBC - 0xFFF05BD0 (size=20 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B87E (sub_FFF1B771) [Code_Near_Call]
; ============================================================================

sub_FFF05BBC:
  ; XREF IN: 0xFFF1B87E(Code_Near_Call)
  FFF05BBC  FB52C2890000      mov.l   #byte_89C2, r5  ; XREF OUT: 0x000089C2:byte_89C2
  FFF05BC2  F05F              bclr    #7, [r5].b
  FFF05BC4  FB329C020000      mov.l   #byte_29C, r3  ; XREF OUT: 0x0000029C:byte_29C
  FFF05BCA  F05D              bclr    #5, [r5].b
  FFF05BCC  3C3500            mov.b   #0, 5[r3]
  FFF05BCF  02                rts
