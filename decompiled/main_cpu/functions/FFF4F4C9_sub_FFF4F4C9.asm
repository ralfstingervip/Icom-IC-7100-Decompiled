; ============================================================================
; Function: sub_FFF4F4C9
; Address:  0xFFF4F4C9 - 0xFFF4F4E5 (size=28 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4A345 (sub_FFF4A2C6) [Code_Near_Call]
; ============================================================================

sub_FFF4F4C9:
  ; XREF IN: 0xFFF4A345(Code_Near_Call)
  FFF4F4C9  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF4F4CF  5945F5            movu.b  0F5h[r4], r5
  FFF4F4D2  6105              cmp     #0, r5
  FFF4F4D4  11                beq.s   loc_FFF4F4DD  ; XREF OUT: 0xFFF4F4DD:loc_FFF4F4DD
  FFF4F4D5  5B22              movu.b  r2, r2
  FFF4F4D7  75452F            mov.l   #2Fh, r5 ; '/'
  FFF4F4DA  6102              cmp     #0, r2
  FFF4F4DC  14                beq.s   loc_FFF4F4E0  ; XREF OUT: 0xFFF4F4E0:loc_FFF4F4E0
loc_FFF4F4DD:
  ; XREF IN: 0xFFF4F4D4(Code_Near_Jump)
  FFF4F4DD  754521            mov.l   #21h, r5 ; '!'
loc_FFF4F4E0:
  ; XREF IN: 0xFFF4F4DC(Code_Near_Jump)
  FFF4F4E0  C315              mov.b   r5, [r1]
  FFF4F4E2  6611              mov.l   #1, r1
  FFF4F4E4  02                rts
