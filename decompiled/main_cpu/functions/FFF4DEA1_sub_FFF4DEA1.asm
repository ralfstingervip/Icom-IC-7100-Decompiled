; ============================================================================
; Function: sub_FFF4DEA1
; Address:  0xFFF4DEA1 - 0xFFF4DEC0 (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4EA39 (sub_FFF4E93D) [Code_Near_Call]
; ============================================================================

sub_FFF4DEA1:
  ; XREF IN: 0xFFF4EA39(Code_Near_Call)
  FFF4DEA1  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF4DEA7  C74189            mov.b   r1, 89h[r4]
  FFF4DEAA  5B11              movu.b  r1, r1
  FFF4DEAC  6101              cmp     #0, r1
  FFF4DEAE  19                bne.s   loc_FFF4DEB7  ; XREF OUT: 0xFFF4DEB7:loc_FFF4DEB7
  FFF4DEAF  FB52BFD60000      mov.l   #byte_D6BF, r5  ; XREF OUT: 0x0000D6BF:byte_D6BF
  FFF4DEB5  F05F              bclr    #7, [r5].b
loc_FFF4DEB7:
  ; XREF IN: 0xFFF4DEAE(Code_Near_Jump)
  FFF4DEB7  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF4DEBD  F054              bset    #4, [r5].b
  FFF4DEBF  02                rts
