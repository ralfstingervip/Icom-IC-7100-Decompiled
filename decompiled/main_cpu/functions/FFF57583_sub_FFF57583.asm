; ============================================================================
; Function: sub_FFF57583
; Address:  0xFFF57583 - 0xFFF57599 (size=22 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF4D2CA (sub_FFF4D2B3) [Code_Near_Call]
;   <- 0xFFF4D755 (sub_FFF4D72C) [Code_Near_Call]
;   <- 0xFFF4D950 (sub_FFF4D907) [Code_Near_Call]
;   <- 0xFFF4DAB8 (sub_FFF4DA8B) [Code_Near_Call]
; ============================================================================

sub_FFF57583:
  ; XREF IN: 0xFFF4D2CA(Code_Near_Call), 0xFFF4D755(Code_Near_Call), 0xFFF4D950(Code_Near_Call), 0xFFF4DAB8(Code_Near_Call)
  FFF57583  5B23              movu.b  r2, r3
  FFF57585  6183              cmp     #8, r3
  FFF57587  2504              bleu.b  loc_FFF5758B  ; XREF OUT: 0xFFF5758B:loc_FFF5758B
  FFF57589  6683              mov.l   #8, r3
loc_FFF5758B:
  ; XREF IN: 0xFFF57587(Code_Near_Jump)
  FFF5758B  FB42B40F0000      mov.l   #byte_FB4, r4  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF57591  A8CD              mov.l   0Ch[r4], r5
  FFF57593  71527D            add     #7Dh, r5, r2 ; '}'
  FFF57596  7F8F              smovf
  FFF57598  02                rts
