; ============================================================================
; Function: sub_FFF4B522
; Address:  0xFFF4B522 - 0xFFF4B548 (size=38 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF57F25 (sub_FFF57EA9) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4B5A4 (sub_FFF4B5A4) [Code_Near_Call]
;   -> 0xFFF59FCD (sub_FFF59FCD) [Code_Near_Call]
; ============================================================================

sub_FFF4B522:
  ; XREF IN: 0xFFF57F25(Code_Near_Call)
  FFF4B522  398200            bsr.w   sub_FFF4B5A4  ; XREF OUT: 0xFFF4B5A4:sub_FFF4B5A4
  FFF4B525  6101              cmp     #0, r1
  FFF4B527  2120              bne.b   loc_FFF4B547  ; XREF OUT: 0xFFF4B547:loc_FFF4B547
  FFF4B529  6603              mov.l   #0, r3
  FFF4B52B  6040              sub     #4, sp
  FFF4B52D  FB421AD60000      mov.l   #byte_D61A, r4  ; XREF OUT: 0x0000D61A:byte_D61A
  FFF4B533  C040              mov.b   [r4], 4+var_4[sp]
  FFF4B535  7EA3              push.l  r3
  FFF4B537  FB42E8340000      mov.l   #byte_34E8, r4  ; XREF OUT: 0x000034E8:byte_34E8
  FFF4B53D  EF32              mov.l   r3, r2
  FFF4B53F  EF31              mov.l   r3, r1
  FFF4B541  058CEA00          bsr.a   sub_FFF59FCD  ; XREF OUT: 0xFFF59FCD:sub_FFF59FCD
  FFF4B545  6280              add     #8, sp
loc_FFF4B547:
  ; XREF IN: 0xFFF4B527(Code_Near_Jump)
  FFF4B547  02                rts
