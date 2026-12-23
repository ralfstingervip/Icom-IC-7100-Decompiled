; ============================================================================
; Function: sub_FFF23A0C
; Address:  0xFFF23A0C - 0xFFF23A32 (size=38 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3711F (sub_FFF3711F) [Code_Near_Call]
; ============================================================================

sub_FFF23A0C:
  ; XREF IN: 0xFFF7FA24(Data_Offset)
  FFF23A0C  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF23A12  F456              btst    #6, [r5].b
  FFF23A14  FCDB22            scgeu.l r2
  FFF23A17  6611              mov.l   #1, r1
  FFF23A19  05063701          bsr.a   sub_FFF3711F  ; XREF OUT: 0xFFF3711F:sub_FFF3711F
  FFF23A1D  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF23A23  F456              btst    #6, [r5].b
  FFF23A25  1A                bne.s   loc_FFF23A2F  ; XREF OUT: 0xFFF23A2F:loc_FFF23A2F
  FFF23A26  6101              cmp     #0, r1
  FFF23A28  14                beq.s   loc_FFF23A2C  ; XREF OUT: 0xFFF23A2C:loc_FFF23A2C
  FFF23A29  6611              mov.l   #1, r1
  FFF23A2B  02                rts
loc_FFF23A2C:
  ; XREF IN: 0xFFF23A28(Code_Near_Jump)
  FFF23A2C  6621              mov.l   #2, r1
  FFF23A2E  02                rts
loc_FFF23A2F:
  ; XREF IN: 0xFFF23A25(Code_Near_Jump)
  FFF23A2F  6601              mov.l   #0, r1
  FFF23A31  02                rts
