; ============================================================================
; Function: sub_FFF38DCF
; Address:  0xFFF38DCF - 0xFFF38DD8 (size=9 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2C74E (sub_FFF2C74E) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF38DCF:
  ; XREF IN: 0xFFF38DE4(Data_Offset)
  FFF38DCF  6611              mov.l   #1, r1
  FFF38DD1  057D39FF          bsr.a   sub_FFF2C74E  ; XREF OUT: 0xFFF2C74E:sub_FFF2C74E
  FFF38DD5  3809E6            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
