; ============================================================================
; Function: sub_FFF499A6
; Address:  0xFFF499A6 - 0xFFF49BDA (size=564 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF47AFD (sub_FFF47A83) [Code_Near_Call]
; Callees (26):
;   -> 0xFFF1AEBA (sub_FFF1AEBA) [Code_Near_Call]
;   -> 0xFFF44A63 (sub_FFF44A63) [Code_Near_Call]
;   -> 0xFFF44A42 (sub_FFF44A42) [Code_Near_Call]
;   -> 0xFFF44A6E (sub_FFF44A6E) [Code_Near_Call]
;   -> 0xFFF4F482 (sub_FFF4F482) [Code_Near_Call]
;   -> 0xFFF4F393 (sub_FFF4F393) [Code_Near_Call]
;   -> 0xFFF49BDA (sub_FFF49BDA) [Code_Near_Call]
;   -> 0xFFF49CAD (sub_FFF49CAD) [Code_Near_Call]
;   -> 0xFFF49CD3 (sub_FFF49CD3) [Code_Near_Call]
;   -> 0xFFF49D8A (sub_FFF49D8A) [Code_Near_Call]
;   -> 0xFFF49E23 (sub_FFF49E23) [Code_Near_Call]
;   -> 0xFFF49ECD (sub_FFF49ECD) [Code_Near_Call]
;   -> 0xFFF49F0F (sub_FFF49F0F) [Code_Near_Call]
;   -> 0xFFF49FA9 (sub_FFF49FA9) [Code_Near_Call]
;   -> 0xFFF4A051 (sub_FFF4A051) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF4A09D (sub_FFF4A09D) [Code_Near_Call]
;   -> 0xFFF4A0BF (sub_FFF4A0BF) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Call]
;   -> 0xFFF4A071 (sub_FFF4A071) [Code_Near_Call]
;   -> 0xFFF46A7B (sub_FFF46A7B) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
;   -> 0xFFF4A675 (sub_FFF4A675) [Code_Near_Call]
;   -> 0xFFF58381 (sub_FFF58381) [Code_Near_Call]
;   -> 0xFFF4B6C2 (sub_FFF4B6C2) [Code_Near_Call]
; ============================================================================

sub_FFF499A6:
  ; XREF IN: 0xFFF47AFD(Code_Near_Call)
  FFF499A6  6E6C              pushm   r6-r12
  FFF499A8  6040              sub     #4, sp
  FFF499AA  FB82B5E20000      mov.l   #byte_E2B5, r8  ; XREF OUT: 0x0000E2B5:byte_E2B5
  FFF499B0  718205            add     #5, r8, r2
  FFF499B3  EF01              mov.l   sp, r1
  FFF499B5  6643              mov.l   #4, r3
  FFF499B7  660C              mov.l   #0, r12
  FFF499B9  050115FD          bsr.a   sub_FFF1AEBA  ; XREF OUT: 0xFFF1AEBA:sub_FFF1AEBA
  FFF499BD  EFCA              mov.l   r12, r10
  FFF499BF  EFC9              mov.l   r12, r9
  FFF499C1  661B              mov.l   #1, r11
  FFF499C3  6101              cmp     #0, r1
  FFF499C5  3B1202            bne.w   loc_FFF49BD7  ; XREF OUT: 0xFFF49BD7:loc_FFF49BD7
  FFF499C8  059BB0FF          bsr.a   sub_FFF44A63  ; XREF OUT: 0xFFF44A63:sub_FFF44A63
  FFF499CC  66A6              mov.l   #0Ah, r6
  FFF499CE  FB72AC390000      mov.l   #byte_39AC, r7  ; XREF OUT: 0x000039AC:byte_39AC
  FFF499D4  0A                bra.s   loc_FFF499DE  ; XREF OUT: 0xFFF499DE:loc_FFF499DE
loc_FFF499D5:
  ; XREF IN: 0xFFF499E3(Code_Near_Jump)
  FFF499D5  FEC681            movu.b  [r6, r8], r1
  FFF499D8  6216              add     #1, r6
  FFF499DA  0568B0FF          bsr.a   sub_FFF44A42  ; XREF OUT: 0xFFF44A42:sub_FFF44A42
