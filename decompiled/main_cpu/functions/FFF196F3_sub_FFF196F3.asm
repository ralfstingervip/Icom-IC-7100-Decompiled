; ============================================================================
; Function: sub_FFF196F3
; Address:  0xFFF196F3 - 0xFFF19765 (size=114 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF18352 (sub_FFF1832D) [Code_Near_Call]
; ============================================================================

sub_FFF196F3:
  ; XREF IN: 0xFFF18352(Code_Near_Call)
  FFF196F3  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF196F9  594523            movu.b  23h[r4], r5
  FFF196FC  FB328C070000      mov.l   #byte_78C, r3  ; XREF OUT: 0x0000078C:byte_78C
  FFF19702  6105              cmp     #0, r5
  FFF19704  202B              beq.b   loc_FFF1972F  ; XREF OUT: 0xFFF1972F:loc_FFF1972F
  FFF19706  FB52ACD50000      mov.l   #byte_D5AC, r5  ; XREF OUT: 0x0000D5AC:byte_D5AC
  FFF1970C  F457              btst    #7, [r5].b
  FFF1970E  FCDB42            scgeu.l r4
  FFF19711  210E              bne.b   loc_FFF1971F  ; XREF OUT: 0xFFF1971F:loc_FFF1971F
  FFF19713  F455              btst    #5, [r5].b
  FFF19715  1A                bne.s   loc_FFF1971F  ; XREF OUT: 0xFFF1971F:loc_FFF1971F
  FFF19716  F13901            bclr    #1, 1[r3].b
  FFF19719  6602              mov.l   #0, r2
  FFF1971B  6611              mov.l   #1, r1
  FFF1971D  2E19              bra.b   loc_FFF19736  ; XREF OUT: 0xFFF19736:loc_FFF19736
loc_FFF1971F:
  ; XREF IN: 0xFFF19711(Code_Near_Jump), 0xFFF19715(Code_Near_Jump)
  FFF1971F  6104              cmp     #0, r4
  FFF19721  10                beq.s   loc_FFF19729  ; XREF OUT: 0xFFF19729:loc_FFF19729
  FFF19722  F455              btst    #5, [r5].b
  FFF19724  1D                bne.s   loc_FFF19729  ; XREF OUT: 0xFFF19729:loc_FFF19729
  FFF19725  F13101            bset    #1, 1[r3].b
  FFF19728  0A                bra.s   loc_FFF19732  ; XREF OUT: 0xFFF19732:loc_FFF19732
loc_FFF19729:
  ; XREF IN: 0xFFF19721(Code_Near_Jump), 0xFFF19724(Code_Near_Jump)
  FFF19729  F13901            bclr    #1, 1[r3].b
  FFF1972C  6612              mov.l   #1, r2
  FFF1972E  0E                bra.s   loc_FFF19734  ; XREF OUT: 0xFFF19734:loc_FFF19734
loc_FFF1972F:
  ; XREF IN: 0xFFF19704(Code_Near_Jump)
  FFF1972F  F13901            bclr    #1, 1[r3].b
loc_FFF19732:
  ; XREF IN: 0xFFF19728(Code_Near_Jump)
  FFF19732  6602              mov.l   #0, r2
loc_FFF19734:
  ; XREF IN: 0xFFF1972E(Code_Near_Jump)
  FFF19734  6601              mov.l   #0, r1
loc_FFF19736:
  ; XREF IN: 0xFFF1971D(Code_Near_Jump)
  FFF19736  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF1973C  F54702            btst    #7, 2[r4].b
  FFF1973F  FCDB52            scgeu.l r5
  FFF19742  4752              cmp     r5, r2
  FFF19744  210C              bne.b   loc_FFF19750  ; XREF OUT: 0xFFF19750:loc_FFF19750
  FFF19746  F54602            btst    #6, 2[r4].b
  FFF19749  FCDB52            scgeu.l r5
  FFF1974C  4751              cmp     r5, r1
  FFF1974E  2016              beq.b   loc_FFF19764  ; XREF OUT: 0xFFF19764:loc_FFF19764
loc_FFF19750:
  ; XREF IN: 0xFFF19744(Code_Near_Jump)
  FFF19750  7C02              btst    #0, r2
  FFF19752  FCFD4202          bmgeu   #7, 2[r4].b
  FFF19756  FB5280B90000      mov.l   #byte_B980, r5  ; XREF OUT: 0x0000B980:byte_B980
  FFF1975C  7C01              btst    #0, r1
  FFF1975E  FCF94202          bmgeu   #6, 2[r4].b
  FFF19762  F054              bset    #4, [r5].b
loc_FFF19764:
  ; XREF IN: 0xFFF1974E(Code_Near_Jump)
  FFF19764  02                rts
