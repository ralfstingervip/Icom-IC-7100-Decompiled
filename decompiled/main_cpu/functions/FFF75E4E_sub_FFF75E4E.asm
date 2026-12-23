; ============================================================================
; Function: sub_FFF75E4E
; Address:  0xFFF75E4E - 0xFFF75F63 (size=277 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF761B6 (sub_FFF761A6) [Code_Near_Call]
;   <- 0xFFF7627E (sub_FFF761A6) [Code_Near_Call]
;   <- 0xFFF762C7 (sub_FFF762B6) [Code_Near_Call]
;   <- 0xFFF763AE (sub_FFF762B6) [Code_Near_Call]
;   <- 0xFFF763F8 (sub_FFF763C8) [Code_Near_Call]
;   <- 0xFFF76412 (sub_FFF763C8) [Code_Near_Call]
; ============================================================================

sub_FFF75E4E:
  ; XREF IN: 0xFFF761B6(Code_Near_Call), 0xFFF7627E(Code_Near_Call), 0xFFF762C7(Code_Near_Call), 0xFFF763AE(Code_Near_Call), 0xFFF763F8(Code_Near_Call), 0xFFF76412(Code_Near_Call)
  FFF75E4E  6E6D              pushm   r6-r13
  FFF75E50  EF4D              mov.l   r4, r13
  FFF75E52  ED1A07            mov.l   1Ch[r1], r10
  FFF75E55  EC14              mov.l   [r1], r4
  FFF75E57  EF3B              mov.l   r3, r11
  FFF75E59  EF29              mov.l   r2, r9
  FFF75E5B  EF17              mov.l   r1, r7
  FFF75E5D  EDAC03            mov.l   0Ch[r10], r12
  FFF75E60  A896              mov.l   8[r1], r6
  FFF75E62  EF48              mov.l   r4, r8
  FFF75E64  4724              cmp     r2, r4
  FFF75E66  240C              bgtu.b  loc_FFF75E72  ; XREF OUT: 0xFFF75E72:loc_FFF75E72
  FFF75E68  FF2586            add     r8, r6, r5
  FFF75E6B  4759              cmp     r5, r9
  FFF75E6D  2205              bgeu.b  loc_FFF75E72  ; XREF OUT: 0xFFF75E72:loc_FFF75E72
  FFF75E6F  38DD00            bra.w   loc_FFF75F4C  ; XREF OUT: 0xFFF75F4C:loc_FFF75F4C
loc_FFF75E72:
  ; XREF IN: 0xFFF75E66(Code_Near_Jump), 0xFFF75E6D(Code_Near_Jump)
  FFF75E72  FB32E02B0000      mov.l   #byte_2BE0, r3  ; XREF OUT: 0x00002BE0:byte_2BE0
  FFF75E78  EC35              mov.l   [r3], r5
  FFF75E7A  6105              cmp     #0, r5
  FFF75E7C  213F              bne.b   loc_FFF75EBB  ; XREF OUT: 0xFFF75EBB:loc_FFF75EBB
  FFF75E7E  A9F5              mov.l   18h[r7], r5
  FFF75E80  ED5F03            mov.l   0Ch[r5], r15
  FFF75E83  7EA6              push.l  r6
  FFF75E85  A8FD              mov.l   0Ch[r7], r5
  FFF75E87  ECA3              mov.l   [r10], r3
  FFF75E89  A97A              mov.l   14h[r7], r2
  FFF75E8B  A971              mov.l   10h[r7], r1
  FFF75E8D  4B43              add     r4, r3
  FFF75E8F  EF54              mov.l   r5, r4
  FFF75E91  7F1F              jsr     r15
  FFF75E93  6240              add     #4, sp
  FFF75E95  FB52E82B0000      mov.l   #byte_2BE8, r5  ; XREF OUT: 0x00002BE8:byte_2BE8
  FFF75E9B  EC54              mov.l   [r5], r4
  FFF75E9D  FB82E42B0000      mov.l   #byte_2BE4, r8  ; XREF OUT: 0x00002BE4:byte_2BE4
  FFF75EA3  4B64              add     r6, r4
  FFF75EA5  E354              mov.l   r4, [r5]
  FFF75EA7  EF45              mov.l   r4, r5
  FFF75EA9  7615FF00          mul     #0FFh, r5
  FFF75EAD  06A00985          divu    [r8].l, r5
  FFF75EB1  FB42DC2B0000      mov.l   #byte_2BDC, r4  ; XREF OUT: 0x00002BDC:byte_2BDC
  FFF75EB7  E345              mov.l   r5, [r4]
  FFF75EB9  2E10              bra.b   loc_FFF75EC9  ; XREF OUT: 0xFFF75EC9:loc_FFF75EC9
loc_FFF75EBB:
  ; XREF IN: 0xFFF75E7C(Code_Near_Jump)
  FFF75EBB  FB82E42B0000      mov.l   #byte_2BE4, r8  ; XREF OUT: 0x00002BE4:byte_2BE4
  FFF75EC1  EC85              mov.l   [r8], r5
  FFF75EC3  EF61              mov.l   r6, r1
  FFF75EC5  4B65              add     r6, r5
  FFF75EC7  E385              mov.l   r5, [r8]
loc_FFF75EC9:
  ; XREF IN: 0xFFF75EB9(Code_Near_Jump)
  FFF75EC9  4761              cmp     r6, r1
  FFF75ECB  3B9100            bne.w   loc_FFF75F5C  ; XREF OUT: 0xFFF75F5C:loc_FFF75F5C
  FFF75ECE  A8F9              mov.l   0Ch[r7], r1
  FFF75ED0  A87B              mov.l   4[r7], r3
  FFF75ED2  6602              mov.l   #0, r2
  FFF75ED4  7F88              sstr.b
  FFF75ED6  EF95              mov.l   r9, r5
  FFF75ED8  FC2765            divu    r6, r5
  FFF75EDB  4F65              mul     r6, r5
  FFF75EDD  EF58              mov.l   r5, r8
  FFF75EDF  610B              cmp     #0, r11
  FFF75EE1  2069              beq.b   loc_FFF75F4A  ; XREF OUT: 0xFFF75F4A:loc_FFF75F4A
loc_FFF75EE3:
  ; XREF IN: 0xFFF75F48(Code_Near_Jump)
  FFF75EE3  EC75              mov.l   [r7], r5
  FFF75EE5  4B65              add     r6, r5
  FFF75EE7  E375              mov.l   r5, [r7]
  FFF75EE9  4785              cmp     r8, r5
  FFF75EEB  225F              bgeu.b  loc_FFF75F4A  ; XREF OUT: 0xFFF75F4A:loc_FFF75F4A
  FFF75EED  FB32E02B0000      mov.l   #byte_2BE0, r3  ; XREF OUT: 0x00002BE0:byte_2BE0
  FFF75EF3  EC34              mov.l   [r3], r4
  FFF75EF5  6104              cmp     #0, r4
  FFF75EF7  213F              bne.b   loc_FFF75F36  ; XREF OUT: 0xFFF75F36:loc_FFF75F36
  FFF75EF9  A9F4              mov.l   18h[r7], r4
  FFF75EFB  ED4F03            mov.l   0Ch[r4], r15
  FFF75EFE  7EA6              push.l  r6
  FFF75F00  ECA3              mov.l   [r10], r3
  FFF75F02  A8FC              mov.l   0Ch[r7], r4
  FFF75F04  A97A              mov.l   14h[r7], r2
  FFF75F06  A971              mov.l   10h[r7], r1
  FFF75F08  4B53              add     r5, r3
  FFF75F0A  7F1F              jsr     r15
  FFF75F0C  6240              add     #4, sp
  FFF75F0E  FB52E82B0000      mov.l   #byte_2BE8, r5  ; XREF OUT: 0x00002BE8:byte_2BE8
  FFF75F14  EC54              mov.l   [r5], r4
  FFF75F16  FBB2E42B0000      mov.l   #byte_2BE4, r11  ; XREF OUT: 0x00002BE4:byte_2BE4
  FFF75F1C  4B64              add     r6, r4
  FFF75F1E  E354              mov.l   r4, [r5]
  FFF75F20  EF45              mov.l   r4, r5
  FFF75F22  7615FF00          mul     #0FFh, r5
  FFF75F26  06A009B5          divu    [r11].l, r5
  FFF75F2A  EF54              mov.l   r5, r4
  FFF75F2C  FB52DC2B0000      mov.l   #byte_2BDC, r5  ; XREF OUT: 0x00002BDC:byte_2BDC
  FFF75F32  E354              mov.l   r4, [r5]
  FFF75F34  2E10              bra.b   loc_FFF75F44  ; XREF OUT: 0xFFF75F44:loc_FFF75F44
loc_FFF75F36:
  ; XREF IN: 0xFFF75EF7(Code_Near_Jump)
  FFF75F36  FBB2E42B0000      mov.l   #byte_2BE4, r11  ; XREF OUT: 0x00002BE4:byte_2BE4
  FFF75F3C  ECB5              mov.l   [r11], r5
  FFF75F3E  EF61              mov.l   r6, r1
  FFF75F40  4B65              add     r6, r5
  FFF75F42  E3B5              mov.l   r5, [r11]
loc_FFF75F44:
  ; XREF IN: 0xFFF75F34(Code_Near_Jump)
  FFF75F44  4761              cmp     r6, r1
  FFF75F46  2116              bne.b   loc_FFF75F5C  ; XREF OUT: 0xFFF75F5C:loc_FFF75F5C
  FFF75F48  2E9B              bra.b   loc_FFF75EE3  ; XREF OUT: 0xFFF75EE3:loc_FFF75EE3
loc_FFF75F4A:
  ; XREF IN: 0xFFF75EE1(Code_Near_Jump), 0xFFF75EEB(Code_Near_Jump)
  FFF75F4A  E378              mov.l   r8, [r7]
loc_FFF75F4C:
  ; XREF IN: 0xFFF75E6F(Code_Near_Jump)
  FFF75F4C  A8FC              mov.l   0Ch[r7], r4
  FFF75F4E  4389              sub     r8, r9
  FFF75F50  FD62C9            shll    r12, r9
  FFF75F53  4B94              add     r9, r4
  FFF75F55  E3D4              mov.l   r4, [r13]
  FFF75F57  6601              mov.l   #0, r1
  FFF75F59  3F6D08            rtsd    #20h, r6-r13 ; ' '
loc_FFF75F5C:
  ; XREF IN: 0xFFF75ECB(Code_Near_Jump), 0xFFF75F46(Code_Near_Jump)
  FFF75F5C  FB1AFFB9          mov.l   #-4601h, r1
  FFF75F60  3F6D08            rtsd    #20h, r6-r13
