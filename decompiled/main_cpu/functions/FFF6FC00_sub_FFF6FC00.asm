; ============================================================================
; Function: sub_FFF6FC00
; Address:  0xFFF6FC00 - 0xFFF6FD12 (size=274 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF6F607 (sub_FFF6F593) [Code_Near_Call]
;   <- 0xFFF6F630 (sub_FFF6F593) [Code_Near_Call]
;   <- 0xFFF6F802 (sub_FFF6F7EF) [Code_Near_Call]
;   <- 0xFFF6F80F (sub_FFF6F7EF) [Code_Near_Call]
;   <- 0xFFF6FB74 (sub_FFF6F9FF) [Code_Near_Call]
;   <- 0xFFF6FD6A (sub_FFF6FD3E) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF6E3B9 (sub_FFF6E3B9) [Code_Near_Call]
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF6DE4D (sub_FFF6DE4D) [Code_Near_Call]
;   -> 0xFFF6DDA4 (sub_FFF6DDA4) [Code_Near_Call]
;   -> 0xFFF6FB92 (sub_FFF6FB92) [Code_Near_Call]
;   -> 0xFFF6DE57 (sub_FFF6DE57) [Code_Near_Call]
;   -> 0xFFF6FD12 (sub_FFF6FD12) [Code_Near_Call]
;   -> 0xFFF6DDD7 (sub_FFF6DDD7) [Code_Near_Call]
; ============================================================================

sub_FFF6FC00:
  ; XREF IN: 0xFFF6F607(Code_Near_Call), 0xFFF6F630(Code_Near_Call), 0xFFF6F802(Code_Near_Call), 0xFFF6F80F(Code_Near_Call), 0xFFF6FB74(Code_Near_Call), 0xFFF6FD6A(Code_Near_Call)
  FFF6FC00  6E69              pushm   r6-r9
  FFF6FC02  6040              sub     #4, sp
  FFF6FC04  FB32B3C20000      mov.l   #byte_C2B3, r3  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF6FC0A  5A355701          movu.b  157h[r3], r5
  FFF6FC0E  FB42907DF8FF      mov.l   #unk_FFF87D90, r4  ; XREF OUT: 0xFFF87D90:unk_FFF87D90
  FFF6FC14  75151C            mul     #1Ch, r5
  FFF6FC17  4B54              add     r5, r4
  FFF6FC19  5B18              movu.b  r1, r8
  FFF6FC1B  A8C9              mov.l   0Ch[r4], r1
  FFF6FC1D  6606              mov.l   #0, r6
  FFF6FC1F  EC15              mov.l   [r1], r5
  FFF6FC21  7505FF            cmp     #-1, r5
  FFF6FC24  17                beq.s   loc_FFF6FC2B  ; XREF OUT: 0xFFF6FC2B:loc_FFF6FC2B
  FFF6FC25  A94D              mov.l   14h[r4], r5
  FFF6FC27  6602              mov.l   #0, r2
  FFF6FC29  7F15              jsr     r5
loc_FFF6FC2B:
  ; XREF IN: 0xFFF6FC24(Code_Near_Jump)
  FFF6FC2B  FB42302B0000      mov.l   #byte_2B30, r4  ; XREF OUT: 0x00002B30:byte_2B30
  FFF6FC31  AB45              mov.l   30h[r4], r5
  FFF6FC33  6105              cmp     #0, r5
  FFF6FC35  2910              blt.b   loc_FFF6FC45  ; XREF OUT: 0xFFF6FC45:loc_FFF6FC45
  FFF6FC37  F9442C02          mov.b   #2, 2Ch[r4]
  FFF6FC3B  FB12302B0000      mov.l   #byte_2B30, r1  ; XREF OUT: 0x00002B30:byte_2B30
  FFF6FC41  0578E7FF          bsr.a   sub_FFF6E3B9  ; XREF OUT: 0xFFF6E3B9:sub_FFF6E3B9
loc_FFF6FC45:
  ; XREF IN: 0xFFF6FC35(Code_Near_Jump)
  FFF6FC45  FB72682A0000      mov.l   #byte_2A68, r7  ; XREF OUT: 0x00002A68:byte_2A68
  FFF6FC4B  F477              btst    #7, [r7].b
  FFF6FC4D  2143              bne.b   loc_FFF6FC90  ; XREF OUT: 0xFFF6FC90:loc_FFF6FC90
  FFF6FC4F  FB4298270100      mov.l   #byte_12798, r4  ; XREF OUT: 0x00012798:byte_12798
  FFF6FC55  5845              movu.b  [r4], r5
  FFF6FC57  6125              cmp     #2, r5
  FFF6FC59  3BAC00            bne.w   loc_FFF6FD05  ; XREF OUT: 0xFFF6FD05:loc_FFF6FD05
  FFF6FC5C  6108              cmp     #0, r8
  FFF6FC5E  3BA700            bne.w   loc_FFF6FD05  ; XREF OUT: 0xFFF6FD05:loc_FFF6FD05
  FFF6FC61  FB12742B0000      mov.l   #byte_2B74, r1  ; XREF OUT: 0x00002B74:byte_2B74
  FFF6FC67  0593D1FE          bsr.a   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF6FC6B  FB42AC2B0000      mov.l   #byte_2BAC, r4  ; XREF OUT: 0x00002BAC:byte_2BAC
  FFF6FC71  EC45              mov.l   [r4], r5
  FFF6FC73  FB42742B0000      mov.l   #byte_2B74, r4  ; XREF OUT: 0x00002B74:byte_2B74
  FFF6FC79  A0CD              mov.l   r5, 0Ch[r4]
  FFF6FC7B  FB32982A0000      mov.l   #byte_2A98, r3  ; XREF OUT: 0x00002A98:byte_2A98
  FFF6FC81  FB12692A0000      mov.l   #byte_2A69, r1  ; XREF OUT: 0x00002A69:byte_2A69
  FFF6FC87  6692              mov.l   #9, r2
  FFF6FC89  05C4E1FF          bsr.a   sub_FFF6DE4D  ; XREF OUT: 0xFFF6DE4D:sub_FFF6DE4D
  FFF6FC8D  F077              bset    #7, [r7].b
  FFF6FC8F  0D                bra.s   loc_FFF6FC94  ; XREF OUT: 0xFFF6FC94:loc_FFF6FC94
loc_FFF6FC90:
  ; XREF IN: 0xFFF6FC4D(Code_Near_Jump)
  FFF6FC90  6108              cmp     #0, r8
  FFF6FC92  213E              bne.b   loc_FFF6FCD0  ; XREF OUT: 0xFFF6FCD0:loc_FFF6FCD0
loc_FFF6FC94:
  ; XREF IN: 0xFFF6FC8F(Code_Near_Jump)
  FFF6FC94  FB92E8880000      mov.l   #byte_88E8, r9  ; XREF OUT: 0x000088E8:byte_88E8
  FFF6FC9A  5C94              movu.w  [r9], r4
  FFF6FC9C  6104              cmp     #0, r4
  FFF6FC9E  2022              beq.b   loc_FFF6FCC0  ; XREF OUT: 0xFFF6FCC0:loc_FFF6FCC0
  FFF6FCA0  7EA0              push.l  sp
  FFF6FCA2  FBF2682A0000      mov.l   #byte_2A68, r15  ; XREF OUT: 0x00002A68:byte_2A68
  FFF6FCA8  EDF10C            mov.l   30h[r15], r1
  FFF6FCAB  FB329C2A0000      mov.l   #byte_2A9C, r3  ; XREF OUT: 0x00002A9C:byte_2A9C
  FFF6FCB1  FB229B270100      mov.l   #byte_1279B, r2  ; XREF OUT: 0x0001279B:byte_1279B
  FFF6FCB7  05EDE0FF          bsr.a   sub_FFF6DDA4  ; XREF OUT: 0xFFF6DDA4:sub_FFF6DDA4
  FFF6FCBB  6240              add     #4, sp
  FFF6FCBD  F89500            mov.w   #0, [r9]
loc_FFF6FCC0:
  ; XREF IN: 0xFFF6FC9E(Code_Near_Jump)
  FFF6FCC0  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF6FCC6  5A455701          movu.b  157h[r4], r5
  FFF6FCCA  6105              cmp     #0, r5
  FFF6FCCC  14                beq.s   loc_FFF6FCD0  ; XREF OUT: 0xFFF6FCD0:loc_FFF6FCD0
  FFF6FCCD  39C5FE            bsr.w   sub_FFF6FB92  ; XREF OUT: 0xFFF6FB92:sub_FFF6FB92
loc_FFF6FCD0:
  ; XREF IN: 0xFFF6FC92(Code_Near_Jump), 0xFFF6FCCC(Code_Near_Jump)
  FFF6FCD0  F07F              bclr    #7, [r7].b
  FFF6FCD2  FBF2682A0000      mov.l   #byte_2A68, r15  ; XREF OUT: 0x00002A68:byte_2A68
  FFF6FCD8  EDF10C            mov.l   30h[r15], r1
  FFF6FCDB  057CE1FF          bsr.a   sub_FFF6DE57  ; XREF OUT: 0xFFF6DE57:sub_FFF6DE57
  FFF6FCDF  FBF2682A0000      mov.l   #byte_2A68, r15  ; XREF OUT: 0x00002A68:byte_2A68
  FFF6FCE5  F9F60CFF          mov.l   #-1, 30h[r15]
  FFF6FCE9  6101              cmp     #0, r1
  FFF6FCEB  2011              beq.b   loc_FFF6FCFC  ; XREF OUT: 0xFFF6FCFC:loc_FFF6FCFC
  FFF6FCED  FB4298270100      mov.l   #byte_12798, r4  ; XREF OUT: 0x00012798:byte_12798
  FFF6FCF3  C348              mov.b   r8, [r4]
  FFF6FCF5  391D00            bsr.w   sub_FFF6FD12  ; XREF OUT: 0xFFF6FD12:sub_FFF6FD12
  FFF6FCF8  EF16              mov.l   r1, r6
  FFF6FCFA  2E13              bra.b   loc_FFF6FD0D  ; XREF OUT: 0xFFF6FD0D:loc_FFF6FD0D
loc_FFF6FCFC:
  ; XREF IN: 0xFFF6FCEB(Code_Near_Jump)
  FFF6FCFC  05DBE0FF          bsr.a   sub_FFF6DDD7  ; XREF OUT: 0xFFF6DDD7:sub_FFF6DDD7
  FFF6FD00  6101              cmp     #0, r1
  FFF6FD02  1B                bne.s   loc_FFF6FD05  ; XREF OUT: 0xFFF6FD05:loc_FFF6FD05
  FFF6FD03  6616              mov.l   #1, r6
loc_FFF6FD05:
  ; XREF IN: 0xFFF6FC59(Code_Near_Jump), 0xFFF6FC5E(Code_Near_Jump), 0xFFF6FD02(Code_Near_Jump)
  FFF6FD05  FB4298270100      mov.l   #byte_12798, r4  ; XREF OUT: 0x00012798:byte_12798
  FFF6FD0B  C348              mov.b   r8, [r4]
loc_FFF6FD0D:
  ; XREF IN: 0xFFF6FCFA(Code_Near_Jump)
  FFF6FD0D  EF61              mov.l   r6, r1
  FFF6FD0F  3F6905            rtsd    #14h, r6-r9
