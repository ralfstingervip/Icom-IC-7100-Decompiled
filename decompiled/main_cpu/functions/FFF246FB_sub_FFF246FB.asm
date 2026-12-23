; ============================================================================
; Function: sub_FFF246FB
; Address:  0xFFF246FB - 0xFFF247A4 (size=169 bytes, chunks=1)
; Callers (18):
;   <- 0xFFF18C51 (sub_FFF18C26) [Code_Near_Call]
;   <- 0xFFF18C71 (sub_FFF18C60) [Code_Near_Call]
;   <- 0xFFF1BE3B (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF1C185 (sub_FFF1C175) [Code_Near_Call]
;   <- 0xFFF1C1C7 (sub_FFF1C175) [Code_Near_Call]
;   <- 0xFFF1C1EE (sub_FFF1C175) [Code_Near_Call]
;   <- 0xFFF1C210 (sub_FFF1C175) [Code_Near_Call]
;   <- 0xFFF1C232 (sub_FFF1C175) [Code_Near_Call]
;   <- 0xFFF1C26F (sub_FFF1C24C) [Code_Near_Call]
;   <- 0xFFF1C2CE (sub_FFF1C280) [Code_Near_Call]
;   <- 0xFFF1CB37 (sub_FFF1CB2F) [Code_Near_Call]
;   <- 0xFFF1CE5D (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF1CEAA (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF246BB (sub_FFF2467D) [Code_Near_Call]
;   <- 0xFFF246DC (sub_FFF2467D) [Code_Near_Call]
;   <- 0xFFF28E66 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F98 (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF290F5 (sub_FFF28FBC) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF247A4 (sub_FFF247A4) [Code_Near_Call]
;   -> 0xFFF247B2 (sub_FFF247B2) [Code_Near_Call]
;   -> 0xFFF247C8 (sub_FFF247C8) [Code_Near_Call]
;   -> 0xFFF24930 (sub_FFF24930) [Code_Near_Call]
;   -> 0xFFF24804 (sub_FFF24804) [Code_Near_Call]
; ============================================================================

sub_FFF246FB:
  ; XREF IN: 0xFFF18C51(Code_Near_Call), 0xFFF18C71(Code_Near_Call), 0xFFF1BE3B(Code_Near_Call), 0xFFF1C185(Code_Near_Call), 0xFFF1C1C7(Code_Near_Call), 0xFFF1C1EE(Code_Near_Call), 0xFFF1C210(Code_Near_Call), 0xFFF1C232(Code_Near_Call), ... (+10)
  FFF246FB  6040              sub     #4, sp
  FFF246FD  FB4280B90000      mov.l   #byte_B980, r4  ; XREF OUT: 0x0000B980:byte_B980
  FFF24703  F441              btst    #1, [r4].b
  FFF24705  FCDB52            scgeu.l r5
  FFF24708  2133              bne.b   loc_FFF2473B  ; XREF OUT: 0xFFF2473B:loc_FFF2473B
  FFF2470A  C040              mov.b   [r4], 4+var_4[sp]
  FFF2470C  F406              btst    #6, [sp].b
  FFF2470E  16                beq.s   loc_FFF24714  ; XREF OUT: 0xFFF24714:loc_FFF24714
  FFF2470F  399500            bsr.w   sub_FFF247A4  ; XREF OUT: 0xFFF247A4:sub_FFF247A4
  FFF24712  2E29              bra.b   loc_FFF2473B  ; XREF OUT: 0xFFF2473B:loc_FFF2473B
loc_FFF24714:
  ; XREF IN: 0xFFF2470E(Code_Near_Jump)
  FFF24714  F407              btst    #7, [sp].b
  FFF24716  16                beq.s   loc_FFF2471C  ; XREF OUT: 0xFFF2471C:loc_FFF2471C
  FFF24717  399B00            bsr.w   sub_FFF247B2  ; XREF OUT: 0xFFF247B2:sub_FFF247B2
  FFF2471A  2E21              bra.b   loc_FFF2473B  ; XREF OUT: 0xFFF2473B:loc_FFF2473B
loc_FFF2471C:
  ; XREF IN: 0xFFF24716(Code_Near_Jump)
  FFF2471C  F405              btst    #5, [sp].b
  FFF2471E  16                beq.s   loc_FFF24724  ; XREF OUT: 0xFFF24724:loc_FFF24724
  FFF2471F  39A900            bsr.w   sub_FFF247C8  ; XREF OUT: 0xFFF247C8:sub_FFF247C8
  FFF24722  2E19              bra.b   loc_FFF2473B  ; XREF OUT: 0xFFF2473B:loc_FFF2473B
loc_FFF24724:
  ; XREF IN: 0xFFF2471E(Code_Near_Jump)
  FFF24724  F404              btst    #4, [sp].b
  FFF24726  2112              bne.b   loc_FFF24738  ; XREF OUT: 0xFFF24738:loc_FFF24738
  FFF24728  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF2472E  F450              btst    #0, [r5].b
  FFF24730  18                bne.s   loc_FFF24738  ; XREF OUT: 0xFFF24738:loc_FFF24738
  FFF24731  F403              btst    #3, [sp].b
  FFF24733  10                beq.s   loc_FFF2473B  ; XREF OUT: 0xFFF2473B:loc_FFF2473B
  FFF24734  39FC01            bsr.w   sub_FFF24930  ; XREF OUT: 0xFFF24930:sub_FFF24930
  FFF24737  0C                bra.s   loc_FFF2473B  ; XREF OUT: 0xFFF2473B:loc_FFF2473B
loc_FFF24738:
  ; XREF IN: 0xFFF24726(Code_Near_Jump), 0xFFF24730(Code_Near_Jump)
  FFF24738  39CC00            bsr.w   sub_FFF24804  ; XREF OUT: 0xFFF24804:sub_FFF24804
loc_FFF2473B:
  ; XREF IN: 0xFFF24708(Code_Near_Jump), 0xFFF24712(Code_Near_Jump), 0xFFF2471A(Code_Near_Jump), 0xFFF24722(Code_Near_Jump), 0xFFF24733(Code_Near_Jump), 0xFFF24737(Code_Near_Jump)
  FFF2473B  FB42F8AE0000      mov.l   #byte_AEF8, r4  ; XREF OUT: 0x0000AEF8:byte_AEF8
  FFF24741  5845              movu.b  [r4], r5
  FFF24743  6105              cmp     #0, r5
  FFF24745  2019              beq.b   loc_FFF2475E  ; XREF OUT: 0xFFF2475E:loc_FFF2475E
  FFF24747  6605              mov.l   #0, r5
  FFF24749  C345              mov.b   r5, [r4]
  FFF2474B  FB4219AB0000      mov.l   #byte_AB19, r4  ; XREF OUT: 0x0000AB19:byte_AB19
  FFF24751  C345              mov.b   r5, [r4]
  FFF24753  FB522BDA0000      mov.l   #byte_DA2B, r5  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF24759  3CD400            mov.b   #0, 14h[r5]
  FFF2475C  6701              rtsd    #1
loc_FFF2475E:
  ; XREF IN: 0xFFF24745(Code_Near_Jump)
  FFF2475E  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF24764  5A457E01          movu.b  17Eh[r4], r5
  FFF24768  6105              cmp     #0, r5
  FFF2476A  2026              beq.b   loc_FFF24790  ; XREF OUT: 0xFFF24790:loc_FFF24790
  FFF2476C  FB52A8B50000      mov.l   #byte_B5A8, r5  ; XREF OUT: 0x0000B5A8:byte_B5A8
  FFF24772  5855              movu.b  [r5], r5
  FFF24774  6135              cmp     #3, r5
  FFF24776  201A              beq.b   loc_FFF24790  ; XREF OUT: 0xFFF24790:loc_FFF24790
  FFF24778  FB422BDA0000      mov.l   #byte_DA2B, r4  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF2477E  B545              movu.b  14h[r4], r5
  FFF24780  755537            cmp     #37h, r5 ; '7'
  FFF24783  231F              bltu.b  loc_FFF247A2  ; XREF OUT: 0xFFF247A2:loc_FFF247A2
  FFF24785  FB4219AB0000      mov.l   #byte_AB19, r4  ; XREF OUT: 0x0000AB19:byte_AB19
  FFF2478B  F84401            mov.b   #1, [r4]
  FFF2478E  6701              rtsd    #1
loc_FFF24790:
  ; XREF IN: 0xFFF2476A(Code_Near_Jump), 0xFFF24776(Code_Near_Jump)
  FFF24790  FB522BDA0000      mov.l   #byte_DA2B, r5  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF24796  FB4219AB0000      mov.l   #byte_AB19, r4  ; XREF OUT: 0x0000AB19:byte_AB19
  FFF2479C  3CD400            mov.b   #0, 14h[r5]
  FFF2479F  F84400            mov.b   #0, [r4]
loc_FFF247A2:
  ; XREF IN: 0xFFF24783(Code_Near_Jump)
  FFF247A2  6701              rtsd    #1
