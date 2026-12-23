; ============================================================================
; Function: sub_FFF58F53
; Address:  0xFFF58F53 - 0xFFF58F84 (size=49 bytes, chunks=1)
; Callers (13):
;   <- 0xFFF4CEDE (sub_FFF4CEA3) [Code_Near_Call]
;   <- 0xFFF4CFE0 (sub_FFF4CF29) [Code_Near_Call]
;   <- 0xFFF4D07F (sub_FFF4D069) [Code_Near_Call]
;   <- 0xFFF4D0B3 (sub_FFF4D0A0) [Code_Near_Call]
;   <- 0xFFF518FE (sub_FFF518BD) [Code_Near_Call]
;   <- 0xFFF51B8C (sub_FFF51B28) [Code_Near_Call]
;   <- 0xFFF570CD (sub_FFF57094) [Code_Near_Call]
;   <- 0xFFF570DC (sub_FFF57094) [Code_Near_Call]
;   <- 0xFFF576D8 (sub_FFF576AD) [Code_Near_Call]
;   <- 0xFFF59013 (sub_FFF58FDE) [Code_Near_Call]
;   <- 0xFFF59527 (sub_FFF594E1) [Code_Near_Call]
;   <- 0xFFF595BB (sub_FFF595AA) [Code_Near_Call]
;   <- 0xFFF596BD (sub_FFF596B1) [Code_Near_Call]
; ============================================================================

sub_FFF58F53:
  ; XREF IN: 0xFFF4CEDE(Code_Near_Call), 0xFFF4CFE0(Code_Near_Call), 0xFFF4D07F(Code_Near_Call), 0xFFF4D0B3(Code_Near_Call), 0xFFF518FE(Code_Near_Call), 0xFFF51B8C(Code_Near_Call), 0xFFF570CD(Code_Near_Call), 0xFFF570DC(Code_Near_Call), ... (+5)
  FFF58F53  5F11              movu.w  r1, r1
  FFF58F55  FB426C430000      mov.l   #byte_436C, r4  ; XREF OUT: 0x0000436C:byte_436C
  FFF58F5B  754319            mov.l   #19h, r3
  FFF58F5E  06C441            cmp     [r4].uw, r1
  FFF58F61  2820              bge.b   loc_FFF58F81  ; XREF OUT: 0xFFF58F81:loc_FFF58F81
  FFF58F63  FB429FCE0000      mov.l   #byte_CE9F, r4  ; XREF OUT: 0x0000CE9F:byte_CE9F
loc_FFF58F69:
  ; XREF IN: 0xFFF58F7F(Code_Near_Jump)
  FFF58F69  FED345            movu.w  [r3, r4], r5
  FFF58F6C  7705FFFF00        cmp     #0FFFFh, r5
  FFF58F71  10                beq.s   loc_FFF58F79  ; XREF OUT: 0xFFF58F79:loc_FFF58F79
  FFF58F72  4715              cmp     r1, r5
  FFF58F74  2A05              bgt.b   loc_FFF58F79  ; XREF OUT: 0xFFF58F79:loc_FFF58F79
  FFF58F76  6013              sub     #1, r3
  FFF58F78  09                bra.s   loc_FFF58F81  ; XREF OUT: 0xFFF58F81:loc_FFF58F81
loc_FFF58F79:
  ; XREF IN: 0xFFF58F71(Code_Near_Jump), 0xFFF58F74(Code_Near_Jump)
  FFF58F79  6013              sub     #1, r3
  FFF58F7B  5B33              movu.b  r3, r3
  FFF58F7D  6103              cmp     #0, r3
  FFF58F7F  2AEA              bgt.b   loc_FFF58F69  ; XREF OUT: 0xFFF58F69:loc_FFF58F69
loc_FFF58F81:
  ; XREF IN: 0xFFF58F61(Code_Near_Jump), 0xFFF58F78(Code_Near_Jump)
  FFF58F81  5B31              movu.b  r3, r1
  FFF58F83  02                rts
