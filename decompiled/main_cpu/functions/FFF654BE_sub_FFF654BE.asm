; ============================================================================
; Function: sub_FFF654BE
; Address:  0xFFF654BE - 0xFFF6577D (size=706 bytes, chunks=2)
; Callees (8):
;   -> 0xFFF5E27D (sub_FFF5E27D) [Code_Near_Call]
;   -> 0xFFF6577D (sub_FFF64DFE) [Code_Near_Jump]
;   -> 0xFFF5CFC9 (sub_FFF5CFC9) [Code_Near_Call]
;   -> 0xFFF5DF79 (sub_FFF5DF79) [Code_Near_Call]
;   -> 0xFFF5DFEC (sub_FFF5DFEC) [Code_Near_Call]
;   -> 0xFFF5DF48 (sub_FFF5DF48) [Code_Near_Call]
;   -> 0xFFF5E021 (sub_FFF5E021) [Code_Near_Call]
;   -> 0xFFF5CFDB (sub_FFF5CFDB) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF654BE..0xFFF6577D ---
sub_FFF654BE:
  FFF654BE  EF01              mov.l   sp, r1
  FFF654C0  05BD8DFF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF654C4  6101              cmp     #0, r1
  FFF654C6  2149              bne.b   loc_FFF6550F  ; XREF OUT: 0xFFF6550F:loc_FFF6550F
  FFF654C8  FBF22A1A0100      mov.l   #byte_11A2A, r15  ; XREF OUT: 0x00011A2A:byte_11A2A
  FFF654CE  58F5              movu.b  [r15], r5
  FFF654D0  6105              cmp     #0, r5
  FFF654D2  3AA402            beq.w   loc_FFF65776  ; XREF OUT: 0xFFF65776:loc_FFF65776
  FFF654D5  FB42BC1A0100      mov.l   #byte_11ABC, r4  ; XREF OUT: 0x00011ABC:byte_11ABC
  FFF654DB  5845              movu.b  [r4], r5
  FFF654DD  6105              cmp     #0, r5
  FFF654DF  3B0B02            bne.w   loc_FFF656EA  ; XREF OUT: 0xFFF656EA:loc_FFF656EA
  FFF654E2  FB12681A0100      mov.l   #byte_11A68, r1  ; XREF OUT: 0x00011A68:byte_11A68
  FFF654E8  FB222C1A0100      mov.l   #byte_11A2C, r2  ; XREF OUT: 0x00011A2C:byte_11A2C
  FFF654EE  FB36FF            mov.l   #-1, r3
  FFF654F1  7F87              smovu
  FFF654F3  FB42401A0000      mov.l   #byte_1A40, r4  ; XREF OUT: 0x00001A40:byte_1A40
  FFF654F9  EC45              mov.l   [r4], r5
  FFF654FB  FB42441A0000      mov.l   #byte_1A44, r4  ; XREF OUT: 0x00001A44:byte_1A44
  FFF65501  E345              mov.l   r5, [r4]
  FFF65503  FBF22A1A0100      mov.l   #byte_11A2A, r15  ; XREF OUT: 0x00011A2A:byte_11A2A
  FFF65509  F8F400            mov.b   #0, [r15]
  FFF6550C  385702            bra.w   loc_FFF65763  ; XREF OUT: 0xFFF65763:loc_FFF65763
