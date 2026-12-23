; ============================================================================
; Function: sub_FFF70267
; Address:  0xFFF70267 - 0xFFF70273 (size=12 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF70968 (sub_FFF7095B) [Code_Near_Call]
; ============================================================================

sub_FFF70267:
  ; XREF IN: 0xFFF70968(Code_Near_Call)
  FFF70267  C312              mov.b   r2, [r1]
  FFF70269  772200FF00        and     #0FF00h, r2
  FFF7026E  6A82              shar    #8, r2
  FFF70270  801A              mov.b   r2, 1[r1]
  FFF70272  02                rts
