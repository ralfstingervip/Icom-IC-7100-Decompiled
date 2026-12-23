; ============================================================================
; Function: sub_FFF1FF17
; Address:  0xFFF1FF17 - 0xFFF1FF26 (size=15 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1FF26 (sub_FFF1FF26) [Code_Near_Call]
; ============================================================================

sub_FFF1FF17:
  ; XREF IN: 0xFFF7F7EC(Data_Offset)
  FFF1FF17  390F00            bsr.w   sub_FFF1FF26  ; XREF OUT: 0xFFF1FF26:sub_FFF1FF26
  FFF1FF1A  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1FF20  F456              btst    #6, [r5].b
  FFF1FF22  FCDB10            sceq.l  r1
  FFF1FF25  02                rts
