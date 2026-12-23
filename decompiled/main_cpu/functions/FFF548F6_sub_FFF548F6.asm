; ============================================================================
; Function: sub_FFF548F6
; Address:  0xFFF548F6 - 0xFFF54920 (size=42 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF117B2 (sub_FFF1178D) [Code_Near_Call]
;   <- 0xFFF30E9D (sub_FFF30DE9) [Code_Near_Call]
;   <- 0xFFF30F53 (sub_FFF30F0D) [Code_Near_Call]
;   <- 0xFFF3B677 (sub_FFF3B63F) [Code_Near_Call]
;   <- 0xFFF51E63 (sub_FFF51DE2) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4311E (sub_FFF4311E) [Code_Near_Call]
;   -> 0xFFF43139 (sub_FFF43139) [Code_Near_Jump]
; ============================================================================

sub_FFF548F6:
  ; XREF IN: 0xFFF117B2(Code_Near_Call), 0xFFF30E9D(Code_Near_Call), 0xFFF30F53(Code_Near_Call), 0xFFF3B677(Code_Near_Call), 0xFFF51E63(Code_Near_Call)
  FFF548F6  6E67              pushm   r6-r7
  FFF548F8  EF27              mov.l   r2, r7
  FFF548FA  EF16              mov.l   r1, r6
  FFF548FC  0522E8FE          bsr.a   sub_FFF4311E  ; XREF OUT: 0xFFF4311E:sub_FFF4311E
  FFF54900  FB427C0F0000      mov.l   #byte_F7C, r4  ; XREF OUT: 0x00000F7C:byte_F7C
  FFF54906  F9442701          mov.b   #1, 27h[r4]
  FFF5490A  FB42A40F0000      mov.l   #byte_FA4, r4  ; XREF OUT: 0x00000FA4:byte_FA4
  FFF54910  E064              mov.l   [r6], [r4]
  FFF54912  FB42A80F0000      mov.l   #byte_FA8, r4  ; XREF OUT: 0x00000FA8:byte_FA8
  FFF54918  E074              mov.l   [r7], [r4]
  FFF5491A  6F67              popm    r6-r7
  FFF5491C  041DE8FE          bra.a   sub_FFF43139  ; XREF OUT: 0xFFF43139:sub_FFF43139