loc_FFF6550F:
  ; XREF IN: 0xFFF654C6(Code_Near_Jump)
  FFF6550F  7501FF            cmp     #-1, r1
  FFF65512  3B6B02            bne.w   loc_FFF6577D  ; XREF OUT: 0xFFF6577D:loc_FFF6577D
  FFF65515  CC05              mov.b   0[sp], r5
  FFF65517  7505EC            cmp     #-14h, r5
  FFF6551A  3BFF01            bne.w   loc_FFF65719  ; XREF OUT: 0xFFF65719:loc_FFF65719
  FFF6551D  F87403            mov.b   #3, [r7]
  FFF65520  385902            bra.w   loc_FFF65779  ; XREF OUT: 0xFFF65779:loc_FFF65779
  FFF65523  05A67AFF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF65527  6101              cmp     #0, r1
  FFF65529  3A5402            beq.w   loc_FFF6577D  ; XREF OUT: 0xFFF6577D:loc_FFF6577D
  FFF6552C  FB42441A0000      mov.l   #byte_1A44, r4  ; XREF OUT: 0x00001A44:byte_1A44
  FFF65532  EC43              mov.l   [r4], r3
  FFF65534  FB22481A0000      mov.l   #byte_1A48, r2  ; XREF OUT: 0x00001A48:byte_1A48
  FFF6553A  FB12681A0100      mov.l   #byte_11A68, r1  ; XREF OUT: 0x00011A68:byte_11A68
  FFF65540  05398AFF          bsr.a   sub_FFF5DF79  ; XREF OUT: 0xFFF5DF79:sub_FFF5DF79
  FFF65544  F87404            mov.b   #4, [r7]
  FFF65547  3F6703            rtsd    #0Ch, r6-r7
  FFF6554A  EF01              mov.l   sp, r1
  FFF6554C  05318DFF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF65550  6101              cmp     #0, r1
  FFF65552  3BC201            bne.w   loc_FFF65714  ; XREF OUT: 0xFFF65714:loc_FFF65714
  FFF65555  FB624C1A0000      mov.l   #byte_1A4C, r6  ; XREF OUT: 0x00001A4C:byte_1A4C
  FFF6555B  F96202A41A0100    mov.l   #byte_11AA4, 8[r6]  ; XREF OUT: 0x00011AA4:byte_11AA4
  FFF65562  3D6614            mov.w   #14h, 0Ch[r6]
  FFF65565  3E6B00            mov.l   #0, 2Ch[r6]
  FFF65568  38A701            bra.w   loc_FFF6570F  ; XREF OUT: 0xFFF6570F:loc_FFF6570F
  FFF6556B  055E7AFF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF6556F  6101              cmp     #0, r1
  FFF65571  3A0C02            beq.w   loc_FFF6577D  ; XREF OUT: 0xFFF6577D:loc_FFF6577D
  FFF65574  FB52481A0000      mov.l   #byte_1A48, r5  ; XREF OUT: 0x00001A48:byte_1A48
  FFF6557A  EC51              mov.l   [r5], r1
  FFF6557C  FB224C1A0000      mov.l   #byte_1A4C, r2  ; XREF OUT: 0x00001A4C:byte_1A4C
  FFF65582  056A8AFF          bsr.a   sub_FFF5DFEC  ; XREF OUT: 0xFFF5DFEC:sub_FFF5DFEC
  FFF65586  F87406            mov.b   #6, [r7]
  FFF65589  3F6703            rtsd    #0Ch, r6-r7
  FFF6558C  EF01              mov.l   sp, r1
  FFF6558E  05EF8CFF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF65592  6101              cmp     #0, r1
  FFF65594  3BDA00            bne.w   loc_FFF6566E  ; XREF OUT: 0xFFF6566E:loc_FFF6566E
  FFF65597  FB624C1A0000      mov.l   #byte_1A4C, r6  ; XREF OUT: 0x00001A4C:byte_1A4C
  FFF6559D  B3E5              movu.b  0Eh[r6], r5
  FFF6559F  6115              cmp     #1, r5
  FFF655A1  200E              beq.b   loc_FFF655AF  ; XREF OUT: 0xFFF655AF:loc_FFF655AF
  FFF655A3  6125              cmp     #2, r5
  FFF655A5  2035              beq.b   loc_FFF655DA  ; XREF OUT: 0xFFF655DA:loc_FFF655DA
  FFF655A7  6135              cmp     #3, r5
  FFF655A9  3AAD00            beq.w   loc_FFF65656  ; XREF OUT: 0xFFF65656:loc_FFF65656
  FFF655AC  38B600            bra.w   loc_FFF65662  ; XREF OUT: 0xFFF65662:loc_FFF65662
