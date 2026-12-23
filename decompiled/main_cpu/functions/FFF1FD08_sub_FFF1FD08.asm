; ============================================================================
; Function: sub_FFF1FD08
; Address:  0xFFF1FD08 - 0xFFF1FD2E (size=38 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF6BD3E (sub_FFF6BD3E) [Code_Near_Call]
; ============================================================================

sub_FFF1FD08:
  ; XREF IN: 0xFFF7F7AC(Data_Offset)
  FFF1FD08  FB52D81A0100      mov.l   #byte_11AD8, r5  ; XREF OUT: 0x00011AD8:byte_11AD8
  FFF1FD0E  F457              btst    #7, [r5].b
  FFF1FD10  2012              beq.b   loc_FFF1FD22  ; XREF OUT: 0xFFF1FD22:loc_FFF1FD22
  FFF1FD12  F456              btst    #6, [r5].b
  FFF1FD14  210E              bne.b   loc_FFF1FD22  ; XREF OUT: 0xFFF1FD22:loc_FFF1FD22
  FFF1FD16  0528C004          bsr.a   sub_FFF6BD3E  ; XREF OUT: 0xFFF6BD3E:sub_FFF6BD3E
  FFF1FD1A  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1FD20  F054              bset    #4, [r5].b
loc_FFF1FD22:
  ; XREF IN: 0xFFF1FD10(Code_Near_Jump), 0xFFF1FD14(Code_Near_Jump)
  FFF1FD22  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1FD28  F456              btst    #6, [r5].b
  FFF1FD2A  FCDB10            sceq.l  r1
  FFF1FD2D  02                rts
