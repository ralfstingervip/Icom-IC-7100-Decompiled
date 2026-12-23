; ============================================================================
; Function: sub_FFF77FA9
; Address:  0xFFF77FA9 - 0xFFF77FD0 (size=39 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF78682 (sub_FFF78653) [Code_Near_Call]
;   <- 0xFFF796A1 (sub_FFF79684) [Code_Near_Call]
;   <- 0xFFF796E0 (sub_FFF796BD) [Code_Near_Call]
;   <- 0xFFF79720 (sub_FFF796FC) [Code_Near_Call]
;   <- 0xFFF797E8 (sub_FFF797BA) [Code_Near_Call]
; ============================================================================

sub_FFF77FA9:
  ; XREF IN: 0xFFF77FBF(Code_Near_Call), 0xFFF78682(Code_Near_Call), 0xFFF796A1(Code_Near_Call), 0xFFF796E0(Code_Near_Call), 0xFFF79720(Code_Near_Call), 0xFFF797E8(Code_Near_Call)
  FFF77FA9  6E67              pushm   r6-r7
  FFF77FAB  EF27              mov.l   r2, r7
  FFF77FAD  EF16              mov.l   r1, r6
  FFF77FAF  2E18              bra.b   loc_FFF77FC7  ; XREF OUT: 0xFFF77FC7:loc_FFF77FC7
loc_FFF77FB1:
  ; XREF IN: 0xFFF77FCB(Code_Near_Jump)
  FFF77FB1  EF61              mov.l   r6, r1
  FFF77FB3  068467            cmp     [r6].l, r7
  FFF77FB6  2017              beq.b   loc_FFF77FCD  ; XREF OUT: 0xFFF77FCD:loc_FFF77FCD
  FFF77FB8  A9E1              mov.l   18h[r6], r1
  FFF77FBA  6101              cmp     #0, r1
  FFF77FBC  11                beq.s   loc_FFF77FC5  ; XREF OUT: 0xFFF77FC5:loc_FFF77FC5
  FFF77FBD  EF72              mov.l   r7, r2
  FFF77FBF  39EAFF            bsr.w   sub_FFF77FA9  ; XREF OUT: 0xFFF77FA9:sub_FFF77FA9
  FFF77FC2  6101              cmp     #0, r1
  FFF77FC4  19                bne.s   loc_FFF77FCD  ; XREF OUT: 0xFFF77FCD:loc_FFF77FCD
loc_FFF77FC5:
  ; XREF IN: 0xFFF77FBC(Code_Near_Jump)
  FFF77FC5  A9EE              mov.l   1Ch[r6], r6
loc_FFF77FC7:
  ; XREF IN: 0xFFF77FAF(Code_Near_Jump)
  FFF77FC7  6601              mov.l   #0, r1
  FFF77FC9  6106              cmp     #0, r6
  FFF77FCB  21E6              bne.b   loc_FFF77FB1  ; XREF OUT: 0xFFF77FB1:loc_FFF77FB1
loc_FFF77FCD:
  ; XREF IN: 0xFFF77FB6(Code_Near_Jump), 0xFFF77FC4(Code_Near_Jump)
  FFF77FCD  3F6702            rtsd    #8, r6-r7
