; ============================================================================
; Function: sub_FFF34566
; Address:  0xFFF34566 - 0xFFF3457D (size=23 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF53762 (sub_FFF53762) [Code_Near_Call]
; ============================================================================

sub_FFF34566:
  ; XREF IN: 0xFFF7FC28(Data_Offset)
  FFF34566  7EA6              push.l  r6
  FFF34568  EF16              mov.l   r1, r6
  FFF3456A  05F8F101          bsr.a   sub_FFF53762  ; XREF OUT: 0xFFF53762:sub_FFF53762
  FFF3456E  6101              cmp     #0, r1
  FFF34570  1D                bne.s   loc_FFF34575  ; XREF OUT: 0xFFF34575:loc_FFF34575
  FFF34571  F86400            mov.b   #0, [r6]
  FFF34574  0C                bra.s   loc_FFF34578  ; XREF OUT: 0xFFF34578:loc_FFF34578
loc_FFF34575:
  ; XREF IN: 0xFFF34570(Code_Near_Jump)
  FFF34575  F86402            mov.b   #2, [r6]
loc_FFF34578:
  ; XREF IN: 0xFFF34574(Code_Near_Jump)
  FFF34578  6601              mov.l   #0, r1
  FFF3457A  3F6601            rtsd    #4, r6-r6