loc_FFF655AF:
  ; XREF IN: 0xFFF655A1(Code_Near_Jump)
  FFF655AF  FB42B91A0100      mov.l   #byte_11AB9, r4  ; XREF OUT: 0x00011AB9:byte_11AB9
  FFF655B5  5845              movu.b  [r4], r5
  FFF655B7  6105              cmp     #0, r5
  FFF655B9  211B              bne.b   loc_FFF655D4  ; XREF OUT: 0xFFF655D4:loc_FFF655D4
  FFF655BB  FB42B81A0100      mov.l   #byte_11AB8, r4  ; XREF OUT: 0x00011AB8:byte_11AB8
  FFF655C1  5845              movu.b  [r4], r5
  FFF655C3  6105              cmp     #0, r5
  FFF655C5  200F              beq.b   loc_FFF655D4  ; XREF OUT: 0xFFF655D4:loc_FFF655D4
  FFF655C7  FBF22A1A0100      mov.l   #byte_11A2A, r15  ; XREF OUT: 0x00011A2A:byte_11A2A
  FFF655CD  58F5              movu.b  [r15], r5
  FFF655CF  6105              cmp     #0, r5
  FFF655D1  3A9100            beq.w   loc_FFF65662  ; XREF OUT: 0xFFF65662:loc_FFF65662
loc_FFF655D4:
  ; XREF IN: 0xFFF655B9(Code_Near_Jump), 0xFFF655C5(Code_Near_Jump)
  FFF655D4  F87407            mov.b   #7, [r7]
  FFF655D7  38A201            bra.w   loc_FFF65779  ; XREF OUT: 0xFFF65779:loc_FFF65779
loc_FFF655DA:
  ; XREF IN: 0xFFF655A5(Code_Near_Jump)
  FFF655DA  FB42B91A0100      mov.l   #byte_11AB9, r4  ; XREF OUT: 0x00011AB9:byte_11AB9
  FFF655E0  5845              movu.b  [r4], r5
  FFF655E2  6105              cmp     #0, r5
  FFF655E4  217E              bne.b   loc_FFF65662  ; XREF OUT: 0xFFF65662:loc_FFF65662
  FFF655E6  A8E1              mov.l   8[r6], r1
  FFF655E8  FB22F8F1F9FF      mov.l   #asc_FFF9F1F8, r2; "."  ; XREF OUT: 0xFFF9F1F8:asc_FFF9F1F8
  FFF655EE  FB36FF            mov.l   #-1, r3
  FFF655F1  7F83              scmpu
  FFF655F3  206F              beq.b   loc_FFF65662  ; XREF OUT: 0xFFF65662:loc_FFF65662
  FFF655F5  A8E1              mov.l   8[r6], r1
  FFF655F7  FB22FAF1F9FF      mov.l   #asc_FFF9F1FA, r2; ".."  ; XREF OUT: 0xFFF9F1FA:asc_FFF9F1FA
  FFF655FD  FB36FF            mov.l   #-1, r3
  FFF65600  7F83              scmpu
  FFF65602  2060              beq.b   loc_FFF65662  ; XREF OUT: 0xFFF65662:loc_FFF65662
  FFF65604  FBF22A1A0100      mov.l   #byte_11A2A, r15  ; XREF OUT: 0x00011A2A:byte_11A2A
  FFF6560A  F8F401            mov.b   #1, [r15]
  FFF6560D  FB12681A0100      mov.l   #byte_11A68, r1  ; XREF OUT: 0x00011A68:byte_11A68
  FFF65613  6602              mov.l   #0, r2
  FFF65615  FB36FF            mov.l   #-1, r3
  FFF65618  7F80              suntil.b
  FFF6561A  FB22DFF1F9FF      mov.l   #asc_FFF9F1DF, r2; "\\"  ; XREF OUT: 0xFFF9F1DF:asc_FFF9F1DF
  FFF65620  6011              sub     #1, r1
  FFF65622  7F87              smovu
  FFF65624  FB12681A0100      mov.l   #byte_11A68, r1  ; XREF OUT: 0x00011A68:byte_11A68
  FFF6562A  6602              mov.l   #0, r2
  FFF6562C  FB36FF            mov.l   #-1, r3
  FFF6562F  7F80              suntil.b
  FFF65631  A8E2              mov.l   8[r6], r2
  FFF65633  6011              sub     #1, r1
  FFF65635  7F87              smovu
  FFF65637  FB32801A0000      mov.l   #byte_1A80, r3  ; XREF OUT: 0x00001A80:byte_1A80
  FFF6563D  EC35              mov.l   [r3], r5
  FFF6563F  FB42441A0000      mov.l   #byte_1A44, r4  ; XREF OUT: 0x00001A44:byte_1A44
  FFF65645  6105              cmp     #0, r5
  FFF65647  11                beq.s   loc_FFF65650  ; XREF OUT: 0xFFF65650:loc_FFF65650
  FFF65648  E345              mov.l   r5, [r4]
  FFF6564A  F83600            mov.l   #0, [r3]
  FFF6564D  38D500            bra.w   loc_FFF65722  ; XREF OUT: 0xFFF65722:loc_FFF65722
