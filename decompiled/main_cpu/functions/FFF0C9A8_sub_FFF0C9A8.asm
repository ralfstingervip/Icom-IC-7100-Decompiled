; ============================================================================
; Function: sub_FFF0C9A8
; Address:  0xFFF0C9A8 - 0xFFF0C9C9 (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0C994 (sub_FFF0C95B) [Code_Near_Call]
; ============================================================================

sub_FFF0C9A8:
  ; XREF IN: 0xFFF0C994(Code_Near_Call)
  FFF0C9A8  FB42F8030000      mov.l   #byte_3F8, r4  ; XREF OUT: 0x000003F8:byte_3F8
  FFF0C9AE  EC45              mov.l   [r4], r5
  FFF0C9B0  6125              cmp     #2, r5
  FFF0C9B2  230B              bltu.b  loc_FFF0C9BD  ; XREF OUT: 0xFFF0C9BD:loc_FFF0C9BD
  FFF0C9B4  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0C9BA  F15611            bset    #6, 11h[r5].b
loc_FFF0C9BD:
  ; XREF IN: 0xFFF0C9B2(Code_Near_Jump)
  FFF0C9BD  FB52CC8A0000      mov.l   #byte_8ACC, r5  ; XREF OUT: 0x00008ACC:byte_8ACC
  FFF0C9C3  C351              mov.b   r1, [r5]
  FFF0C9C5  F84601            mov.l   #1, [r4]
  FFF0C9C8  02                rts
