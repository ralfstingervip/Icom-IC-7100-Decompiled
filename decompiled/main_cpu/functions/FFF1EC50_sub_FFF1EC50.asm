; ============================================================================
; Function: sub_FFF1EC50
; Address:  0xFFF1EC50 - 0xFFF1EC80 (size=48 bytes, chunks=1)
; Callers (215):
;   <- 0xFFF03543 (sub_FFF0352E) [Code_Near_Call]
;   <- 0xFFF035A7 (sub_FFF03592) [Code_Near_Call]
;   <- 0xFFF035DB (sub_FFF035C6) [Code_Near_Call]
;   <- 0xFFF0360F (sub_FFF035FA) [Code_Near_Call]
;   <- 0xFFF036A7 (sub_FFF03691) [Code_Near_Call]
;   <- 0xFFF0D66E (sub_FFF0D661) [Code_Near_Call]
;   <- 0xFFF0F23C (sub_FFF0F1D8) [Code_Near_Call]
;   <- 0xFFF0F251 (sub_FFF0F1D8) [Code_Near_Call]
;   <- 0xFFF0F263 (sub_FFF0F1D8) [Code_Near_Call]
;   <- 0xFFF0F318 (sub_FFF0F30B) [Code_Near_Call]
;   <- 0xFFF1ED27 (sub_FFF1ED0E) [Code_Near_Call]
;   <- 0xFFF1EDA8 (sub_FFF1ED86) [Code_Near_Call]
;   <- 0xFFF1EE41 (sub_FFF1EDFE) [Code_Near_Call]
;   <- 0xFFF1EE94 (sub_FFF1EE74) [Code_Near_Call]
;   <- 0xFFF1EF06 (sub_FFF1EEDF) [Code_Near_Call]
;   <- 0xFFF1EF9A (sub_FFF1EF3F) [Code_Near_Call]
;   <- 0xFFF1F004 (sub_FFF1EFDD) [Code_Near_Call]
;   <- 0xFFF1F072 (sub_FFF1F04E) [Code_Near_Call]
;   <- 0xFFF1F092 (sub_FFF1F04E) [Code_Near_Call]
;   <- 0xFFF1F141 (sub_FFF1F125) [Code_Near_Call]
;   <- 0xFFF1F15B (sub_FFF1F125) [Code_Near_Call]
;   <- 0xFFF1F1A3 (sub_FFF1F192) [Code_Near_Call]
;   <- 0xFFF1F223 (sub_FFF1F1F9) [Code_Near_Call]
;   <- 0xFFF1F24C (sub_FFF1F1F9) [Code_Near_Call]
;   <- 0xFFF1F2D4 (sub_FFF1F2A9) [Code_Near_Call]
;   <- 0xFFF1F331 (sub_FFF1F315) [Code_Near_Call]
;   <- 0xFFF1F3D4 (sub_FFF1F3A9) [Code_Near_Call]
;   <- 0xFFF1F44C (sub_FFF1F43F) [Code_Near_Call]
;   <- 0xFFF1F469 (sub_FFF1F45C) [Code_Near_Call]
;   <- 0xFFF1F65F (sub_FFF1F60A) [Code_Near_Call]
;   <- 0xFFF1F678 (sub_FFF1F667) [Code_Near_Call]
;   <- 0xFFF1F6D5 (sub_FFF1F69A) [Code_Near_Call]
;   <- 0xFFF1F703 (sub_FFF1F69A) [Code_Near_Call]
;   <- 0xFFF1F725 (sub_FFF1F69A) [Code_Near_Call]
;   <- 0xFFF1F936 (sub_FFF1F914) [Code_Near_Call]
;   <- 0xFFF1F9BF (sub_FFF1F9AE) [Code_Near_Call]
;   <- 0xFFF1FA0D (sub_FFF1F9CC) [Code_Near_Call]
;   <- 0xFFF1FA76 (sub_FFF1FA65) [Code_Near_Call]
;   <- 0xFFF1FBC1 (sub_FFF1FBA0) [Code_Near_Call]
;   <- 0xFFF1FBFD (sub_FFF1FBF0) [Code_Near_Call]
;   <- 0xFFF1FC2A (sub_FFF1FC19) [Code_Near_Call]
;   <- 0xFFF1FD00 (sub_FFF1FCB0) [Code_Near_Call]
;   <- 0xFFF1FDDE (sub_FFF1FD72) [Code_Near_Call]
;   <- 0xFFF1FE0C (sub_FFF1FDF3) [Code_Near_Call]
;   <- 0xFFF1FE1E (sub_FFF1FDF3) [Code_Near_Call]
;   <- 0xFFF1FE30 (sub_FFF1FDF3) [Code_Near_Call]
;   <- 0xFFF1FE9F (sub_FFF1FE8E) [Code_Near_Call]
;   <- 0xFFF1FEB5 (sub_FFF1FEA8) [Code_Near_Call]
;   <- 0xFFF1FEE7 (sub_FFF1FEC2) [Code_Near_Call]
;   <- 0xFFF1FF80 (sub_FFF1FF73) [Code_Near_Call]
;   ... (165 more callers)
; ============================================================================

sub_FFF1EC50:
  ; XREF IN: 0xFFF03543(Code_Near_Call), 0xFFF035A7(Code_Near_Call), 0xFFF035DB(Code_Near_Call), 0xFFF0360F(Code_Near_Call), 0xFFF036A7(Code_Near_Call), 0xFFF0D66E(Code_Near_Call), 0xFFF0F23C(Code_Near_Call), 0xFFF0F251(Code_Near_Call), ... (+207)
  FFF1EC50  FBF25C060000      mov.l   #byte_65C, r15  ; XREF OUT: 0x0000065C:byte_65C
  FFF1EC56  C7F301            mov.b   r3, 1[r15]
  FFF1EC59  FB3207AB0000      mov.l   #byte_AB07, r3  ; XREF OUT: 0x0000AB07:byte_AB07
  FFF1EC5F  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1EC65  C03F              mov.b   [r3], [r15]
  FFF1EC67  F057              bset    #7, [r5].b
  FFF1EC69  FB522BDA0000      mov.l   #byte_DA2B, r5  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF1EC6F  E7F101            mov.l   r1, 4[r15]
  FFF1EC72  E7F202            mov.l   r2, 8[r15]
  FFF1EC75  F9F50601          mov.w   #1, 0Ch[r15]
  FFF1EC79  C7F40E            mov.b   r4, 0Eh[r15]
  FFF1EC7C  3C5200            mov.b   #0, 2[r5]
  FFF1EC7F  02                rts
