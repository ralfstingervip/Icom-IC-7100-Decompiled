; ============================================================================
; Function: sub_FFF229A8
; Address:  0xFFF229A8 - 0xFFF229AE (size=6 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF226EA (sub_FFF226EA) [Code_Near_Call]
; ============================================================================

sub_FFF229A8:
  ; XREF IN: 0xFFF2296A(Data_Offset)
  FFF229A8  3942FD            bsr.w   sub_FFF226EA  ; XREF OUT: 0xFFF226EA:sub_FFF226EA
  FFF229AB  6601              mov.l   #0, r1
  FFF229AD  02                rts
