; ============================================================================
; Function: sub_FFF1D6D6
; Address:  0xFFF1D6D6 - 0xFFF1D6DD (size=7 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0D0A3 (sub_FFF0D035) [Code_Near_Call]
;   <- 0xFFF2828F (sub_FFF28281) [Code_Near_Call]
; ============================================================================

sub_FFF1D6D6:
  ; XREF IN: 0xFFF0D0A3(Code_Near_Call), 0xFFF2828F(Code_Near_Call)
  FFF1D6D6  FB1280B4F9FF      mov.l   #unk_FFF9B480, r1  ; XREF OUT: 0xFFF9B480:unk_FFF9B480
  FFF1D6DC  02                rts
