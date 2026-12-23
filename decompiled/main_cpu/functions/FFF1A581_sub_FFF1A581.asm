; ============================================================================
; Function: sub_FFF1A581
; Address:  0xFFF1A581 - 0xFFF1A58D (size=12 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1A6D0 (sub_FFF1A6AC) [Code_Near_Call]
;   <- 0xFFF1A8DD (sub_FFF1A8D3) [Code_Near_Call]
; ============================================================================

sub_FFF1A581:
  ; XREF IN: 0xFFF1A6D0(Code_Near_Call), 0xFFF1A8DD(Code_Near_Call)
  FFF1A581  FB42F4AFF9FF      mov.l   #unk_FFF9AFF4, r4  ; XREF OUT: 0xFFF9AFF4:unk_FFF9AFF4
  FFF1A587  5B11              movu.b  r1, r1
  FFF1A589  FEC141            movu.b  [r1, r4], r1
  FFF1A58C  02                rts
