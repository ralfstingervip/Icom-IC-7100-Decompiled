; ============================================================================
; Function: sub_FFF486BB
; Address:  0xFFF486BB - 0xFFF48752 (size=151 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF46168 (sub_FFF46159) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF48918 (sub_FFF48918) [Code_Near_Call]
;   -> 0xFFF4A2BD (sub_FFF4A2BD) [Code_Near_Call]
; ============================================================================

sub_FFF486BB:
  ; XREF IN: 0xFFF46168(Code_Near_Call)
  FFF486BB  6E68              pushm   r6-r8
  FFF486BD  FB82100B0000      mov.l   #byte_B10, r8  ; XREF OUT: 0x00000B10:byte_B10
  FFF486C3  ED8506            mov.l   18h[r8], r5
  FFF486C6  ED8704            mov.l   10h[r8], r7
  FFF486C9  ED8605            mov.l   14h[r8], r6
  FFF486CC  7405FFFFFF7F      cmp     #7FFFFFFFh, r5
  FFF486D2  2019              beq.b   loc_FFF486EB  ; XREF OUT: 0xFFF486EB:loc_FFF486EB
  FFF486D4  598403            movu.b  3[r8], r4
  FFF486D7  755433            cmp     #33h, r4 ; '3'
  FFF486DA  2111              bne.b   loc_FFF486EB  ; XREF OUT: 0xFFF486EB:loc_FFF486EB
  FFF486DC  FB42FC0B0000      mov.l   #byte_BFC, r4  ; XREF OUT: 0x00000BFC:byte_BFC
  FFF486E2  A24D              mov.l   r5, 24h[r4]
  FFF486E4  E78504            mov.l   r5, 10h[r8]
  FFF486E7  E78505            mov.l   r5, 14h[r8]
  FFF486EA  08                bra.s   loc_FFF486F2  ; XREF OUT: 0xFFF486F2:loc_FFF486F2
loc_FFF486EB:
  ; XREF IN: 0xFFF486D2(Code_Near_Jump), 0xFFF486DA(Code_Near_Jump)
  FFF486EB  F98204FFFFFF7F    mov.l   #7FFFFFFFh, 10h[r8]
loc_FFF486F2:
  ; XREF IN: 0xFFF486EA(Code_Near_Jump)
  FFF486F2  392602            bsr.w   sub_FFF48918  ; XREF OUT: 0xFFF48918:sub_FFF48918
  FFF486F5  6101              cmp     #0, r1
  FFF486F7  2111              bne.b   loc_FFF48708  ; XREF OUT: 0xFFF48708:loc_FFF48708
  FFF486F9  FB52FFFFFF7F      mov.l   #7FFFFFFFh, r5
  FFF486FF  E78506            mov.l   r5, 18h[r8]
  FFF48702  E78504            mov.l   r5, 10h[r8]
  FFF48705  E78505            mov.l   r5, 14h[r8]
loc_FFF48708:
  ; XREF IN: 0xFFF486F7(Code_Near_Jump)
  FFF48708  FB52D23F0000      mov.l   #byte_3FD2, r5  ; XREF OUT: 0x00003FD2:byte_3FD2
  FFF4870E  5C55              movu.w  [r5], r5
  FFF48710  6105              cmp     #0, r5
  FFF48712  212B              bne.b   loc_FFF4873D  ; XREF OUT: 0xFFF4873D:loc_FFF4873D
  FFF48714  FB42FC0B0000      mov.l   #byte_BFC, r4  ; XREF OUT: 0x00000BFC:byte_BFC
  FFF4871A  AA4D              mov.l   24h[r4], r5
  FFF4871C  7405FFFFFF7F      cmp     #7FFFFFFFh, r5
  FFF48722  200C              beq.b   loc_FFF4872E  ; XREF OUT: 0xFFF4872E:loc_FFF4872E
  FFF48724  F94209FFFFFF7F    mov.l   #7FFFFFFFh, 24h[r4]
  FFF4872B  39921B            bsr.w   sub_FFF4A2BD  ; XREF OUT: 0xFFF4A2BD:sub_FFF4A2BD
loc_FFF4872E:
  ; XREF IN: 0xFFF48722(Code_Near_Jump)
  FFF4872E  FB52FFFFFF7F      mov.l   #7FFFFFFFh, r5
  FFF48734  E78506            mov.l   r5, 18h[r8]
  FFF48737  E78504            mov.l   r5, 10h[r8]
  FFF4873A  E78505            mov.l   r5, 14h[r8]
loc_FFF4873D:
  ; XREF IN: 0xFFF48712(Code_Near_Jump)
  FFF4873D  06858605          cmp     14h[r8].l, r6
  FFF48741  15                beq.s   loc_FFF48746  ; XREF OUT: 0xFFF48746:loc_FFF48746
  FFF48742  F9840101          mov.b   #1, 1[r8]
loc_FFF48746:
  ; XREF IN: 0xFFF48741(Code_Near_Jump)
  FFF48746  06858704          cmp     10h[r8].l, r7
  FFF4874A  15                beq.s   loc_FFF4874F  ; XREF OUT: 0xFFF4874F:loc_FFF4874F
  FFF4874B  F9840201          mov.b   #1, 2[r8]
loc_FFF4874F:
  ; XREF IN: 0xFFF4874A(Code_Near_Jump)
  FFF4874F  3F6803            rtsd    #0Ch, r6-r8
