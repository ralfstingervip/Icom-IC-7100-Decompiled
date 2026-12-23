; ============================================================================
; Function: sub_FFF46298
; Address:  0xFFF46298 - 0xFFF462EB (size=83 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4619E (sub_FFF46159) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF462EB (sub_FFF462EB) [Code_Near_Call]
; ============================================================================

sub_FFF46298:
  ; XREF IN: 0xFFF4619E(Code_Near_Call)
  FFF46298  FB52BADC0000      mov.l   #byte_DCBA, r5  ; XREF OUT: 0x0000DCBA:byte_DCBA
  FFF4629E  F457              btst    #7, [r5].b
  FFF462A0  FCDB42            scgeu.l r4
  FFF462A3  714300            add     #0, r4, r3
  FFF462A6  2026              beq.b   loc_FFF462CC  ; XREF OUT: 0xFFF462CC:loc_FFF462CC
  FFF462A8  FB42B8DC0000      mov.l   #byte_DCB8, r4  ; XREF OUT: 0x0000DCB8:byte_DCB8
  FFF462AE  F446              btst    #6, [r4].b
  FFF462B0  211C              bne.b   loc_FFF462CC  ; XREF OUT: 0xFFF462CC:loc_FFF462CC
  FFF462B2  F05F              bclr    #7, [r5].b
  FFF462B4  393700            bsr.w   sub_FFF462EB  ; XREF OUT: 0xFFF462EB:sub_FFF462EB
  FFF462B7  FB52BADC0000      mov.l   #byte_DCBA, r5  ; XREF OUT: 0x0000DCBA:byte_DCBA
  FFF462BD  FB42B8DC0000      mov.l   #byte_DCB8, r4  ; XREF OUT: 0x0000DCB8:byte_DCB8
  FFF462C3  F457              btst    #7, [r5].b
  FFF462C5  FCDB52            scgeu.l r5
  FFF462C8  F046              bset    #6, [r4].b
  FFF462CA  EF53              mov.l   r5, r3
loc_FFF462CC:
  ; XREF IN: 0xFFF462A6(Code_Near_Jump), 0xFFF462B0(Code_Near_Jump)
  FFF462CC  6103              cmp     #0, r3
  FFF462CE  2114              bne.b   loc_FFF462E2  ; XREF OUT: 0xFFF462E2:loc_FFF462E2
  FFF462D0  FB52B8DC0000      mov.l   #byte_DCB8, r5  ; XREF OUT: 0x0000DCB8:byte_DCB8
  FFF462D6  F456              btst    #6, [r5].b
  FFF462D8  1A                bne.s   loc_FFF462E2  ; XREF OUT: 0xFFF462E2:loc_FFF462E2
  FFF462D9  FB52B9DC0000      mov.l   #byte_DCB9, r5  ; XREF OUT: 0x0000DCB9:byte_DCB9
  FFF462DF  F05E              bclr    #6, [r5].b
  FFF462E1  02                rts
loc_FFF462E2:
  ; XREF IN: 0xFFF462CE(Code_Near_Jump), 0xFFF462D8(Code_Near_Jump)
  FFF462E2  FB52B9DC0000      mov.l   #byte_DCB9, r5  ; XREF OUT: 0x0000DCB9:byte_DCB9
  FFF462E8  F056              bset    #6, [r5].b
  FFF462EA  02                rts
