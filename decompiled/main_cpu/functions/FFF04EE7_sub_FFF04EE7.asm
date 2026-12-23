; ============================================================================
; Function: sub_FFF04EE7
; Address:  0xFFF04EE7 - 0xFFF04EFA (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF42681 (sub_FFF42681) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF42CCD (sub_FFF42CCD) [Code_Near_Call]
;   -> 0xFFF04EFA (sub_FFF04EFA) [Code_Near_Call]
;   -> 0xFFF050B5 (sub_FFF050B5) [Code_Near_Call]
;   -> 0xFFF05360 (sub_FFF05360) [Code_Near_Call]
;   -> 0xFFF05171 (sub_FFF05171) [Code_Near_Call]
;   -> 0xFFF053E5 (sub_FFF053E5) [Code_Near_Jump]
; ============================================================================

sub_FFF04EE7:
  ; XREF IN: 0xFFF42681(Code_Near_Call)
  FFF04EE7  05E6DD03          bsr.a   sub_FFF42CCD  ; XREF OUT: 0xFFF42CCD:sub_FFF42CCD
  FFF04EEB  390F00            bsr.w   sub_FFF04EFA  ; XREF OUT: 0xFFF04EFA:sub_FFF04EFA
  FFF04EEE  39C701            bsr.w   sub_FFF050B5  ; XREF OUT: 0xFFF050B5:sub_FFF050B5
  FFF04EF1  396F04            bsr.w   sub_FFF05360  ; XREF OUT: 0xFFF05360:sub_FFF05360
  FFF04EF4  397D02            bsr.w   sub_FFF05171  ; XREF OUT: 0xFFF05171:sub_FFF05171
  FFF04EF7  38EE04            bra.w   sub_FFF053E5  ; XREF OUT: 0xFFF053E5:sub_FFF053E5
