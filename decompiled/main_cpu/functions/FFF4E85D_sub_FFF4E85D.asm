; ============================================================================
; Function: sub_FFF4E85D
; Address:  0xFFF4E85D - 0xFFF4E8EF (size=146 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4ECE4 (sub_FFF4EBC0) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4DCA1 (sub_FFF4DCA1) [Code_Near_Call]
;   -> 0xFFF4DE39 (sub_FFF4DE39) [Code_Near_Call]
; ============================================================================

sub_FFF4E85D:
  ; XREF IN: 0xFFF4ECE4(Code_Near_Call)
  FFF4E85D  0544F4FF          bsr.a   sub_FFF4DCA1  ; XREF OUT: 0xFFF4DCA1:sub_FFF4DCA1
  FFF4E861  6181              cmp     #8, r1
  FFF4E863  3B8300            bne.w   loc_FFF4E8E6  ; XREF OUT: 0xFFF4E8E6:loc_FFF4E8E6
  FFF4E866  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF4E86C  F456              btst    #6, [r5].b
  FFF4E86E  2020              beq.b   loc_FFF4E88E  ; XREF OUT: 0xFFF4E88E:loc_FFF4E88E
  FFF4E870  FB423EC30000      mov.l   #byte_C33E, r4  ; XREF OUT: 0x0000C33E:byte_C33E
  FFF4E876  5845              movu.b  [r4], r5
  FFF4E878  6105              cmp     #0, r5
  FFF4E87A  210E              bne.b   loc_FFF4E888  ; XREF OUT: 0xFFF4E888:loc_FFF4E888
  FFF4E87C  FB52E3E90000      mov.l   #byte_E9E3, r5  ; XREF OUT: 0x0000E9E3:byte_E9E3
  FFF4E882  F450              btst    #0, [r5].b
  FFF4E884  2134              bne.b   loc_FFF4E8B8  ; XREF OUT: 0xFFF4E8B8:loc_FFF4E8B8
  FFF4E886  2E29              bra.b   loc_FFF4E8AF  ; XREF OUT: 0xFFF4E8AF:loc_FFF4E8AF
loc_FFF4E888:
  ; XREF IN: 0xFFF4E87A(Code_Near_Jump)
  FFF4E888  6125              cmp     #2, r5
  FFF4E88A  2025              beq.b   loc_FFF4E8AF  ; XREF OUT: 0xFFF4E8AF:loc_FFF4E8AF
  FFF4E88C  2E2C              bra.b   loc_FFF4E8B8  ; XREF OUT: 0xFFF4E8B8:loc_FFF4E8B8
loc_FFF4E88E:
  ; XREF IN: 0xFFF4E86E(Code_Near_Jump)
  FFF4E88E  FB52E3E90000      mov.l   #byte_E9E3, r5  ; XREF OUT: 0x0000E9E3:byte_E9E3
  FFF4E894  F451              btst    #1, [r5].b
  FFF4E896  2022              beq.b   loc_FFF4E8B8  ; XREF OUT: 0xFFF4E8B8:loc_FFF4E8B8
  FFF4E898  F450              btst    #0, [r5].b
  FFF4E89A  211E              bne.b   loc_FFF4E8B8  ; XREF OUT: 0xFFF4E8B8:loc_FFF4E8B8
  FFF4E89C  FB423EC30000      mov.l   #byte_C33E, r4  ; XREF OUT: 0x0000C33E:byte_C33E
  FFF4E8A2  B145              movu.b  4[r4], r5
  FFF4E8A4  6105              cmp     #0, r5
  FFF4E8A6  2012              beq.b   loc_FFF4E8B8  ; XREF OUT: 0xFFF4E8B8:loc_FFF4E8B8
  FFF4E8A8  0591F5FF          bsr.a   sub_FFF4DE39  ; XREF OUT: 0xFFF4DE39:sub_FFF4DE39
  FFF4E8AC  6101              cmp     #0, r1
  FFF4E8AE  1A                bne.s   loc_FFF4E8B8  ; XREF OUT: 0xFFF4E8B8:loc_FFF4E8B8
loc_FFF4E8AF:
  ; XREF IN: 0xFFF4E886(Code_Near_Jump), 0xFFF4E88A(Code_Near_Jump)
  FFF4E8AF  FB5202E70000      mov.l   #byte_E702, r5  ; XREF OUT: 0x0000E702:byte_E702
  FFF4E8B5  F057              bset    #7, [r5].b
  FFF4E8B7  09                bra.s   loc_FFF4E8C0  ; XREF OUT: 0xFFF4E8C0:loc_FFF4E8C0
loc_FFF4E8B8:
  ; XREF IN: 0xFFF4E884(Code_Near_Jump), 0xFFF4E88C(Code_Near_Jump), 0xFFF4E896(Code_Near_Jump), 0xFFF4E89A(Code_Near_Jump), 0xFFF4E8A6(Code_Near_Jump), 0xFFF4E8AE(Code_Near_Jump)
  FFF4E8B8  FB5202E70000      mov.l   #byte_E702, r5  ; XREF OUT: 0x0000E702:byte_E702
  FFF4E8BE  F05F              bclr    #7, [r5].b
loc_FFF4E8C0:
  ; XREF IN: 0xFFF4E8B7(Code_Near_Jump)
  FFF4E8C0  F457              btst    #7, [r5].b
  FFF4E8C2  FCDB52            scgeu.l r5
  FFF4E8C5  FB42ACD50000      mov.l   #byte_D5AC, r4  ; XREF OUT: 0x0000D5AC:byte_D5AC
  FFF4E8CB  EF52              mov.l   r5, r2
  FFF4E8CD  EF53              mov.l   r5, r3
  FFF4E8CF  F443              btst    #3, [r4].b
  FFF4E8D1  FCDB52            scgeu.l r5
  FFF4E8D4  4753              cmp     r5, r3
  FFF4E8D6  2018              beq.b   loc_FFF4E8EE  ; XREF OUT: 0xFFF4E8EE:loc_FFF4E8EE
  FFF4E8D8  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF4E8DE  F056              bset    #6, [r5].b
  FFF4E8E0  7C02              btst    #0, r2
  FFF4E8E2  FCEC42            bmgeu   #3, [r4].b
  FFF4E8E5  02                rts
loc_FFF4E8E6:
  ; XREF IN: 0xFFF4E863(Code_Near_Jump)
  FFF4E8E6  FB5202E70000      mov.l   #byte_E702, r5  ; XREF OUT: 0x0000E702:byte_E702
  FFF4E8EC  F05F              bclr    #7, [r5].b
loc_FFF4E8EE:
  ; XREF IN: 0xFFF4E8D6(Code_Near_Jump)
  FFF4E8EE  02                rts
