; ============================================================================
; Function: sub_FFF1FA15
; Address:  0xFFF1FA15 - 0xFFF1FA3D (size=40 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2C025 (sub_FFF2C025) [Code_Near_Call]
; ============================================================================

sub_FFF1FA15:
  ; XREF IN: 0xFFF7F72C(Data_Offset)
  FFF1FA15  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1FA1B  F456              btst    #6, [r5].b
  FFF1FA1D  FCDB32            scgeu.l r3
  FFF1FA20  6602              mov.l   #0, r2
  FFF1FA22  6611              mov.l   #1, r1
  FFF1FA24  0501C600          bsr.a   sub_FFF2C025  ; XREF OUT: 0xFFF2C025:sub_FFF2C025
  FFF1FA28  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1FA2E  F456              btst    #6, [r5].b
  FFF1FA30  1A                bne.s   loc_FFF1FA3A  ; XREF OUT: 0xFFF1FA3A:loc_FFF1FA3A
  FFF1FA31  6101              cmp     #0, r1
  FFF1FA33  14                beq.s   loc_FFF1FA37  ; XREF OUT: 0xFFF1FA37:loc_FFF1FA37
  FFF1FA34  6611              mov.l   #1, r1
  FFF1FA36  02                rts
loc_FFF1FA37:
  ; XREF IN: 0xFFF1FA33(Code_Near_Jump)
  FFF1FA37  6621              mov.l   #2, r1
  FFF1FA39  02                rts
loc_FFF1FA3A:
  ; XREF IN: 0xFFF1FA30(Code_Near_Jump)
  FFF1FA3A  6601              mov.l   #0, r1
  FFF1FA3C  02                rts
