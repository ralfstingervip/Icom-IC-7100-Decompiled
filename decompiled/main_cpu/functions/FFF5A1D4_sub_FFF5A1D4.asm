; ============================================================================
; Function: sub_FFF5A1D4
; Address:  0xFFF5A1D4 - 0xFFF5A1F0 (size=28 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF59FB1 (sub_FFF59FB1) [Code_Near_Call]
;   -> 0xFFF59D8B (sub_FFF59D8B) [Code_Near_Call]
;   -> 0xFFF5A1F0 (sub_FFF5A1F0) [Code_Near_Call]
; ============================================================================

sub_FFF5A1D4:
  FFF5A1D4  6E67              pushm   r6-r7
  FFF5A1D6  EF17              mov.l   r1, r7
  FFF5A1D8  5B26              movu.b  r2, r6
  FFF5A1DA  39D7FD            bsr.w   sub_FFF59FB1  ; XREF OUT: 0xFFF59FB1:sub_FFF59FB1
  FFF5A1DD  4716              cmp     r1, r6
  FFF5A1DF  280E              bge.b   loc_FFF5A1ED  ; XREF OUT: 0xFFF5A1ED:loc_FFF5A1ED
  FFF5A1E1  EF61              mov.l   r6, r1
  FFF5A1E3  39A8FB            bsr.w   sub_FFF59D8B  ; XREF OUT: 0xFFF59D8B:sub_FFF59D8B
  FFF5A1E6  EF12              mov.l   r1, r2
  FFF5A1E8  EF71              mov.l   r7, r1
  FFF5A1EA  390600            bsr.w   sub_FFF5A1F0  ; XREF OUT: 0xFFF5A1F0:sub_FFF5A1F0
loc_FFF5A1ED:
  ; XREF IN: 0xFFF5A1DF(Code_Near_Jump)
  FFF5A1ED  3F6702            rtsd    #8, r6-r7
