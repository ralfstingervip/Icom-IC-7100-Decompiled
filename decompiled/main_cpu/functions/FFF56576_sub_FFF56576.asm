; ============================================================================
; Function: sub_FFF56576
; Address:  0xFFF56576 - 0xFFF56582 (size=12 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF30E41 (sub_FFF30DE9) [Code_Near_Call]
;   <- 0xFFF5B772 (sub_FFF5B74F) [Code_Near_Call]
;   <- 0xFFF5C21F (sub_FFF5C212) [Code_Near_Call]
;   <- 0xFFF5C256 (sub_FFF5C24B) [Code_Near_Call]
;   <- 0xFFF5C4E3 (sub_FFF5C4C1) [Code_Near_Call]
; ============================================================================

sub_FFF56576:
  ; XREF IN: 0xFFF30E41(Code_Near_Call), 0xFFF5B772(Code_Near_Call), 0xFFF5C21F(Code_Near_Call), 0xFFF5C256(Code_Near_Call), 0xFFF5C4E3(Code_Near_Call)
  FFF56576  FB4287D10000      mov.l   #byte_D187, r4  ; XREF OUT: 0x0000D187:byte_D187
  FFF5657C  C041              mov.b   [r4], [r1]
  FFF5657E  C14201            mov.b   1[r4], [r2]
  FFF56581  02                rts