loc_FFF65650:
  ; XREF IN: 0xFFF65647(Code_Near_Jump)
  FFF65650  E1640B            mov.l   2Ch[r6], [r4]
  FFF65653  38CF00            bra.w   loc_FFF65722  ; XREF OUT: 0xFFF65722:loc_FFF65722
loc_FFF65656:
  ; XREF IN: 0xFFF655A9(Code_Near_Jump)
  FFF65656  FB32801A0000      mov.l   #byte_1A80, r3  ; XREF OUT: 0x00001A80:byte_1A80
  FFF6565C  E1630B            mov.l   2Ch[r6], [r3]
  FFF6565F  38A300            bra.w   loc_FFF65702  ; XREF OUT: 0xFFF65702:loc_FFF65702
loc_FFF65662:
  ; XREF IN: 0xFFF655AC(Code_Near_Jump), 0xFFF655D1(Code_Near_Jump), 0xFFF655E4(Code_Near_Jump), 0xFFF655F3(Code_Near_Jump), 0xFFF65602(Code_Near_Jump)
  FFF65662  FB32801A0000      mov.l   #byte_1A80, r3  ; XREF OUT: 0x00001A80:byte_1A80
  FFF65668  F83600            mov.l   #0, [r3]
  FFF6566B  389700            bra.w   loc_FFF65702  ; XREF OUT: 0xFFF65702:loc_FFF65702
loc_FFF6566E:
  ; XREF IN: 0xFFF65594(Code_Near_Jump)
  FFF6566E  7501FF            cmp     #-1, r1
  FFF65671  3B0C01            bne.w   loc_FFF6577D  ; XREF OUT: 0xFFF6577D:loc_FFF6577D
  FFF65674  CC05              mov.b   0[sp], r5
  FFF65676  7505EB            cmp     #-15h, r5
  FFF65679  3BA000            bne.w   loc_FFF65719  ; XREF OUT: 0xFFF65719:loc_FFF65719
  FFF6567C  FB42B81A0100      mov.l   #byte_11AB8, r4  ; XREF OUT: 0x00011AB8:byte_11AB8
  FFF65682  5845              movu.b  [r4], r5
  FFF65684  6105              cmp     #0, r5
  FFF65686  3A9C00            beq.w   loc_FFF65722  ; XREF OUT: 0xFFF65722:loc_FFF65722
  FFF65689  FBF22A1A0100      mov.l   #byte_11A2A, r15  ; XREF OUT: 0x00011A2A:byte_11A2A
  FFF6568F  58F5              movu.b  [r15], r5
  FFF65691  6105              cmp     #0, r5
  FFF65693  2064              beq.b   loc_FFF656F7  ; XREF OUT: 0xFFF656F7:loc_FFF656F7
  FFF65695  388D00            bra.w   loc_FFF65722  ; XREF OUT: 0xFFF65722:loc_FFF65722
  FFF65698  053179FF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF6569C  6101              cmp     #0, r1
  FFF6569E  3ADF00            beq.w   loc_FFF6577D  ; XREF OUT: 0xFFF6577D:loc_FFF6577D
  FFF656A1  FB32801A0000      mov.l   #byte_1A80, r3  ; XREF OUT: 0x00001A80:byte_1A80
  FFF656A7  EC35              mov.l   [r3], r5
  FFF656A9  6105              cmp     #0, r5
  FFF656AB  17                beq.s   loc_FFF656B2  ; XREF OUT: 0xFFF656B2:loc_FFF656B2
  FFF656AC  EF52              mov.l   r5, r2
  FFF656AE  F83600            mov.l   #0, [r3]
  FFF656B1  09                bra.s   loc_FFF656BA  ; XREF OUT: 0xFFF656BA:loc_FFF656BA
