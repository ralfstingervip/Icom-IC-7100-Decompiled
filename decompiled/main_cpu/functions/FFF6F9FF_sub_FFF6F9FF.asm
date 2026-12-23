; ============================================================================
; Function: sub_FFF6F9FF
; Address:  0xFFF6F9FF - 0xFFF6FB92 (size=403 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6F601 (sub_FFF6F593) [Code_Near_Call]
; Callees (11):
;   -> 0xFFF6DD9D (sub_FFF6DD9D) [Code_Near_Call]
;   -> 0xFFF6C9E2 (sub_FFF6C9E2) [Code_Near_Call]
;   -> 0xFFF6CA56 (sub_FFF6CA56) [Code_Near_Call]
;   -> 0xFFF6CB3E (sub_FFF6CB3E) [Code_Near_Call]
;   -> 0xFFF6CA9C (sub_FFF6CA9C) [Code_Near_Call]
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF6DE4D (sub_FFF6DE4D) [Code_Near_Call]
;   -> 0xFFF6DE71 (sub_FFF6DE71) [Code_Near_Call]
;   -> 0xFFF6DDA4 (sub_FFF6DDA4) [Code_Near_Call]
;   -> 0xFFF6FC00 (sub_FFF6FC00) [Code_Near_Call]
;   -> 0xFFF6FD12 (sub_FFF6FD12) [Code_Near_Call]
; ============================================================================

sub_FFF6F9FF:
  ; XREF IN: 0xFFF6F601(Code_Near_Call)
  FFF6F9FF  6E6D              pushm   r6-r13
  FFF6FA01  6040              sub     #4, sp
  FFF6FA03  FB4298270100      mov.l   #byte_12798, r4  ; XREF OUT: 0x00012798:byte_12798
  FFF6FA09  F84402            mov.b   #2, [r4]
  FFF6FA0C  EF1A              mov.l   r1, r10
  FFF6FA0E  660B              mov.l   #0, r11
  FFF6FA10  058DE3FF          bsr.a   sub_FFF6DD9D  ; XREF OUT: 0xFFF6DD9D:sub_FFF6DD9D
  FFF6FA14  FB92682A0000      mov.l   #byte_2A68, r9  ; XREF OUT: 0x00002A68:byte_2A68
  FFF6FA1A  EFB7              mov.l   r11, r7
  FFF6FA1C  EF18              mov.l   r1, r8
  FFF6FA1E  F496              btst    #6, [r9].b
  FFF6FA20  2036              beq.b   loc_FFF6FA56  ; XREF OUT: 0xFFF6FA56:loc_FFF6FA56
  FFF6FA22  FBF20AC40000      mov.l   #byte_C40A, r15  ; XREF OUT: 0x0000C40A:byte_C40A
  FFF6FA28  58F5              movu.b  [r15], r5
  FFF6FA2A  EF81              mov.l   r8, r1
  FFF6FA2C  6105              cmp     #0, r5
  FFF6FA2E  16                beq.s   loc_FFF6FA34  ; XREF OUT: 0xFFF6FA34:loc_FFF6FA34
  FFF6FA2F  05B3CFFF          bsr.a   sub_FFF6C9E2  ; XREF OUT: 0xFFF6C9E2:sub_FFF6C9E2
  FFF6FA33  0D                bra.s   loc_FFF6FA38  ; XREF OUT: 0xFFF6FA38:loc_FFF6FA38
loc_FFF6FA34:
  ; XREF IN: 0xFFF6FA2E(Code_Near_Jump)
  FFF6FA34  0522D0FF          bsr.a   sub_FFF6CA56  ; XREF OUT: 0xFFF6CA56:sub_FFF6CA56
loc_FFF6FA38:
  ; XREF IN: 0xFFF6FA33(Code_Near_Jump)
  FFF6FA38  EF16              mov.l   r1, r6
  FFF6FA3A  FB129B270100      mov.l   #byte_1279B, r1  ; XREF OUT: 0x0001279B:byte_1279B
  FFF6FA40  FBD2E8880000      mov.l   #byte_88E8, r13  ; XREF OUT: 0x000088E8:byte_88E8
  FFF6FA46  F09E              bclr    #6, [r9].b
  FFF6FA48  06C8D1            add     [r13].uw, r1
  FFF6FA4B  EF82              mov.l   r8, r2
  FFF6FA4D  EF63              mov.l   r6, r3
  FFF6FA4F  7F8F              smovf
  FFF6FA51  06C8D6            add     [r13].uw, r6
  FFF6FA54  D3D6              mov.w   r6, [r13]
loc_FFF6FA56:
  ; XREF IN: 0xFFF6FA20(Code_Near_Jump)
  FFF6FA56  FBF20AC40000      mov.l   #byte_C40A, r15  ; XREF OUT: 0x0000C40A:byte_C40A
  FFF6FA5C  58F5              movu.b  [r15], r5
  FFF6FA5E  EF81              mov.l   r8, r1
  FFF6FA60  6105              cmp     #0, r5
  FFF6FA62  16                beq.s   loc_FFF6FA68  ; XREF OUT: 0xFFF6FA68:loc_FFF6FA68
  FFF6FA63  05DBD0FF          bsr.a   sub_FFF6CB3E  ; XREF OUT: 0xFFF6CB3E:sub_FFF6CB3E
  FFF6FA67  0D                bra.s   loc_FFF6FA6C  ; XREF OUT: 0xFFF6FA6C:loc_FFF6FA6C
loc_FFF6FA68:
  ; XREF IN: 0xFFF6FA62(Code_Near_Jump)
  FFF6FA68  0534D0FF          bsr.a   sub_FFF6CA9C  ; XREF OUT: 0xFFF6CA9C:sub_FFF6CA9C
loc_FFF6FA6C:
  ; XREF IN: 0xFFF6FA67(Code_Near_Jump)
  FFF6FA6C  FBC2682A0000      mov.l   #byte_2A68, r12  ; XREF OUT: 0x00002A68:byte_2A68
  FFF6FA72  FBD2E8880000      mov.l   #byte_88E8, r13  ; XREF OUT: 0x000088E8:byte_88E8
  FFF6FA78  EDC40D            mov.l   34h[r12], r4
  FFF6FA7B  5CD2              movu.w  [r13], r2
  FFF6FA7D  FBF20AC40000      mov.l   #byte_C40A, r15  ; XREF OUT: 0x0000C40A:byte_C40A
  FFF6FA83  58F3              movu.b  [r15], r3
  FFF6FA85  FF2542            add     r4, r2, r5
  FFF6FA88  EF16              mov.l   r1, r6
  FFF6FA8A  4B15              add     r1, r5
  FFF6FA8C  6103              cmp     #0, r3
  FFF6FA8E  14                beq.s   loc_FFF6FA92  ; XREF OUT: 0xFFF6FA92:loc_FFF6FA92
  FFF6FA8F  71551B            add     #1Bh, r5, r5
loc_FFF6FA92:
  ; XREF IN: 0xFFF6FA8E(Code_Near_Jump)
  FFF6FA92  740500000080      cmp     #80000000h, r5
  FFF6FA98  2305              bltu.b  loc_FFF6FA9D  ; XREF OUT: 0xFFF6FA9D:loc_FFF6FA9D
  FFF6FA9A  38D800            bra.w   loc_FFF6FB72  ; XREF OUT: 0xFFF6FB72:loc_FFF6FB72
loc_FFF6FA9D:
  ; XREF IN: 0xFFF6FA98(Code_Near_Jump)
  FFF6FA9D  4745              cmp     r4, r5
  FFF6FA9F  2205              bgeu.b  loc_FFF6FAA4  ; XREF OUT: 0xFFF6FAA4:loc_FFF6FAA4
  FFF6FAA1  38D100            bra.w   loc_FFF6FB72  ; XREF OUT: 0xFFF6FB72:loc_FFF6FB72
loc_FFF6FAA4:
  ; XREF IN: 0xFFF6FA9F(Code_Near_Jump)
  FFF6FAA4  FBA29B270100      mov.l   #byte_1279B, r10  ; XREF OUT: 0x0001279B:byte_1279B
  FFF6FAAA  FF2526            add     r2, r6, r5
  FFF6FAAD  FF21A2            add     r10, r2, r1
  FFF6FAB0  76050004          cmp     #400h, r5
  FFF6FAB4  2205              bgeu.b  loc_FFF6FAB9  ; XREF OUT: 0xFFF6FAB9:loc_FFF6FAB9
  FFF6FAB6  38AF00            bra.w   loc_FFF6FB65  ; XREF OUT: 0xFFF6FB65:loc_FFF6FB65
loc_FFF6FAB9:
  ; XREF IN: 0xFFF6FAB4(Code_Near_Jump)
  FFF6FAB9  FBCA0004          mov.l   #400h, r12
  FFF6FABD  FF032C            sub     r2, r12, r3
  FFF6FAC0  EF82              mov.l   r8, r2
  FFF6FAC2  7F8F              smovf
  FFF6FAC4  F497              btst    #7, [r9].b
  FFF6FAC6  2151              bne.b   loc_FFF6FB17  ; XREF OUT: 0xFFF6FB17:loc_FFF6FB17
  FFF6FAC8  FB12742B0000      mov.l   #byte_2B74, r1  ; XREF OUT: 0x00002B74:byte_2B74
  FFF6FACE  052CD3FE          bsr.a   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF6FAD2  FB42AC2B0000      mov.l   #byte_2BAC, r4  ; XREF OUT: 0x00002BAC:byte_2BAC
  FFF6FAD8  EC45              mov.l   [r4], r5
  FFF6FADA  FB42742B0000      mov.l   #byte_2B74, r4  ; XREF OUT: 0x00002B74:byte_2B74
  FFF6FAE0  A0CD              mov.l   r5, 0Ch[r4]
  FFF6FAE2  FB32982A0000      mov.l   #byte_2A98, r3  ; XREF OUT: 0x00002A98:byte_2A98
  FFF6FAE8  FB12692A0000      mov.l   #byte_2A69, r1  ; XREF OUT: 0x00002A69:byte_2A69
  FFF6FAEE  6692              mov.l   #9, r2
  FFF6FAF0  055DE3FF          bsr.a   sub_FFF6DE4D  ; XREF OUT: 0xFFF6DE4D:sub_FFF6DE4D
  FFF6FAF4  711700            add     #0, r1, r7
  FFF6FAF7  3B8A00            bne.w   loc_FFF6FB81  ; XREF OUT: 0xFFF6FB81:loc_FFF6FB81
  FFF6FAFA  FB5202DA0000      mov.l   #byte_DA02, r5  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF6FB00  FB32302B0000      mov.l   #byte_2B30, r3  ; XREF OUT: 0x00002B30:byte_2B30
  FFF6FB06  3C5E00            mov.b   #0, 0Eh[r5]
  FFF6FB09  AAB5              mov.l   28h[r3], r5
  FFF6FB0B  F097              bset    #7, [r9].b
  FFF6FB0D  06853509          cmp     24h[r3].l, r5
  FFF6FB11  2206              bgeu.b  loc_FFF6FB17  ; XREF OUT: 0xFFF6FB17:loc_FFF6FB17
  FFF6FB13  F9342C00          mov.b   #0, 2Ch[r3]
loc_FFF6FB17:
  ; XREF IN: 0xFFF6FAC6(Code_Near_Jump), 0xFFF6FB11(Code_Near_Jump)
  FFF6FB17  F495              btst    #5, [r9].b
  FFF6FB19  2019              beq.b   loc_FFF6FB32  ; XREF OUT: 0xFFF6FB32:loc_FFF6FB32
  FFF6FB1B  F09D              bclr    #5, [r9].b
  FFF6FB1D  FB72682A0000      mov.l   #byte_2A68, r7  ; XREF OUT: 0x00002A68:byte_2A68
  FFF6FB23  6602              mov.l   #0, r2
  FFF6FB25  AB71              mov.l   30h[r7], r1
  FFF6FB27  A37A              mov.l   r2, 34h[r7]
  FFF6FB29  0548E3FF          bsr.a   sub_FFF6DE71  ; XREF OUT: 0xFFF6DE71:sub_FFF6DE71
  FFF6FB2D  711700            add     #0, r1, r7
  FFF6FB30  2151              bne.b   loc_FFF6FB81  ; XREF OUT: 0xFFF6FB81:loc_FFF6FB81
loc_FFF6FB32:
  ; XREF IN: 0xFFF6FB19(Code_Near_Jump)
  FFF6FB32  7EA0              push.l  sp
  FFF6FB34  FB72682A0000      mov.l   #byte_2A68, r7  ; XREF OUT: 0x00002A68:byte_2A68
  FFF6FB3A  AB71              mov.l   30h[r7], r1
  FFF6FB3C  FB329C2A0000      mov.l   #byte_2A9C, r3  ; XREF OUT: 0x00002A9C:byte_2A9C
  FFF6FB42  EFA2              mov.l   r10, r2
  FFF6FB44  FB4A0004          mov.l   #400h, r4
  FFF6FB48  055CE2FF          bsr.a   sub_FFF6DDA4  ; XREF OUT: 0xFFF6DDA4:sub_FFF6DDA4
  FFF6FB4C  6240              add     #4, sp
  FFF6FB4E  5CD4              movu.w  [r13], r4
  FFF6FB50  EF17              mov.l   r1, r7
  FFF6FB52  FF054C            sub     r4, r12, r5
  FFF6FB55  EFA1              mov.l   r10, r1
  FFF6FB57  FF2285            add     r8, r5, r2
  FFF6FB5A  FF0356            sub     r5, r6, r3
  FFF6FB5D  7F8F              smovf
  FFF6FB5F  06C0DC            sub     [r13].uw, r12
  FFF6FB62  43C6              sub     r12, r6
  FFF6FB64  0A                bra.s   loc_FFF6FB6E  ; XREF OUT: 0xFFF6FB6E:loc_FFF6FB6E
loc_FFF6FB65:
  ; XREF IN: 0xFFF6FAB6(Code_Near_Jump)
  FFF6FB65  EF82              mov.l   r8, r2
  FFF6FB67  EF63              mov.l   r6, r3
  FFF6FB69  7F8F              smovf
  FFF6FB6B  06C8D6            add     [r13].uw, r6
loc_FFF6FB6E:
  ; XREF IN: 0xFFF6FB64(Code_Near_Jump)
  FFF6FB6E  D3D6              mov.w   r6, [r13]
  FFF6FB70  2E11              bra.b   loc_FFF6FB81  ; XREF OUT: 0xFFF6FB81:loc_FFF6FB81
loc_FFF6FB72:
  ; XREF IN: 0xFFF6FA9A(Code_Near_Jump), 0xFFF6FAA1(Code_Near_Jump)
  FFF6FB72  6601              mov.l   #0, r1
  FFF6FB74  398C00            bsr.w   sub_FFF6FC00  ; XREF OUT: 0xFFF6FC00:sub_FFF6FC00
  FFF6FB77  EF17              mov.l   r1, r7
  FFF6FB79  CF11              mov.b   r1, r1
  FFF6FB7B  6101              cmp     #0, r1
  FFF6FB7D  1C                bne.s   loc_FFF6FB81  ; XREF OUT: 0xFFF6FB81:loc_FFF6FB81
  FFF6FB7E  F8A401            mov.b   #1, [r10]
loc_FFF6FB81:
  ; XREF IN: 0xFFF6FAF7(Code_Near_Jump), 0xFFF6FB30(Code_Near_Jump), 0xFFF6FB70(Code_Near_Jump), 0xFFF6FB7D(Code_Near_Jump)
  FFF6FB81  CF77              mov.b   r7, r7
  FFF6FB83  6107              cmp     #0, r7
  FFF6FB85  10                beq.s   loc_FFF6FB8D  ; XREF OUT: 0xFFF6FB8D:loc_FFF6FB8D
  FFF6FB86  EF71              mov.l   r7, r1
  FFF6FB88  398A01            bsr.w   sub_FFF6FD12  ; XREF OUT: 0xFFF6FD12:sub_FFF6FD12
  FFF6FB8B  EF1B              mov.l   r1, r11
loc_FFF6FB8D:
  ; XREF IN: 0xFFF6FB85(Code_Near_Jump)
  FFF6FB8D  EFB1              mov.l   r11, r1
  FFF6FB8F  3F6D09            rtsd    #24h, r6-r13
