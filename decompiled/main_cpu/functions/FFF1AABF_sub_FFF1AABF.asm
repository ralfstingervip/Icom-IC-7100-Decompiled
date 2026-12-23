; ============================================================================
; Function: sub_FFF1AABF
; Address:  0xFFF1AABF - 0xFFF1AAD3 (size=20 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF04F47 (sub_FFF04EFA) [Code_Near_Call]
;   <- 0xFFF0760F (sub_FFF075FF) [Code_Near_Call]
;   <- 0xFFF079B2 (sub_FFF07938) [Code_Near_Call]
;   <- 0xFFF07A05 (sub_FFF07938) [Code_Near_Call]
;   <- 0xFFF082ED (sub_FFF082E7) [Code_Near_Call]
;   <- 0xFFF1AADC (sub_FFF1AAD3) [Code_Near_Call]
; ============================================================================

sub_FFF1AABF:
  ; XREF IN: 0xFFF04F47(Code_Near_Call), 0xFFF0760F(Code_Near_Call), 0xFFF079B2(Code_Near_Call), 0xFFF07A05(Code_Near_Call), 0xFFF082ED(Code_Near_Call), 0xFFF1AADC(Code_Near_Call)
  FFF1AABF  5B11              movu.b  r1, r1
  FFF1AAC1  6614              mov.l   #1, r4
  FFF1AAC3  7551A0            cmp     #-60h, r1
  FFF1AAC6  2808              bge.b   loc_FFF1AACE  ; XREF OUT: 0xFFF1AACE:loc_FFF1AACE
  FFF1AAC8  64F1              and     #0Fh, r1
  FFF1AACA  61A1              cmp     #0Ah, r1
  FFF1AACC  2904              blt.b   loc_FFF1AAD0  ; XREF OUT: 0xFFF1AAD0:loc_FFF1AAD0
loc_FFF1AACE:
  ; XREF IN: 0xFFF1AAC6(Code_Near_Jump)
  FFF1AACE  6604              mov.l   #0, r4
loc_FFF1AAD0:
  ; XREF IN: 0xFFF1AACC(Code_Near_Jump)
  FFF1AAD0  EF41              mov.l   r4, r1
  FFF1AAD2  02                rts