loc_FFF656B2:
  ; XREF IN: 0xFFF656AB(Code_Near_Jump)
  FFF656B2  FB624C1A0000      mov.l   #byte_1A4C, r6  ; XREF OUT: 0x00001A4C:byte_1A4C
  FFF656B8  AAEA              mov.l   2Ch[r6], r2
loc_FFF656BA:
  ; XREF IN: 0xFFF656B1(Code_Near_Jump)
  FFF656BA  FB52BA1A0100      mov.l   #byte_11ABA, r5  ; XREF OUT: 0x00011ABA:byte_11ABA
  FFF656C0  FB624C1A0000      mov.l   #byte_1A4C, r6  ; XREF OUT: 0x00001A4C:byte_1A4C
  FFF656C6  5853              movu.b  [r5], r3
  FFF656C8  A8E1              mov.l   8[r6], r1
  FFF656CA  057E88FF          bsr.a   sub_FFF5DF48  ; XREF OUT: 0xFFF5DF48:sub_FFF5DF48
  FFF656CE  F87408            mov.b   #8, [r7]
  FFF656D1  3F6703            rtsd    #0Ch, r6-r7
  FFF656D4  EF01              mov.l   sp, r1
  FFF656D6  05A78BFF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF656DA  6101              cmp     #0, r1
  FFF656DC  2138              bne.b   loc_FFF65714  ; XREF OUT: 0xFFF65714:loc_FFF65714
  FFF656DE  FB42BC1A0100      mov.l   #byte_11ABC, r4  ; XREF OUT: 0x00011ABC:byte_11ABC
  FFF656E4  5845              movu.b  [r4], r5
  FFF656E6  6105              cmp     #0, r5
  FFF656E8  201A              beq.b   loc_FFF65702  ; XREF OUT: 0xFFF65702:loc_FFF65702
loc_FFF656EA:
  ; XREF IN: 0xFFF654DF(Code_Near_Jump)
  FFF656EA  FB42BD1A0100      mov.l   #byte_11ABD, r4  ; XREF OUT: 0x00011ABD:byte_11ABD
  FFF656F0  5845              movu.b  [r4], r5
  FFF656F2  6105              cmp     #0, r5
  FFF656F4  3A8500            beq.w   loc_FFF65779  ; XREF OUT: 0xFFF65779:loc_FFF65779
loc_FFF656F7:
  ; XREF IN: 0xFFF65693(Code_Near_Jump)
  FFF656F7  FB42BB1A0100      mov.l   #byte_11ABB, r4  ; XREF OUT: 0x00011ABB:byte_11ABB
  FFF656FD  F84401            mov.b   #1, [r4]
  FFF65700  2E22              bra.b   loc_FFF65722  ; XREF OUT: 0xFFF65722:loc_FFF65722
loc_FFF65702:
  ; XREF IN: 0xFFF6565F(Code_Near_Jump), 0xFFF6566B(Code_Near_Jump), 0xFFF656E8(Code_Near_Jump)
  FFF65702  FB624C1A0000      mov.l   #byte_1A4C, r6  ; XREF OUT: 0x00001A4C:byte_1A4C
  FFF65708  3D6614            mov.w   #14h, 0Ch[r6]
  FFF6570B  E5660C0B          mov.l   30h[r6], 2Ch[r6]
loc_FFF6570F:
  ; XREF IN: 0xFFF65568(Code_Near_Jump)
  FFF6570F  F87405            mov.b   #5, [r7]
  FFF65712  2E67              bra.b   loc_FFF65779  ; XREF OUT: 0xFFF65779:loc_FFF65779
loc_FFF65714:
  ; XREF IN: 0xFFF65552(Code_Near_Jump), 0xFFF656DC(Code_Near_Jump)
  FFF65714  7501FF            cmp     #-1, r1
  FFF65717  2166              bne.b   loc_FFF6577D  ; XREF OUT: 0xFFF6577D:loc_FFF6577D
loc_FFF65719:
  ; XREF IN: 0xFFF6551A(Code_Near_Jump), 0xFFF65679(Code_Near_Jump)
  FFF65719  FB422B1A0100      mov.l   #byte_11A2B, r4  ; XREF OUT: 0x00011A2B:byte_11A2B
  FFF6571F  F84401            mov.b   #1, [r4]
