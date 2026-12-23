; ============================================================================
; Function: sub_FFF4D7DF
; Address:  0xFFF4D7DF - 0xFFF4D7FE (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF262E3 (sub_FFF261D8) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF57405 (sub_FFF57405) [Code_Near_Call]
;   -> 0xFFF58C53 (sub_FFF58C53) [Code_Near_Call]
;   -> 0xFFF5AE91 (sub_FFF5AE91) [Code_Near_Call]
; ============================================================================

sub_FFF4D7DF:
  ; XREF IN: 0xFFF262E3(Code_Near_Call)
  FFF4D7DF  05269C00          bsr.a   sub_FFF57405  ; XREF OUT: 0xFFF57405:sub_FFF57405
  FFF4D7E3  6111              cmp     #1, r1
  FFF4D7E5  16                beq.s   loc_FFF4D7EB  ; XREF OUT: 0xFFF4D7EB:loc_FFF4D7EB
  FFF4D7E6  6121              cmp     #2, r1
  FFF4D7E8  10                beq.s   loc_FFF4D7F0  ; XREF OUT: 0xFFF4D7F0:loc_FFF4D7F0
  FFF4D7E9  2E10              bra.b   loc_FFF4D7F9  ; XREF OUT: 0xFFF4D7F9:loc_FFF4D7F9
loc_FFF4D7EB:
  ; XREF IN: 0xFFF4D7E5(Code_Near_Jump)
  FFF4D7EB  0568B400          bsr.a   sub_FFF58C53  ; XREF OUT: 0xFFF58C53:sub_FFF58C53
  FFF4D7EF  0F                bra.s   loc_FFF4D7F6  ; XREF OUT: 0xFFF4D7F6:loc_FFF4D7F6
loc_FFF4D7F0:
  ; XREF IN: 0xFFF4D7E8(Code_Near_Jump)
  FFF4D7F0  6601              mov.l   #0, r1
  FFF4D7F2  059FD600          bsr.a   sub_FFF5AE91  ; XREF OUT: 0xFFF5AE91:sub_FFF5AE91
loc_FFF4D7F6:
  ; XREF IN: 0xFFF4D7EF(Code_Near_Jump)
  FFF4D7F6  EF15              mov.l   r1, r5
  FFF4D7F8  0B                bra.s   loc_FFF4D7FB  ; XREF OUT: 0xFFF4D7FB:loc_FFF4D7FB
loc_FFF4D7F9:
  ; XREF IN: 0xFFF4D7E9(Code_Near_Jump)
  FFF4D7F9  6605              mov.l   #0, r5
loc_FFF4D7FB:
  ; XREF IN: 0xFFF4D7F8(Code_Near_Jump)
  FFF4D7FB  EF51              mov.l   r5, r1
  FFF4D7FD  02                rts
