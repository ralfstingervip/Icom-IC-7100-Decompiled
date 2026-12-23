; ============================================================================
; Function: sub_FFF23204
; Address:  0xFFF23204 - 0xFFF23213 (size=15 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF0E7D4 (sub_FFF0E7D4) [Code_Near_Call]
; ============================================================================

sub_FFF23204:
  ; XREF IN: 0xFFF231E5(Data_Offset)
  FFF23204  05D0B5FE          bsr.a   sub_FFF0E7D4  ; XREF OUT: 0xFFF0E7D4:sub_FFF0E7D4
  FFF23208  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF2320E  F054              bset    #4, [r5].b
  FFF23210  6631              mov.l   #3, r1
  FFF23212  02                rts
