; ============================================================================
; Function: sub_FFF5F8AB
; Address:  0xFFF5F8AB - 0xFFF5F8CD (size=34 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5FA77 (sub_FFF5FA59) [Code_Near_Call]
; ============================================================================

sub_FFF5F8AB:
  ; XREF IN: 0xFFF5FA77(Code_Near_Call)
  FFF5F8AB  6605              mov.l   #0, r5
  FFF5F8AD  FB425C150000      mov.l   #byte_155C, r4  ; XREF OUT: 0x0000155C:byte_155C
  FFF5F8B3  E345              mov.l   r5, [r4]
  FFF5F8B5  A04D              mov.l   r5, 4[r4]
  FFF5F8B7  A0C5              mov.l   r5, 8[r4]
  FFF5F8B9  FB3268150000      mov.l   #byte_1568, r3  ; XREF OUT: 0x00001568:byte_1568
loc_FFF5F8BF:
  ; XREF IN: 0xFFF5F8CA(Code_Near_Jump)
  FFF5F8BF  6604              mov.l   #0, r4
  FFF5F8C1  FE0534            mov.b   r4, [r5, r3]
  FFF5F8C4  6215              add     #1, r5
  FFF5F8C6  7605E001          cmp     #1E0h, r5
  FFF5F8CA  23F5              bltu.b  loc_FFF5F8BF  ; XREF OUT: 0xFFF5F8BF:loc_FFF5F8BF
  FFF5F8CC  02                rts
