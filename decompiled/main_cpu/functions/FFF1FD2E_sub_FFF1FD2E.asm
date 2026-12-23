; ============================================================================
; Function: sub_FFF1FD2E
; Address:  0xFFF1FD2E - 0xFFF1FD54 (size=38 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF28801 (sub_FFF28801) [Code_Near_Call]
;   -> 0xFFF6BD59 (sub_FFF6BD59) [Code_Near_Call]
; ============================================================================

sub_FFF1FD2E:
  ; XREF IN: 0xFFF7F7B4(Data_Offset)
  FFF1FD2E  FB52D81A0100      mov.l   #byte_11AD8, r5  ; XREF OUT: 0x00011AD8:byte_11AD8
  FFF1FD34  F457              btst    #7, [r5].b
  FFF1FD36  2012              beq.b   loc_FFF1FD48  ; XREF OUT: 0xFFF1FD48:loc_FFF1FD48
  FFF1FD38  F456              btst    #6, [r5].b
  FFF1FD3A  210E              bne.b   loc_FFF1FD48  ; XREF OUT: 0xFFF1FD48:loc_FFF1FD48
  FFF1FD3C  6602              mov.l   #0, r2
  FFF1FD3E  EF21              mov.l   r2, r1
  FFF1FD40  05C18A00          bsr.a   sub_FFF28801  ; XREF OUT: 0xFFF28801:sub_FFF28801
  FFF1FD44  0515C004          bsr.a   sub_FFF6BD59  ; XREF OUT: 0xFFF6BD59:sub_FFF6BD59
loc_FFF1FD48:
  ; XREF IN: 0xFFF1FD36(Code_Near_Jump), 0xFFF1FD3A(Code_Near_Jump)
  FFF1FD48  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1FD4E  F456              btst    #6, [r5].b
  FFF1FD50  FCDB10            sceq.l  r1
  FFF1FD53  02                rts
