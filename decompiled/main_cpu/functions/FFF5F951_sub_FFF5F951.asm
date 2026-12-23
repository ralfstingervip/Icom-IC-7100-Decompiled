; ============================================================================
; Function: sub_FFF5F951
; Address:  0xFFF5F951 - 0xFFF5F974 (size=35 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5FA7A (sub_FFF5FA59) [Code_Near_Call]
; ============================================================================

sub_FFF5F951:
  ; XREF IN: 0xFFF5FA7A(Code_Near_Call)
  FFF5F951  6605              mov.l   #0, r5
  FFF5F953  FB4248170000      mov.l   #byte_1748, r4  ; XREF OUT: 0x00001748:byte_1748
  FFF5F959  E345              mov.l   r5, [r4]
  FFF5F95B  EF54              mov.l   r5, r4
  FFF5F95D  66A3              mov.l   #0Ah, r3
loc_FFF5F95F:
  ; XREF IN: 0xFFF5F971(Code_Near_Jump)
  FFF5F95F  FB524C170000      mov.l   #byte_174C, r5  ; XREF OUT: 0x0000174C:byte_174C
  FFF5F965  4B45              add     r4, r5
  FFF5F967  F85600            mov.l   #0, [r5]
  FFF5F96A  3E5100            mov.l   #0, 4[r5]
  FFF5F96D  6284              add     #8, r4
  FFF5F96F  6013              sub     #1, r3
  FFF5F971  21EE              bne.b   loc_FFF5F95F  ; XREF OUT: 0xFFF5F95F:loc_FFF5F95F
  FFF5F973  02                rts