loc_FFF499DE:
  ; XREF IN: 0xFFF499D4(Code_Near_Jump)
  FFF499DE  5F66              movu.w  r6, r6
  FFF499E0  06C476            cmp     [r7].uw, r6
  FFF499E3  29F2              blt.b   loc_FFF499D5  ; XREF OUT: 0xFFF499D5:loc_FFF499D5
  FFF499E5  5806              movu.b  4+var_4[sp], r6
  FFF499E7  6C86              shll    #8, r6
  FFF499E9  490601            add     4+var_3[sp], r6
  FFF499EC  0582B0FF          bsr.a   sub_FFF44A6E  ; XREF OUT: 0xFFF44A6E:sub_FFF44A6E
  FFF499F0  FD7CD1FFFF00      xor     #0FFFFh, r1
  FFF499F6  5F66              movu.w  r6, r6
  FFF499F8  5F11              movu.w  r1, r1
  FFF499FA  4716              cmp     r1, r6
  FFF499FC  3BDB01            bne.w   loc_FFF49BD7  ; XREF OUT: 0xFFF49BD7:loc_FFF49BD7
  FFF499FF  05835A00          bsr.a   sub_FFF4F482  ; XREF OUT: 0xFFF4F482:sub_FFF4F482
  FFF49A03  6101              cmp     #0, r1
  FFF49A05  200F              beq.b   loc_FFF49A14  ; XREF OUT: 0xFFF49A14:loc_FFF49A14
  FFF49A07  5C75              movu.w  [r7], r5
  FFF49A09  71810A            add     #0Ah, r8, r1
  FFF49A0C  60A5              sub     #0Ah, r5
  FFF49A0E  5F52              movu.w  r5, r2
  FFF49A10  05835900          bsr.a   sub_FFF4F393  ; XREF OUT: 0xFFF4F393:sub_FFF4F393
