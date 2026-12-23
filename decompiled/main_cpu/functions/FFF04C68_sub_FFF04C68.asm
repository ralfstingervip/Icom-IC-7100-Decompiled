; ============================================================================
; Function: sub_FFF04C68
; Address:  0xFFF04C68 - 0xFFF04C76 (size=14 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF04C80 (sub_FFF04C76) [Code_Near_Call]
;   <- 0xFFF36641 (sub_FFF36631) [Code_Near_Call]
;   <- 0xFFF3665C (sub_FFF36673) [Code_Near_Call]
;   <- 0xFFF3669B (sub_FFF36683) [Code_Near_Call]
;   <- 0xFFF36757 (sub_FFF36740) [Code_Near_Call]
;   <- 0xFFF3E8D4 (sub_FFF3E8BD) [Code_Near_Jump]
; ============================================================================

sub_FFF04C68:
  ; XREF IN: 0xFFF04C80(Code_Near_Call), 0xFFF36641(Code_Near_Call), 0xFFF3665C(Code_Near_Call), 0xFFF3669B(Code_Near_Call), 0xFFF36757(Code_Near_Call), 0xFFF3E8D4(Code_Near_Jump)
  FFF04C68  5B11              movu.b  r1, r1
  FFF04C6A  FB52DC73F8FF      mov.l   #unk_FFF873DC, r5  ; XREF OUT: 0xFFF873DC:unk_FFF873DC
  FFF04C70  6C41              shll    #4, r1
  FFF04C72  FEC151            movu.b  [r1, r5], r1
  FFF04C75  02                rts
