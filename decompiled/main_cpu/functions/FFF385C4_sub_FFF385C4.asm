; ============================================================================
; Function: sub_FFF385C4
; Address:  0xFFF385C4 - 0xFFF385CD (size=9 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF4B706 (sub_FFF4B706) [Code_Near_Jump]
; ============================================================================

sub_FFF385C4:
  ; XREF IN: 0xFFF385D1(Data_Offset)
  FFF385C4  391AEE            bsr.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF385C7  6611              mov.l   #1, r1
  FFF385C9  043D3101          bra.a   sub_FFF4B706  ; XREF OUT: 0xFFF4B706:sub_FFF4B706
