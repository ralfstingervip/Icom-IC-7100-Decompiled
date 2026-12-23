; ============================================================================
; Function: sub_FFF241DB
; Address:  0xFFF241DB - 0xFFF241F5 (size=26 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF167FC (sub_FFF167FC) [Code_Near_Call]
;   -> 0xFFF145AE (sub_FFF145AE) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
; ============================================================================

sub_FFF241DB:
  ; XREF IN: 0xFFF7F9D4(Data_Offset)
  FFF241DB  052126FF          bsr.a   sub_FFF167FC  ; XREF OUT: 0xFFF167FC:sub_FFF167FC
  FFF241DF  6611              mov.l   #1, r1
  FFF241E1  05CD03FF          bsr.a   sub_FFF145AE  ; XREF OUT: 0xFFF145AE:sub_FFF145AE
  FFF241E5  05239C02          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF241E9  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF241EF  F456              btst    #6, [r5].b
  FFF241F1  FCDB10            sceq.l  r1
  FFF241F4  02                rts
