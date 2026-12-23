; ============================================================================
; Function: sub_FFF76E97
; Address:  0xFFF76E97 - 0xFFF76EA5 (size=14 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF76F0F (sub_FFF76EA5) [Code_Near_Call]
;   <- 0xFFF78C54 (sub_FFF78A9E) [Code_Near_Call]
;   <- 0xFFF78CE4 (sub_FFF78C7E) [Code_Near_Call]
;   <- 0xFFF78D8C (sub_FFF60D5A) [Code_Near_Call]
;   <- 0xFFF78DF2 (sub_FFF60D5A) [Code_Near_Call]
;   <- 0xFFF78F0C (sub_FFF78E48) [Code_Near_Call]
;   <- 0xFFF79092 (sub_FFF5FEE6) [Code_Near_Call]
;   <- 0xFFF79169 (sub_FFF790A0) [Code_Near_Call]
;   <- 0xFFF7926F (sub_FFF79182) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF76DE7 (sub_FFF76DE7) [Code_Near_Jump]
; ============================================================================

sub_FFF76E97:
  ; XREF IN: 0xFFF76F0F(Code_Near_Call), 0xFFF78C54(Code_Near_Call), 0xFFF78CE4(Code_Near_Call), 0xFFF78D8C(Code_Near_Call), 0xFFF78DF2(Code_Near_Call), 0xFFF78F0C(Code_Near_Call), 0xFFF79092(Code_Near_Call), 0xFFF79169(Code_Near_Call), ... (+1)
  FFF76E97  A89D              mov.l   0Ch[r1], r5
  FFF76E99  6105              cmp     #0, r5
  FFF76E9B  19                bne.s   loc_FFF76EA4  ; XREF OUT: 0xFFF76EA4:loc_FFF76EA4
  FFF76E9C  A915              mov.l   10h[r1], r5
  FFF76E9E  6105              cmp     #0, r5
  FFF76EA0  1C                bne.s   loc_FFF76EA4  ; XREF OUT: 0xFFF76EA4:loc_FFF76EA4
  FFF76EA1  3846FF            bra.w   sub_FFF76DE7  ; XREF OUT: 0xFFF76DE7:sub_FFF76DE7
loc_FFF76EA4:
  ; XREF IN: 0xFFF76E9B(Code_Near_Jump), 0xFFF76EA0(Code_Near_Jump)
  FFF76EA4  02                rts
