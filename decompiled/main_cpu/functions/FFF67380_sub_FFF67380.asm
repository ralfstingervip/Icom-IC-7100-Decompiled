; ============================================================================
; Function: sub_FFF67380
; Address:  0xFFF67380 - 0xFFF67535 (size=437 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6774A (sub_FFF6760A) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF667A8 (sub_FFF667A8) [Code_Near_Call]
;   -> 0xFFF66F6B (sub_FFF66F6B) [Code_Near_Call]
;   -> 0xFFF670A6 (sub_FFF670A6) [Code_Near_Call]
;   -> 0xFFF66A3C (sub_FFF66A3C) [Code_Near_Call]
;   -> 0xFFF67337 (sub_FFF67337) [Code_Near_Call]
;   -> 0xFFF66A94 (sub_FFF66A94) [Code_Near_Call]
; ============================================================================

sub_FFF67380:
  ; XREF IN: 0xFFF6774A(Code_Near_Call)
  FFF67380  6E67              pushm   r6-r7
  FFF67382  6080              sub     #8, sp
  FFF67384  FB72D71A0100      mov.l   #byte_11AD7, r7  ; XREF OUT: 0x00011AD7:byte_11AD7
  FFF6738A  5875              movu.b  [r7], r5
  FFF6738C  E301              mov.l   r1, 8+var_8[sp]
  FFF6738E  C301              mov.b   r1, 8+var_8[sp]
  FFF67390  6105              cmp     #0, r5
  FFF67392  2131              bne.b   loc_FFF673C3  ; XREF OUT: 0xFFF673C3:loc_FFF673C3
  FFF67394  FB621C1C0100      mov.l   #byte_11C1C, r6  ; XREF OUT: 0x00011C1C:byte_11C1C
  FFF6739A  5865              movu.b  [r6], r5
  FFF6739C  6105              cmp     #0, r5
  FFF6739E  2125              bne.b   loc_FFF673C3  ; XREF OUT: 0xFFF673C3:loc_FFF673C3
  FFF673A0  FB22801E0000      mov.l   #byte_1E80, r2  ; XREF OUT: 0x00001E80:byte_1E80
  FFF673A6  5825              movu.b  [r2], r5
  FFF673A8  6105              cmp     #0, r5
  FFF673AA  2119              bne.b   loc_FFF673C3  ; XREF OUT: 0xFFF673C3:loc_FFF673C3
  FFF673AC  7FB8              clrpsw  i
loc_FFF673AE:
  ; XREF IN: 0xFFF673B3(Code_Near_Jump)
  FFF673AE  FD6A05            mvfc    psw, r5
  FFF673B1  7D05              btst    #10h, r5
  FFF673B3  21FB              bne.b   loc_FFF673AE  ; XREF OUT: 0xFFF673AE:loc_FFF673AE
  FFF673B5  FB3226EE0307      mov.l   #703EE26h, r3
  FFF673BB  D13301            mov.w   2[r3], [r3]
  FFF673BE  7FA8              setpsw  i
  FFF673C0  3F6704            rtsd    #10h, r6-r7
loc_FFF673C3:
  ; XREF IN: 0xFFF67392(Code_Near_Jump), 0xFFF6739E(Code_Near_Jump), 0xFFF673AA(Code_Near_Jump)
  FFF673C3  7FB8              clrpsw  i
loc_FFF673C5:
  ; XREF IN: 0xFFF673CA(Code_Near_Jump)
  FFF673C5  FD6A05            mvfc    psw, r5
  FFF673C8  7D05              btst    #10h, r5
  FFF673CA  21FB              bne.b   loc_FFF673C5  ; XREF OUT: 0xFFF673C5:loc_FFF673C5
  FFF673CC  FB3226EE0307      mov.l   #703EE26h, r3
  FFF673D2  D5300102          mov.w   2[r3], 8+var_4[sp]
  FFF673D6  7FA8              setpsw  i
  FFF673D8  5804              movu.b  8+var_8[sp], r4
  FFF673DA  6104              cmp     #0, r4
  FFF673DC  14                beq.s   loc_FFF673E0  ; XREF OUT: 0xFFF673E0:loc_FFF673E0
  FFF673DD  D10302            mov.w   8+var_4[sp], [r3]
loc_FFF673E0:
  ; XREF IN: 0xFFF673DC(Code_Near_Jump)
  FFF673E0  FB22801E0000      mov.l   #byte_1E80, r2  ; XREF OUT: 0x00001E80:byte_1E80
  FFF673E6  5825              movu.b  [r2], r5
  FFF673E8  6105              cmp     #0, r5
  FFF673EA  2024              beq.b   loc_FFF6740E  ; XREF OUT: 0xFFF6740E:loc_FFF6740E
  FFF673EC  FB42D01A0100      mov.l   #byte_11AD0, r4  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF673F2  5845              movu.b  [r4], r5
  FFF673F4  D10302            mov.w   8+var_4[sp], [r3]
  FFF673F7  6115              cmp     #1, r5
  FFF673F9  210C              bne.b   loc_FFF67405  ; XREF OUT: 0xFFF67405:loc_FFF67405
  FFF673FB  FB621C1C0100      mov.l   #byte_11C1C, r6  ; XREF OUT: 0x00011C1C:byte_11C1C
  FFF67401  F86401            mov.b   #1, [r6]
  FFF67404  0A                bra.s   loc_FFF6740E  ; XREF OUT: 0xFFF6740E:loc_FFF6740E
loc_FFF67405:
  ; XREF IN: 0xFFF673F9(Code_Near_Jump)
  FFF67405  F82400            mov.b   #0, [r2]
  FFF67408  39A0F3            bsr.w   sub_FFF667A8  ; XREF OUT: 0xFFF667A8:sub_FFF667A8
  FFF6740B  F87400            mov.b   #0, [r7]
loc_FFF6740E:
  ; XREF IN: 0xFFF673EA(Code_Near_Jump), 0xFFF67404(Code_Near_Jump)
  FFF6740E  5804              movu.b  8+var_8[sp], r4
  FFF67410  6104              cmp     #0, r4
  FFF67412  3BF200            bne.w   loc_FFF67504  ; XREF OUT: 0xFFF67504:loc_FFF67504
  FFF67415  B881              movu.w  8+var_4[sp], r1
  FFF67417  FB3226EE0307      mov.l   #703EE26h, r3
  FFF6741D  06C431            cmp     [r3].uw, r1
  FFF67420  2053              beq.b   loc_FFF67473  ; XREF OUT: 0xFFF67473:loc_FFF67473
  FFF67422  FB42D01A0100      mov.l   #byte_11AD0, r4  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF67428  5845              movu.b  [r4], r5
  FFF6742A  6105              cmp     #0, r5
  FFF6742C  212B              bne.b   loc_FFF67457  ; XREF OUT: 0xFFF67457:loc_FFF67457
  FFF6742E  FB42251A0100      mov.l   #byte_11A25, r4  ; XREF OUT: 0x00011A25:byte_11A25
  FFF67434  5845              movu.b  [r4], r5
  FFF67436  6105              cmp     #0, r5
  FFF67438  212F              bne.b   loc_FFF67467  ; XREF OUT: 0xFFF67467:loc_FFF67467
  FFF6743A  FB42321C0100      mov.l   #byte_11C32, r4  ; XREF OUT: 0x00011C32:byte_11C32
  FFF67440  5845              movu.b  [r4], r5
  FFF67442  6105              cmp     #0, r5
  FFF67444  2123              bne.b   loc_FFF67467  ; XREF OUT: 0xFFF67467:loc_FFF67467
  FFF67446  FB42271A0100      mov.l   #byte_11A27, r4  ; XREF OUT: 0x00011A27:byte_11A27
  FFF6744C  5845              movu.b  [r4], r5
  FFF6744E  6105              cmp     #0, r5
  FFF67450  2117              bne.b   loc_FFF67467  ; XREF OUT: 0xFFF67467:loc_FFF67467
  FFF67452  3919FB            bsr.w   sub_FFF66F6B  ; XREF OUT: 0xFFF66F6B:sub_FFF66F6B
  FFF67455  2E12              bra.b   loc_FFF67467  ; XREF OUT: 0xFFF67467:loc_FFF67467
loc_FFF67457:
  ; XREF IN: 0xFFF6742C(Code_Near_Jump)
  FFF67457  FB621C1C0100      mov.l   #byte_11C1C, r6  ; XREF OUT: 0x00011C1C:byte_11C1C
  FFF6745D  5865              movu.b  [r6], r5
  FFF6745F  6105              cmp     #0, r5
  FFF67461  1E                bne.s   loc_FFF67467  ; XREF OUT: 0xFFF67467:loc_FFF67467
  FFF67462  3944FC            bsr.w   sub_FFF670A6  ; XREF OUT: 0xFFF670A6:sub_FFF670A6
  FFF67465  C361              mov.b   r1, [r6]
loc_FFF67467:
  ; XREF IN: 0xFFF67438(Code_Near_Jump), 0xFFF67444(Code_Near_Jump), 0xFFF67450(Code_Near_Jump), 0xFFF67455(Code_Near_Jump), 0xFFF67461(Code_Near_Jump)
  FFF67467  FB522BDA0000      mov.l   #byte_DA2B, r5  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF6746D  3CD500            mov.b   #0, 15h[r5]
  FFF67470  389400            bra.w   loc_FFF67504  ; XREF OUT: 0xFFF67504:loc_FFF67504
loc_FFF67473:
  ; XREF IN: 0xFFF67420(Code_Near_Jump)
  FFF67473  FB421B1C0100      mov.l   #byte_11C1B, r4  ; XREF OUT: 0x00011C1B:byte_11C1B
  FFF67479  5845              movu.b  [r4], r5
  FFF6747B  6105              cmp     #0, r5
  FFF6747D  3B8700            bne.w   loc_FFF67504  ; XREF OUT: 0xFFF67504:loc_FFF67504
  FFF67480  39BCF5            bsr.w   sub_FFF66A3C  ; XREF OUT: 0xFFF66A3C:sub_FFF66A3C
  FFF67483  6101              cmp     #0, r1
  FFF67485  2064              beq.b   loc_FFF674E9  ; XREF OUT: 0xFFF674E9:loc_FFF674E9
  FFF67487  FB42E6DA0000      mov.l   #byte_DAE6, r4  ; XREF OUT: 0x0000DAE6:byte_DAE6
  FFF6748D  5845              movu.b  [r4], r5
  FFF6748F  6105              cmp     #0, r5
  FFF67491  2158              bne.b   loc_FFF674E9  ; XREF OUT: 0xFFF674E9:loc_FFF674E9
  FFF67493  FB32B3C20000      mov.l   #byte_C2B3, r3  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF67499  5A342E01          movu.b  12Eh[r3], r4
  FFF6749D  6104              cmp     #0, r4
  FFF6749F  212C              bne.b   loc_FFF674CB  ; XREF OUT: 0xFFF674CB:loc_FFF674CB
  FFF674A1  6105              cmp     #0, r5
  FFF674A3  2128              bne.b   loc_FFF674CB  ; XREF OUT: 0xFFF674CB:loc_FFF674CB
  FFF674A5  FB42D41A0100      mov.l   #byte_11AD4, r4  ; XREF OUT: 0x00011AD4:byte_11AD4
  FFF674AB  5845              movu.b  [r4], r5
  FFF674AD  6105              cmp     #0, r5
  FFF674AF  200D              beq.b   loc_FFF674BC  ; XREF OUT: 0xFFF674BC:loc_FFF674BC
  FFF674B1  FB522BDA0000      mov.l   #byte_DA2B, r5  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF674B7  3CD500            mov.b   #0, 15h[r5]
  FFF674BA  2E11              bra.b   loc_FFF674CB  ; XREF OUT: 0xFFF674CB:loc_FFF674CB
loc_FFF674BC:
  ; XREF IN: 0xFFF674AF(Code_Near_Jump)
  FFF674BC  FB422BDA0000      mov.l   #byte_DA2B, r4  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF674C2  B54D              movu.b  15h[r4], r5
  FFF674C4  6135              cmp     #3, r5
  FFF674C6  2905              blt.b   loc_FFF674CB  ; XREF OUT: 0xFFF674CB:loc_FFF674CB
  FFF674C8  3CC519            mov.b   #19h, 15h[r4]
loc_FFF674CB:
  ; XREF IN: 0xFFF6749F(Code_Near_Jump), 0xFFF674A3(Code_Near_Jump), 0xFFF674BA(Code_Near_Jump), 0xFFF674C6(Code_Near_Jump)
  FFF674CB  FB422BDA0000      mov.l   #byte_DA2B, r4  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF674D1  B54D              movu.b  15h[r4], r5
  FFF674D3  755519            cmp     #19h, r5
  FFF674D6  292E              blt.b   loc_FFF67504  ; XREF OUT: 0xFFF67504:loc_FFF67504
  FFF674D8  FB42D01A0100      mov.l   #byte_11AD0, r4  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF674DE  5845              movu.b  [r4], r5
  FFF674E0  6105              cmp     #0, r5
  FFF674E2  2116              bne.b   loc_FFF674F8  ; XREF OUT: 0xFFF674F8:loc_FFF674F8
  FFF674E4  39C4F2            bsr.w   sub_FFF667A8  ; XREF OUT: 0xFFF667A8:sub_FFF667A8
  FFF674E7  2E1D              bra.b   loc_FFF67504  ; XREF OUT: 0xFFF67504:loc_FFF67504
loc_FFF674E9:
  ; XREF IN: 0xFFF67485(Code_Near_Jump), 0xFFF67491(Code_Near_Jump)
  FFF674E9  FB42D01A0100      mov.l   #byte_11AD0, r4  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF674EF  5845              movu.b  [r4], r5
  FFF674F1  F87400            mov.b   #0, [r7]
  FFF674F4  6105              cmp     #0, r5
  FFF674F6  200E              beq.b   loc_FFF67504  ; XREF OUT: 0xFFF67504:loc_FFF67504
loc_FFF674F8:
  ; XREF IN: 0xFFF674E2(Code_Near_Jump)
  FFF674F8  6611              mov.l   #1, r1
  FFF674FA  FB621C1C0100      mov.l   #byte_11C1C, r6  ; XREF OUT: 0x00011C1C:byte_11C1C
  FFF67500  C361              mov.b   r1, [r6]
  FFF67502  2E0E              bra.b   loc_FFF67510  ; XREF OUT: 0xFFF67510:loc_FFF67510
loc_FFF67504:
  ; XREF IN: 0xFFF67412(Code_Near_Jump), 0xFFF67470(Code_Near_Jump), 0xFFF6747D(Code_Near_Jump), 0xFFF674D6(Code_Near_Jump), 0xFFF674E7(Code_Near_Jump), 0xFFF674F6(Code_Near_Jump)
  FFF67504  FB621C1C0100      mov.l   #byte_11C1C, r6  ; XREF OUT: 0x00011C1C:byte_11C1C
  FFF6750A  5861              movu.b  [r6], r1
  FFF6750C  6101              cmp     #0, r1
  FFF6750E  201F              beq.b   loc_FFF6752D  ; XREF OUT: 0xFFF6752D:loc_FFF6752D
loc_FFF67510:
  ; XREF IN: 0xFFF67502(Code_Near_Jump)
  FFF67510  3927FE            bsr.w   sub_FFF67337  ; XREF OUT: 0xFFF67337:sub_FFF67337
  FFF67513  C361              mov.b   r1, [r6]
  FFF67515  6101              cmp     #0, r1
  FFF67517  2116              bne.b   loc_FFF6752D  ; XREF OUT: 0xFFF6752D:loc_FFF6752D
  FFF67519  FB22801E0000      mov.l   #byte_1E80, r2  ; XREF OUT: 0x00001E80:byte_1E80
  FFF6751F  5825              movu.b  [r2], r5
  FFF67521  6105              cmp     #0, r5
  FFF67523  12                beq.s   loc_FFF6752D  ; XREF OUT: 0xFFF6752D:loc_FFF6752D
  FFF67524  F82400            mov.b   #0, [r2]
  FFF67527  3981F2            bsr.w   sub_FFF667A8  ; XREF OUT: 0xFFF667A8:sub_FFF667A8
  FFF6752A  F87400            mov.b   #0, [r7]
loc_FFF6752D:
  ; XREF IN: 0xFFF6750E(Code_Near_Jump), 0xFFF67517(Code_Near_Jump), 0xFFF67523(Code_Near_Jump)
  FFF6752D  B881              movu.w  8+var_4[sp], r1
  FFF6752F  3965F5            bsr.w   sub_FFF66A94  ; XREF OUT: 0xFFF66A94:sub_FFF66A94
  FFF67532  3F6704            rtsd    #10h, r6-r7
