; ============================================================================
; Function: sub_FFF4D105
; Address:  0xFFF4D105 - 0xFFF4D115 (size=16 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF59960 (sub_FFF59960) [Code_Near_Jump]
; ============================================================================

sub_FFF4D105:
  FFF4D105  5B22              movu.b  r2, r2
  FFF4D107  6102              cmp     #0, r2
  FFF4D109  14                beq.s   loc_FFF4D10D  ; XREF OUT: 0xFFF4D10D:loc_FFF4D10D
  FFF4D10A  6622              mov.l   #2, r2
  FFF4D10C  0B                bra.s   loc_FFF4D10F  ; XREF OUT: 0xFFF4D10F:loc_FFF4D10F
loc_FFF4D10D:
  ; XREF IN: 0xFFF4D109(Code_Near_Jump)
  FFF4D10D  6612              mov.l   #1, r2
loc_FFF4D10F:
  ; XREF IN: 0xFFF4D10C(Code_Near_Jump)
  FFF4D10F  5B11              movu.b  r1, r1
  FFF4D111  044FC800          bra.a   sub_FFF59960  ; XREF OUT: 0xFFF59960:sub_FFF59960
