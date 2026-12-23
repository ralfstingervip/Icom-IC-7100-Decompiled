; ============================================================================
; Function: sub_FFF241F5
; Address:  0xFFF241F5 - 0xFFF2420F (size=26 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF167D7 (sub_FFF167D7) [Code_Near_Call]
;   -> 0xFFF145AE (sub_FFF145AE) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
; ============================================================================

sub_FFF241F5:
  ; XREF IN: 0xFFF7F9DC(Data_Offset)
  FFF241F5  05E225FF          bsr.a   sub_FFF167D7  ; XREF OUT: 0xFFF167D7:sub_FFF167D7
  FFF241F9  6611              mov.l   #1, r1
  FFF241FB  05B303FF          bsr.a   sub_FFF145AE  ; XREF OUT: 0xFFF145AE:sub_FFF145AE
  FFF241FF  05099C02          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF24203  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF24209  F456              btst    #6, [r5].b
  FFF2420B  FCDB10            sceq.l  r1
  FFF2420E  02                rts