loc_FFF49A14:
  ; XREF IN: 0xFFF49A05(Code_Near_Jump)
  FFF49A14  71810A            add     #0Ah, r8, r1
  FFF49A17  FB32910C0000      mov.l   #byte_C91, r3  ; XREF OUT: 0x00000C91:byte_C91
  FFF49A1D  FB22880C0000      mov.l   #byte_C88, r2  ; XREF OUT: 0x00000C88:byte_C88
  FFF49A23  EF16              mov.l   r1, r6
  FFF49A25  39B501            bsr.w   sub_FFF49BDA  ; XREF OUT: 0xFFF49BDA:sub_FFF49BDA
  FFF49A28  7551FF            cmp     #-1, r1
  FFF49A2B  3AA600            beq.w   loc_FFF49AD1  ; XREF OUT: 0xFFF49AD1:loc_FFF49AD1
  FFF49A2E  4B16              add     r1, r6
  FFF49A30  EF61              mov.l   r6, r1
  FFF49A32  397B02            bsr.w   sub_FFF49CAD  ; XREF OUT: 0xFFF49CAD:sub_FFF49CAD
  FFF49A35  7551FF            cmp     #-1, r1
  FFF49A38  3A9900            beq.w   loc_FFF49AD1  ; XREF OUT: 0xFFF49AD1:loc_FFF49AD1
  FFF49A3B  4B16              add     r1, r6
  FFF49A3D  FB229E0C0000      mov.l   #byte_C9E, r2  ; XREF OUT: 0x00000C9E:byte_C9E
  FFF49A43  EF61              mov.l   r6, r1
  FFF49A45  398E02            bsr.w   sub_FFF49CD3  ; XREF OUT: 0xFFF49CD3:sub_FFF49CD3
  FFF49A48  7551FF            cmp     #-1, r1
  FFF49A4B  3A8600            beq.w   loc_FFF49AD1  ; XREF OUT: 0xFFF49AD1:loc_FFF49AD1
  FFF49A4E  4B16              add     r1, r6
  FFF49A50  FB22A2E20000      mov.l   #byte_E2A2, r2  ; XREF OUT: 0x0000E2A2:byte_E2A2
  FFF49A56  EF61              mov.l   r6, r1
  FFF49A58  393203            bsr.w   sub_FFF49D8A  ; XREF OUT: 0xFFF49D8A:sub_FFF49D8A
  FFF49A5B  7551FF            cmp     #-1, r1
  FFF49A5E  2073              beq.b   loc_FFF49AD1  ; XREF OUT: 0xFFF49AD1:loc_FFF49AD1
  FFF49A60  4B16              add     r1, r6
  FFF49A62  FD3867            movu.b  [r6+], r7
  FFF49A65  FB22ABE20000      mov.l   #byte_E2AB, r2  ; XREF OUT: 0x0000E2AB:byte_E2AB
  FFF49A6B  EF61              mov.l   r6, r1
  FFF49A6D  39B603            bsr.w   sub_FFF49E23  ; XREF OUT: 0xFFF49E23:sub_FFF49E23
  FFF49A70  7551FF            cmp     #-1, r1
  FFF49A73  205E              beq.b   loc_FFF49AD1  ; XREF OUT: 0xFFF49AD1:loc_FFF49AD1
  FFF49A75  4B16              add     r1, r6
  FFF49A77  5862              movu.b  [r6], r2
  FFF49A79  FB32980C0000      mov.l   #byte_C98, r3  ; XREF OUT: 0x00000C98:byte_C98
  FFF49A7F  EF71              mov.l   r7, r1
  FFF49A81  394C04            bsr.w   sub_FFF49ECD  ; XREF OUT: 0xFFF49ECD:sub_FFF49ECD
  FFF49A84  6101              cmp     #0, r1
  FFF49A86  214B              bne.b   loc_FFF49AD1  ; XREF OUT: 0xFFF49AD1:loc_FFF49AD1
  FFF49A88  6216              add     #1, r6
  FFF49A8A  FB329C0C0000      mov.l   #byte_C9C, r3  ; XREF OUT: 0x00000C9C:byte_C9C
  FFF49A90  FB229A0C0000      mov.l   #byte_C9A, r2  ; XREF OUT: 0x00000C9A:byte_C9A
  FFF49A96  EF61              mov.l   r6, r1
  FFF49A98  397704            bsr.w   sub_FFF49F0F  ; XREF OUT: 0xFFF49F0F:sub_FFF49F0F
  FFF49A9B  7551FF            cmp     #-1, r1
  FFF49A9E  2033              beq.b   loc_FFF49AD1  ; XREF OUT: 0xFFF49AD1:loc_FFF49AD1
  FFF49AA0  4B16              add     r1, r6
  FFF49AA2  FB22940C0000      mov.l   #byte_C94, r2  ; XREF OUT: 0x00000C94:byte_C94
  FFF49AA8  EF61              mov.l   r6, r1
  FFF49AAA  39FF04            bsr.w   sub_FFF49FA9  ; XREF OUT: 0xFFF49FA9:sub_FFF49FA9
  FFF49AAD  EF1A              mov.l   r1, r10
  FFF49AAF  6699              mov.l   #9, r9
  FFF49AB1  6101              cmp     #0, r1
  FFF49AB3  1C                bne.s   loc_FFF49AB7  ; XREF OUT: 0xFFF49AB7:loc_FFF49AB7
  FFF49AB4  6689              mov.l   #8, r9
  FFF49AB6  0A                bra.s   loc_FFF49AC0  ; XREF OUT: 0xFFF49AC0:loc_FFF49AC0
loc_FFF49AB7:
  ; XREF IN: 0xFFF49AB3(Code_Near_Jump)
  FFF49AB7  7551FF            cmp     #-1, r1
  FFF49ABA  1C                bne.s   loc_FFF49ABE  ; XREF OUT: 0xFFF49ABE:loc_FFF49ABE
  FFF49ABB  6609              mov.l   #0, r9
  FFF49ABD  0B                bra.s   loc_FFF49AC0  ; XREF OUT: 0xFFF49AC0:loc_FFF49AC0
loc_FFF49ABE:
  ; XREF IN: 0xFFF49ABA(Code_Near_Jump)
  FFF49ABE  601A              sub     #1, r10
