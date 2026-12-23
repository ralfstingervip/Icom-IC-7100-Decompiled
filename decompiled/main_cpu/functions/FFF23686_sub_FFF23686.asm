; ============================================================================
; Function: sub_FFF23686
; Address:  0xFFF23686 - 0xFFF236AF (size=41 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF1AC5E (sub_FFF1AC5E) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
; ============================================================================

sub_FFF23686:
  ; XREF IN: 0xFFF23673(Data_Offset)
  FFF23686  FB520FD60000      mov.l   #byte_D60F, r5  ; XREF OUT: 0x0000D60F:byte_D60F
  FFF2368C  5851              movu.b  [r5], r1
  FFF2368E  6614              mov.l   #1, r4
  FFF23690  6623              mov.l   #2, r3
  FFF23692  6602              mov.l   #0, r2
  FFF23694  05CA75FF          bsr.a   sub_FFF1AC5E  ; XREF OUT: 0xFFF1AC5E:sub_FFF1AC5E
  FFF23698  FB520FD60000      mov.l   #byte_D60F, r5  ; XREF OUT: 0x0000D60F:byte_D60F
  FFF2369E  C351              mov.b   r1, [r5]
  FFF236A0  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF236A6  F054              bset    #4, [r5].b
  FFF236A8  053DBDFE          bsr.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
  FFF236AC  6601              mov.l   #0, r1
  FFF236AE  02                rts
