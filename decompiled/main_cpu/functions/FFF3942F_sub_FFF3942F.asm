; ============================================================================
; Function: sub_FFF3942F
; Address:  0xFFF3942F - 0xFFF39438 (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF264A5 (sub_FFF2649D) [Code_Near_Call]
;   <- 0xFFF6671B (sub_FFF665E6) [Code_Near_Call]
; ============================================================================

sub_FFF3942F:
  ; XREF IN: 0xFFF264A5(Code_Near_Call), 0xFFF6671B(Code_Near_Call)
  FFF3942F  FB4210D90000      mov.l   #byte_D910, r4  ; XREF OUT: 0x0000D910:byte_D910
  FFF39435  5841              movu.b  [r4], r1
  FFF39437  02                rts
