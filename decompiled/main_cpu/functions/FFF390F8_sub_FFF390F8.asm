; ============================================================================
; Function: sub_FFF390F8
; Address:  0xFFF390F8 - 0xFFF39101 (size=9 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF2CE54 (sub_FFF2CE54) [Code_Near_Jump]
; ============================================================================

sub_FFF390F8:
  ; XREF IN: 0xFFF39105(Data_Offset)
  FFF390F8  39E6E2            bsr.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF390FB  6611              mov.l   #1, r1
  FFF390FD  04573DFF          bra.a   sub_FFF2CE54  ; XREF OUT: 0xFFF2CE54:sub_FFF2CE54
