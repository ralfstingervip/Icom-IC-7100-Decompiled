; ============================================================================
; Function: sub_FFF20093
; Address:  0xFFF20093 - 0xFFF200B9 (size=38 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF4B3A5 (sub_FFF4B3A5) [Code_Near_Call]
; ============================================================================

sub_FFF20093:
  ; XREF IN: 0xFFF7F834(Data_Offset)
  FFF20093  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF20099  F456              btst    #6, [r5].b
  FFF2009B  FCDB22            scgeu.l r2
  FFF2009E  6601              mov.l   #0, r1
  FFF200A0  0505B302          bsr.a   sub_FFF4B3A5  ; XREF OUT: 0xFFF4B3A5:sub_FFF4B3A5
  FFF200A4  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF200AA  F456              btst    #6, [r5].b
  FFF200AC  1A                bne.s   loc_FFF200B6  ; XREF OUT: 0xFFF200B6:loc_FFF200B6
  FFF200AD  6101              cmp     #0, r1
  FFF200AF  14                beq.s   loc_FFF200B3  ; XREF OUT: 0xFFF200B3:loc_FFF200B3
  FFF200B0  6611              mov.l   #1, r1
  FFF200B2  02                rts
loc_FFF200B3:
  ; XREF IN: 0xFFF200AF(Code_Near_Jump)
  FFF200B3  6621              mov.l   #2, r1
  FFF200B5  02                rts
loc_FFF200B6:
  ; XREF IN: 0xFFF200AC(Code_Near_Jump)
  FFF200B6  6601              mov.l   #0, r1
  FFF200B8  02                rts
