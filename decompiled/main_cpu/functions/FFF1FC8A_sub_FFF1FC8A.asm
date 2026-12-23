; ============================================================================
; Function: sub_FFF1FC8A
; Address:  0xFFF1FC8A - 0xFFF1FCB0 (size=38 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF6BCEC (sub_FFF6BCEC) [Code_Near_Call]
; ============================================================================

sub_FFF1FC8A:
  ; XREF IN: 0xFFF7F79C(Data_Offset)
  FFF1FC8A  FB52D81A0100      mov.l   #byte_11AD8, r5  ; XREF OUT: 0x00011AD8:byte_11AD8
  FFF1FC90  F457              btst    #7, [r5].b
  FFF1FC92  2012              beq.b   loc_FFF1FCA4  ; XREF OUT: 0xFFF1FCA4:loc_FFF1FCA4
  FFF1FC94  F456              btst    #6, [r5].b
  FFF1FC96  210E              bne.b   loc_FFF1FCA4  ; XREF OUT: 0xFFF1FCA4:loc_FFF1FCA4
  FFF1FC98  0554C004          bsr.a   sub_FFF6BCEC  ; XREF OUT: 0xFFF6BCEC:sub_FFF6BCEC
  FFF1FC9C  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1FCA2  F054              bset    #4, [r5].b
loc_FFF1FCA4:
  ; XREF IN: 0xFFF1FC92(Code_Near_Jump), 0xFFF1FC96(Code_Near_Jump)
  FFF1FCA4  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1FCAA  F456              btst    #6, [r5].b
  FFF1FCAC  FCDB10            sceq.l  r1
  FFF1FCAF  02                rts
