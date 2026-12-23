; ============================================================================
; Function: sub_FFF1F804
; Address:  0xFFF1F804 - 0xFFF1F80B (size=7 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF11A3B (sub_FFF11A3B) [Code_Near_Call]
; ============================================================================

sub_FFF1F804:
  ; XREF IN: 0xFFF7F704(Data_Offset)
  FFF1F804  053722FF          bsr.a   sub_FFF11A3B  ; XREF OUT: 0xFFF11A3B:sub_FFF11A3B
  FFF1F808  6641              mov.l   #4, r1
  FFF1F80A  02                rts
