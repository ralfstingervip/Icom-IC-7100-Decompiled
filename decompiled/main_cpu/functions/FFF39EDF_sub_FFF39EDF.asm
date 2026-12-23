; ============================================================================
; Function: sub_FFF39EDF
; Address:  0xFFF39EDF - 0xFFF39EE5 (size=6 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF39DEA (sub_FFF39D9D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
; ============================================================================

sub_FFF39EDF:
  ; XREF IN: 0xFFF39DEA(Code_Near_Call)
  FFF39EDF  39AC02            bsr.w   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
  FFF39EE2  6611              mov.l   #1, r1
  FFF39EE4  02                rts