loc_FFF49AC0:
  ; XREF IN: 0xFFF49AB6(Code_Near_Jump), 0xFFF49ABD(Code_Near_Jump)
  FFF49AC0  6216              add     #1, r6
  FFF49AC2  EF61              mov.l   r6, r1
  FFF49AC4  398D05            bsr.w   sub_FFF4A051  ; XREF OUT: 0xFFF4A051:sub_FFF4A051
  FFF49AC7  7551FF            cmp     #-1, r1
  FFF49ACA  17                beq.s   loc_FFF49AD1  ; XREF OUT: 0xFFF49AD1:loc_FFF49AD1
  FFF49ACB  EF68              mov.l   r6, r8
  FFF49ACD  EF1C              mov.l   r1, r12
  FFF49ACF  660B              mov.l   #0, r11
loc_FFF49AD1:
  ; XREF IN: 0xFFF49A2B(Code_Near_Jump), 0xFFF49A38(Code_Near_Jump), 0xFFF49A4B(Code_Near_Jump), 0xFFF49A5E(Code_Near_Jump), 0xFFF49A73(Code_Near_Jump), 0xFFF49A86(Code_Near_Jump), 0xFFF49A9E(Code_Near_Jump), 0xFFF49ACA(Code_Near_Jump)
  FFF49AD1  610B              cmp     #0, r11
  FFF49AD3  3B0401            bne.w   loc_FFF49BD7  ; XREF OUT: 0xFFF49BD7:loc_FFF49BD7
  FFF49AD6  FB6214DD0000      mov.l   #byte_DD14, r6  ; XREF OUT: 0x0000DD14:byte_DD14
  FFF49ADC  EF62              mov.l   r6, r2
  FFF49ADE  FB12A2E20000      mov.l   #byte_E2A2, r1  ; XREF OUT: 0x0000E2A2:byte_E2A2
  FFF49AE4  754313            mov.l   #13h, r3
  FFF49AE7  05141B03          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF49AEB  6101              cmp     #0, r1
  FFF49AED  200F              beq.b   loc_FFF49AFC  ; XREF OUT: 0xFFF49AFC:loc_FFF49AFC
  FFF49AEF  EF61              mov.l   r6, r1
  FFF49AF1  FB22A2E20000      mov.l   #byte_E2A2, r2  ; XREF OUT: 0x0000E2A2:byte_E2A2
  FFF49AF7  754313            mov.l   #13h, r3
  FFF49AFA  7F8F              smovf
