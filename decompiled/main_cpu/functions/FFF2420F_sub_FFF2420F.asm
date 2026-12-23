; ============================================================================
; Function: sub_FFF2420F
; Address:  0xFFF2420F - 0xFFF24229 (size=26 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF16847 (sub_FFF16847) [Code_Near_Call]
;   -> 0xFFF145AE (sub_FFF145AE) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
; ============================================================================

sub_FFF2420F:
  ; XREF IN: 0xFFF7F9E4(Data_Offset)
  FFF2420F  053826FF          bsr.a   sub_FFF16847  ; XREF OUT: 0xFFF16847:sub_FFF16847
  FFF24213  6611              mov.l   #1, r1
  FFF24215  059903FF          bsr.a   sub_FFF145AE  ; XREF OUT: 0xFFF145AE:sub_FFF145AE
  FFF24219  05EF9B02          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF2421D  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF24223  F456              btst    #6, [r5].b
  FFF24225  FCDB10            sceq.l  r1
  FFF24228  02                rts
