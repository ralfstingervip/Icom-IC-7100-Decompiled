; ============================================================================
; Function: sub_FFF232E9
; Address:  0xFFF232E9 - 0xFFF232F3 (size=10 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF39D98 (sub_FFF39D98) [Code_Near_Call]
; ============================================================================

sub_FFF232E9:
  ; XREF IN: 0xFFF232B9(Data_Offset)
  FFF232E9  05AF6A01          bsr.a   sub_FFF39D98  ; XREF OUT: 0xFFF39D98:sub_FFF39D98
  FFF232ED  6111              cmp     #1, r1
  FFF232EF  1B                bne.s   loc_FFF232F2  ; XREF OUT: 0xFFF232F2:loc_FFF232F2
  FFF232F0  6601              mov.l   #0, r1
loc_FFF232F2:
  ; XREF IN: 0xFFF232EF(Code_Near_Jump)
  FFF232F2  02                rts