loc_FFF49AFC:
  ; XREF IN: 0xFFF49AED(Code_Near_Jump)
  FFF49AFC  05FBC1FE          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF49B00  EF62              mov.l   r6, r2
  FFF49B02  FB12510B0000      mov.l   #byte_B51, r1  ; XREF OUT: 0x00000B51:byte_B51
  FFF49B08  399505            bsr.w   sub_FFF4A09D  ; XREF OUT: 0xFFF4A09D:sub_FFF4A09D
  FFF49B0B  716209            add     #9, r6, r2
  FFF49B0E  FB125A0B0000      mov.l   #byte_B5A, r1  ; XREF OUT: 0x00000B5A:byte_B5A
  FFF49B14  39AB05            bsr.w   sub_FFF4A0BF  ; XREF OUT: 0xFFF4A0BF:sub_FFF4A0BF
  FFF49B17  05FDC1FE          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF49B1B  FB12480B0000      mov.l   #byte_B48, r1  ; XREF OUT: 0x00000B48:byte_B48
  FFF49B21  FB22880C0000      mov.l   #byte_C88, r2  ; XREF OUT: 0x00000C88:byte_C88
  FFF49B27  6693              mov.l   #9, r3
  FFF49B29  7F8F              smovf
  FFF49B2B  FB42640B0000      mov.l   #byte_B64, r4  ; XREF OUT: 0x00000B64:byte_B64
  FFF49B31  FBF2910C0000      mov.l   #byte_C91, r15  ; XREF OUT: 0x00000C91:byte_C91
  FFF49B37  D0F4              mov.w   [r15], [r4]
  FFF49B39  FB32660B0000      mov.l   #byte_B66, r3  ; XREF OUT: 0x00000B66:byte_B66
  FFF49B3F  FB42980C0000      mov.l   #byte_C98, r4  ; XREF OUT: 0x00000C98:byte_C98
  FFF49B45  D043              mov.w   [r4], [r3]
  FFF49B47  FB32880C0000      mov.l   #byte_C88, r3  ; XREF OUT: 0x00000C88:byte_C88
  FFF49B4D  FB42680B0000      mov.l   #byte_B68, r4  ; XREF OUT: 0x00000B68:byte_B68
  FFF49B53  D13409            mov.w   12h[r3], [r4]
  FFF49B56  D5340A01          mov.w   14h[r3], 2[r4]
  FFF49B5A  E5340301          mov.l   0Ch[r3], 4[r4]
  FFF49B5E  FB329B0B0000      mov.l   #byte_B9B, r3  ; XREF OUT: 0x00000B9B:byte_B9B
  FFF49B64  FB429E0C0000      mov.l   #byte_C9E, r4  ; XREF OUT: 0x00000C9E:byte_C9E
  FFF49B6A  E043              mov.l   [r4], [r3]
  FFF49B6C  FB12700B0000      mov.l   #byte_B70, r1  ; XREF OUT: 0x00000B70:byte_B70
  FFF49B72  75432B            mov.l   #2Bh, r3 ; '+'
  FFF49B75  754220            mov.l   #20h, r2 ; ' '
  FFF49B78  7F88              sstr.b
  FFF49B7A  6040              sub     #4, sp
  FFF49B7C  C309              mov.b   r9, 8+var_8[sp]
  FFF49B7E  FB12700B0000      mov.l   #byte_B70, r1  ; XREF OUT: 0x00000B70:byte_B70
  FFF49B84  EF82              mov.l   r8, r2
  FFF49B86  EFC3              mov.l   r12, r3
  FFF49B88  5BA4              movu.b  r10, r4
  FFF49B8A  39E704            bsr.w   sub_FFF4A071  ; XREF OUT: 0xFFF4A071:sub_FFF4A071
  FFF49B8D  6240              add     #4, sp
  FFF49B8F  FB52A5E10000      mov.l   #byte_E1A5, r5  ; XREF OUT: 0x0000E1A5:byte_E1A5
  FFF49B95  F053              bset    #3, [r5].b
  FFF49B97  FB42D43F0000      mov.l   #byte_3FD4, r4  ; XREF OUT: 0x00003FD4:byte_3FD4
  FFF49B9D  F849100E          mov.w   #0E10h, [r4]
  FFF49BA1  39DACE            bsr.w   sub_FFF46A7B  ; XREF OUT: 0xFFF46A7B:sub_FFF46A7B
  FFF49BA4  FB22D4E60000      mov.l   #byte_E6D4, r2  ; XREF OUT: 0x0000E6D4:byte_E6D4
  FFF49BAA  F82401            mov.b   #1, [r2]
  FFF49BAD  055B4200          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF49BB1  FB32D4E90000      mov.l   #byte_E9D4, r3  ; XREF OUT: 0x0000E9D4:byte_E9D4
  FFF49BB7  5835              movu.b  [r3], r5
  FFF49BB9  6105              cmp     #0, r5
  FFF49BBB  211C              bne.b   loc_FFF49BD7  ; XREF OUT: 0xFFF49BD7:loc_FFF49BD7
  FFF49BBD  F8341E            mov.b   #1Eh, [r3]
  FFF49BC0  39B50A            bsr.w   sub_FFF4A675  ; XREF OUT: 0xFFF4A675:sub_FFF4A675
  FFF49BC3  FB22D4E60000      mov.l   #byte_E6D4, r2  ; XREF OUT: 0x0000E6D4:byte_E6D4
  FFF49BC9  F82400            mov.b   #0, [r2]
  FFF49BCC  05B5E700          bsr.a   sub_FFF58381  ; XREF OUT: 0xFFF58381:sub_FFF58381
  FFF49BD0  05F21A00          bsr.a   sub_FFF4B6C2  ; XREF OUT: 0xFFF4B6C2:sub_FFF4B6C2
  FFF49BD4  3F6C08            rtsd    #20h, r6-r12 ; ' '
loc_FFF49BD7:
  ; XREF IN: 0xFFF499C5(Code_Near_Jump), 0xFFF499FC(Code_Near_Jump), 0xFFF49AD3(Code_Near_Jump), 0xFFF49BBB(Code_Near_Jump)
  FFF49BD7  3F6C08            rtsd    #20h, r6-r12
