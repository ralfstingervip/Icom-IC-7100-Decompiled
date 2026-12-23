; ============================================================================
; Function: sub_FFF239E6
; Address:  0xFFF239E6 - 0xFFF23A0C (size=38 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3711F (sub_FFF3711F) [Code_Near_Call]
; ============================================================================

sub_FFF239E6:
  ; XREF IN: 0xFFF7FA1C(Data_Offset)
  FFF239E6  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF239EC  F456              btst    #6, [r5].b
  FFF239EE  FCDB22            scgeu.l r2
  FFF239F1  6601              mov.l   #0, r1
  FFF239F3  052C3701          bsr.a   sub_FFF3711F  ; XREF OUT: 0xFFF3711F:sub_FFF3711F
  FFF239F7  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF239FD  F456              btst    #6, [r5].b
  FFF239FF  1A                bne.s   loc_FFF23A09  ; XREF OUT: 0xFFF23A09:loc_FFF23A09
  FFF23A00  6101              cmp     #0, r1
  FFF23A02  14                beq.s   loc_FFF23A06  ; XREF OUT: 0xFFF23A06:loc_FFF23A06
  FFF23A03  6611              mov.l   #1, r1
  FFF23A05  02                rts
loc_FFF23A06:
  ; XREF IN: 0xFFF23A02(Code_Near_Jump)
  FFF23A06  6621              mov.l   #2, r1
  FFF23A08  02                rts
loc_FFF23A09:
  ; XREF IN: 0xFFF239FF(Code_Near_Jump)
  FFF23A09  6601              mov.l   #0, r1
  FFF23A0B  02                rts