loc_FFF65722:
  ; XREF IN: 0xFFF6564D(Code_Near_Jump), 0xFFF65653(Code_Near_Jump), 0xFFF65686(Code_Near_Jump), 0xFFF65695(Code_Near_Jump), 0xFFF65700(Code_Near_Jump)
  FFF65722  F87409            mov.b   #9, [r7]
  FFF65725  2E54              bra.b   loc_FFF65779  ; XREF OUT: 0xFFF65779:loc_FFF65779
  FFF65727  05A278FF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF6572B  6101              cmp     #0, r1
  FFF6572D  2050              beq.b   loc_FFF6577D  ; XREF OUT: 0xFFF6577D:loc_FFF6577D
  FFF6572F  FB52481A0000      mov.l   #byte_1A48, r5  ; XREF OUT: 0x00001A48:byte_1A48
  FFF65735  EC51              mov.l   [r5], r1
  FFF65737  05EA88FF          bsr.a   sub_FFF5E021  ; XREF OUT: 0xFFF5E021:sub_FFF5E021
  FFF6573B  F8740A            mov.b   #0Ah, [r7]
  FFF6573E  3F6703            rtsd    #0Ch, r6-r7
  FFF65741  EF01              mov.l   sp, r1
  FFF65743  053A8BFF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF65747  6101              cmp     #0, r1
  FFF65749  211F              bne.b   loc_FFF65768  ; XREF OUT: 0xFFF65768:loc_FFF65768
  FFF6574B  FB42BB1A0100      mov.l   #byte_11ABB, r4  ; XREF OUT: 0x00011ABB:byte_11ABB
  FFF65751  5845              movu.b  [r4], r5
  FFF65753  6105              cmp     #0, r5
  FFF65755  2121              bne.b   loc_FFF65776  ; XREF OUT: 0xFFF65776:loc_FFF65776
  FFF65757  FB422B1A0100      mov.l   #byte_11A2B, r4  ; XREF OUT: 0x00011A2B:byte_11A2B
  FFF6575D  5845              movu.b  [r4], r5
  FFF6575F  6105              cmp     #0, r5
  FFF65761  2115              bne.b   loc_FFF65776  ; XREF OUT: 0xFFF65776:loc_FFF65776
loc_FFF65763:
  ; XREF IN: 0xFFF6550C(Code_Near_Jump)
  FFF65763  F87401            mov.b   #1, [r7]
  FFF65766  2E13              bra.b   loc_FFF65779  ; XREF OUT: 0xFFF65779:loc_FFF65779
loc_FFF65768:
  ; XREF IN: 0xFFF65749(Code_Near_Jump)
  FFF65768  7501FF            cmp     #-1, r1
  FFF6576B  2112              bne.b   loc_FFF6577D  ; XREF OUT: 0xFFF6577D:loc_FFF6577D
  FFF6576D  FB422B1A0100      mov.l   #byte_11A2B, r4  ; XREF OUT: 0x00011A2B:byte_11A2B
  FFF65773  F84401            mov.b   #1, [r4]
loc_FFF65776:
  ; XREF IN: 0xFFF654D2(Code_Near_Jump), 0xFFF65755(Code_Near_Jump), 0xFFF65761(Code_Near_Jump)
  FFF65776  F87400            mov.b   #0, [r7]
loc_FFF65779:
  ; XREF IN: 0xFFF65520(Code_Near_Jump), 0xFFF655D7(Code_Near_Jump), 0xFFF656F4(Code_Near_Jump), 0xFFF65712(Code_Near_Jump), 0xFFF65725(Code_Near_Jump), 0xFFF65766(Code_Near_Jump)
  FFF65779  056278FF          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
; --- Chunk 0xFFF6577D..0xFFF65780 ---
loc_FFF6577D:
  ; XREF IN: 0xFFF65472(Code_Near_Jump), 0xFFF654A3(Code_Near_Jump), 0xFFF65512(Code_Near_Jump), 0xFFF65529(Code_Near_Jump), 0xFFF65571(Code_Near_Jump), 0xFFF65671(Code_Near_Jump), 0xFFF6569E(Code_Near_Jump), 0xFFF65717(Code_Near_Jump), ... (+2)
  FFF6577D  3F6703            rtsd    #0Ch, r6-r7
