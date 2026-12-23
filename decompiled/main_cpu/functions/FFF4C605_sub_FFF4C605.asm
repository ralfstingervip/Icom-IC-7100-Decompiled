; ============================================================================
; Function: sub_FFF4C605
; Address:  0xFFF4C605 - 0xFFF4C62F (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF371E0 (sub_FFF37194) [Code_Near_Call]
; ============================================================================

sub_FFF4C605:
  ; XREF IN: 0xFFF371E0(Code_Near_Call)
  FFF4C605  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF4C60B  B94D              movu.w  0Ah[r4], r5
  FFF4C60D  755583            cmp     #-7Dh, r5
  FFF4C610  211E              bne.b   loc_FFF4C62E  ; XREF OUT: 0xFFF4C62E:loc_FFF4C62E
  FFF4C612  FB5220340000      mov.l   #byte_3420, r5  ; XREF OUT: 0x00003420:byte_3420
  FFF4C618  5C54              movu.w  [r5], r4
  FFF4C61A  FB32FE390000      mov.l   #byte_39FE, r3  ; XREF OUT: 0x000039FE:byte_39FE
  FFF4C620  6434              and     #3, r4
  FFF4C622  FED434            movu.w  [r4, r3], r4
  FFF4C625  FB52FA390000      mov.l   #byte_39FA, r5  ; XREF OUT: 0x000039FA:byte_39FA
  FFF4C62B  C75497            mov.b   r4, 97h[r5]
loc_FFF4C62E:
  ; XREF IN: 0xFFF4C610(Code_Near_Jump)
  FFF4C62E  02                rts
