; ============================================================================
; Function: sub_FFF1FEA8
; Address:  0xFFF1FEA8 - 0xFFF1FEBB (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF1FEA8:
  ; XREF IN: 0xFFF7F7DC(Data_Offset)
  FFF1FEA8  FB22BBFEF1FF      mov.l   #sub_FFF1FEBB, r2  ; XREF OUT: 0xFFF1FEBB:sub_FFF1FEBB
  FFF1FEAE  6604              mov.l   #0, r4
  FFF1FEB0  754325            mov.l   #25h, r3 ; '%'
  FFF1FEB3  EF21              mov.l   r2, r1
  FFF1FEB5  399BED            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1FEB8  6641              mov.l   #4, r1
  FFF1FEBA  02                rts
