; ============================================================================
; Function: sub_FFF56582
; Address:  0xFFF56582 - 0xFFF5658D (size=11 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF30E62 (sub_FFF30DE9) [Code_Near_Call]
;   <- 0xFFF3494D (sub_FFF34916) [Code_Near_Call]
;   <- 0xFFF54506 (sub_FFF544F5) [Code_Near_Jump]
;   <- 0xFFF5B836 (sub_FFF5B74F) [Code_Near_Call]
;   <- 0xFFF5C244 (sub_FFF5C212) [Code_Near_Call]
;   <- 0xFFF5C26A (sub_FFF5C24B) [Code_Near_Call]
;   <- 0xFFF5C621 (sub_FFF5C4C1) [Code_Near_Call]
; ============================================================================

sub_FFF56582:
  ; XREF IN: 0xFFF30E62(Code_Near_Call), 0xFFF3494D(Code_Near_Call), 0xFFF54506(Code_Near_Jump), 0xFFF5B836(Code_Near_Call), 0xFFF5C244(Code_Near_Call), 0xFFF5C26A(Code_Near_Call), 0xFFF5C621(Code_Near_Call)
  FFF56582  FB5287D10000      mov.l   #byte_D187, r5  ; XREF OUT: 0x0000D187:byte_D187
  FFF56588  C351              mov.b   r1, [r5]
  FFF5658A  805A              mov.b   r2, 1[r5]
  FFF5658C  02                rts
