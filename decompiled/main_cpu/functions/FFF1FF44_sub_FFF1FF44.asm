; ============================================================================
; Function: sub_FFF1FF44
; Address:  0xFFF1FF44 - 0xFFF1FF53 (size=15 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1FF53 (sub_FFF1FF53) [Code_Near_Call]
; ============================================================================

sub_FFF1FF44:
  ; XREF IN: 0xFFF7F7F4(Data_Offset)
  FFF1FF44  390F00            bsr.w   sub_FFF1FF53  ; XREF OUT: 0xFFF1FF53:sub_FFF1FF53
  FFF1FF47  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1FF4D  F456              btst    #6, [r5].b
  FFF1FF4F  FCDB10            sceq.l  r1
  FFF1FF52  02                rts
