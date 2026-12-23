; ============================================================================
; Function: sub_FFF34ABE
; Address:  0xFFF34ABE - 0xFFF34ACC (size=14 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3BCB0 (sub_FFF3BC8B) [Code_Near_Call]
;   <- 0xFFF3BCFE (sub_FFF3BCC8) [Code_Near_Call]
; ============================================================================

sub_FFF34ABE:
  ; XREF IN: 0xFFF3BCB0(Code_Near_Call), 0xFFF3BCFE(Code_Near_Call)
  FFF34ABE  5B15              movu.b  r1, r5
  FFF34AC0  FB42F455F8FF      mov.l   #unk_FFF855F4, r4  ; XREF OUT: 0xFFF855F4:unk_FFF855F4
  FFF34AC6  63C5              mul     #0Ch, r5
  FFF34AC8  FEC541            movu.b  [r5, r4], r1
  FFF34ACB  02                rts
