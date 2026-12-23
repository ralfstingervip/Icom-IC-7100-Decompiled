; ============================================================================
; Function: sub_FFF7804D
; Address:  0xFFF7804D - 0xFFF78068 (size=27 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF78375 (sub_FFF78326) [Code_Near_Call]
;   <- 0xFFF78A4E (sub_FFF789CE) [Code_Near_Call]
;   <- 0xFFF78EE2 (sub_FFF78E48) [Code_Near_Call]
;   <- 0xFFF79463 (sub_FFF7945D) [Code_Near_Call]
; ============================================================================

sub_FFF7804D:
  ; XREF IN: 0xFFF78375(Code_Near_Call), 0xFFF78A4E(Code_Near_Call), 0xFFF78EE2(Code_Near_Call), 0xFFF79463(Code_Near_Call)
  FFF7804D  AB1D              mov.l   34h[r1], r5
  FFF7804F  EF14              mov.l   r1, r4
  FFF78051  A9D1              mov.l   18h[r5], r1
  FFF78053  2E10              bra.b   loc_FFF78063  ; XREF OUT: 0xFFF78063:loc_FFF78063
loc_FFF78055:
  ; XREF IN: 0xFFF78065(Code_Near_Jump)
  FFF78055  0685140D          cmp     34h[r1].l, r4
  FFF78059  18                bne.s   loc_FFF78061  ; XREF OUT: 0xFFF78061:loc_FFF78061
  FFF7805A  A895              mov.l   8[r1], r5
  FFF7805C  6215              add     #1, r5
  FFF7805E  A095              mov.l   r5, 8[r1]
  FFF78060  02                rts
loc_FFF78061:
  ; XREF IN: 0xFFF78059(Code_Near_Jump)
  FFF78061  A999              mov.l   1Ch[r1], r1
loc_FFF78063:
  ; XREF IN: 0xFFF78053(Code_Near_Jump)
  FFF78063  6101              cmp     #0, r1
  FFF78065  21F0              bne.b   loc_FFF78055  ; XREF OUT: 0xFFF78055:loc_FFF78055
  FFF78067  02                rts
