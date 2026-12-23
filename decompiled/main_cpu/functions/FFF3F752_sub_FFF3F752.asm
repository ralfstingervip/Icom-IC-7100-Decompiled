; ============================================================================
; Function: sub_FFF3F752
; Address:  0xFFF3F752 - 0xFFF3F77E (size=44 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF0EE9E (sub_FFF0EC95) [Code_Near_Call]
;   <- 0xFFF1401F (sub_FFF13F93) [Code_Near_Call]
;   <- 0xFFF1770A (sub_FFF1769D) [Code_Near_Call]
;   <- 0xFFF41D1B (sub_FFF41D0F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF29BAE (sub_FFF29BAE) [Code_Near_Call]
; ============================================================================

sub_FFF3F752:
  ; XREF IN: 0xFFF0EE9E(Code_Near_Call), 0xFFF1401F(Code_Near_Call), 0xFFF1770A(Code_Near_Call), 0xFFF41D1B(Code_Near_Call)
  FFF3F752  5B11              movu.b  r1, r1
  FFF3F754  755117            cmp     #17h, r1
  FFF3F757  2819              bge.b   loc_FFF3F770  ; XREF OUT: 0xFFF3F770:loc_FFF3F770
  FFF3F759  755112            cmp     #12h, r1
  FFF3F75C  291F              blt.b   loc_FFF3F77B  ; XREF OUT: 0xFFF3F77B:loc_FFF3F77B
  FFF3F75E  755116            cmp     #16h, r1
  FFF3F761  290C              blt.b   loc_FFF3F76D  ; XREF OUT: 0xFFF3F76D:loc_FFF3F76D
  FFF3F763  054BA4FE          bsr.a   sub_FFF29BAE  ; XREF OUT: 0xFFF29BAE:sub_FFF29BAE
  FFF3F767  6101              cmp     #0, r1
  FFF3F769  14                beq.s   loc_FFF3F76D  ; XREF OUT: 0xFFF3F76D:loc_FFF3F76D
  FFF3F76A  6621              mov.l   #2, r1
  FFF3F76C  02                rts
loc_FFF3F76D:
  ; XREF IN: 0xFFF3F761(Code_Near_Jump), 0xFFF3F769(Code_Near_Jump)
  FFF3F76D  6611              mov.l   #1, r1
  FFF3F76F  02                rts
loc_FFF3F770:
  ; XREF IN: 0xFFF3F757(Code_Near_Jump)
  FFF3F770  75511C            cmp     #1Ch, r1
  FFF3F773  2805              bge.b   loc_FFF3F778  ; XREF OUT: 0xFFF3F778:loc_FFF3F778
  FFF3F775  6631              mov.l   #3, r1
  FFF3F777  02                rts
loc_FFF3F778:
  ; XREF IN: 0xFFF3F773(Code_Near_Jump)
  FFF3F778  6641              mov.l   #4, r1
  FFF3F77A  02                rts
loc_FFF3F77B:
  ; XREF IN: 0xFFF3F75C(Code_Near_Jump)
  FFF3F77B  6601              mov.l   #0, r1
  FFF3F77D  02                rts
