; ============================================================================
; Function: sub_FFF6CB3E
; Address:  0xFFF6CB3E - 0xFFF6CC88 (size=330 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6FA63 (sub_FFF6F9FF) [Code_Near_Call]
; Strings referenced (6):
;   0xFFF9F581: '</font>\r\n'
;   0xFFF9CFFF: '<font color = "#FF6A6A">\r\n'
;   0xFFF9F55B: '<br>\r\n'
;   0xFFF9F58B: '&amp;'
;   0xFFF9F591: '&lt;'
;   0xFFF9F596: '&gt;'
; ============================================================================

sub_FFF6CB3E:
  ; XREF IN: 0xFFF6FA63(Code_Near_Call)
  FFF6CB3E  6E6B              pushm   r6-r11
  FFF6CB40  7100E0            add     #-20h, sp, sp
  FFF6CB43  E301              mov.l   r1, 20h+var_20[sp]
  FFF6CB45  7FB8              clrpsw  i
loc_FFF6CB47:
  ; XREF IN: 0xFFF6CB4C(Code_Near_Jump)
  FFF6CB47  FD6A05            mvfc    psw, r5
  FFF6CB4A  7D05              btst    #10h, r5
  FFF6CB4C  21FB              bne.b   loc_FFF6CB47  ; XREF OUT: 0xFFF6CB47:loc_FFF6CB47
  FFF6CB4E  FBA2B0200100      mov.l   #byte_120B0, r10  ; XREF OUT: 0x000120B0:byte_120B0
  FFF6CB54  C5A00104          mov.b   1[r10], 20h+var_1C[sp]
  FFF6CB58  C4A008            mov.b   [r10], 20h+var_18[sp]
  FFF6CB5B  C5A0030C          mov.b   3[r10], 20h+var_14[sp]
  FFF6CB5F  C5A00210          mov.b   2[r10], 20h+var_10[sp]
  FFF6CB63  7FA8              setpsw  i
  FFF6CB65  6608              mov.l   #0, r8
  FFF6CB67  D7080A            mov.w   r8, 20h+var_C[sp]
  FFF6CB6A  EC06              mov.l   20h+var_20[sp], r6
  FFF6CB6C  FBB2EF1C0100      mov.l   #byte_11CEF, r11  ; XREF OUT: 0x00011CEF:byte_11CEF
loc_FFF6CB72:
  ; XREF IN: 0xFFF6CC04(Code_Near_Jump), 0xFFF6CC56(Code_Near_Jump), 0xFFF6CC65(Code_Near_Jump), 0xFFF6CC6B(Code_Near_Jump)
  FFF6CB72  590F0C            movu.b  20h+var_14[sp], r15
  FFF6CB75  450F04            cmp     20h+var_1C[sp], r15
  FFF6CB78  19                bne.s   loc_FFF6CB81  ; XREF OUT: 0xFFF6CB81:loc_FFF6CB81
  FFF6CB79  B203              movu.b  20h+var_18[sp], r3
  FFF6CB7B  450310            cmp     20h+var_10[sp], r3
  FFF6CB7E  3AF000            beq.w   loc_FFF6CC6E  ; XREF OUT: 0xFFF6CC6E:loc_FFF6CC6E
loc_FFF6CB81:
  ; XREF IN: 0xFFF6CB78(Code_Near_Jump)
  FFF6CB81  5F88              movu.w  r8, r8
  FFF6CB83  7558D1            cmp     #-2Fh, r8
  FFF6CB86  2B05              ble.b   loc_FFF6CB8B  ; XREF OUT: 0xFFF6CB8B:loc_FFF6CB8B
  FFF6CB88  38E600            bra.w   loc_FFF6CC6E  ; XREF OUT: 0xFFF6CC6E:loc_FFF6CC6E
loc_FFF6CB8B:
  ; XREF IN: 0xFFF6CB86(Code_Near_Jump)
  FFF6CB8B  590910            movu.b  20h+var_10[sp], r9
  FFF6CB8E  EF95              mov.l   r9, r5
  FFF6CB90  751530            mul     #30h, r5 ; '0'
  FFF6CB93  FF23F5            add     r15, r5, r3
  FFF6CB96  FB52F01C0100      mov.l   #byte_11CF0, r5  ; XREF OUT: 0x00011CF0:byte_11CF0
  FFF6CB9C  FEC354            movu.b  [r3, r5], r4
  FFF6CB9F  FB52D01E0100      mov.l   #byte_11ED0, r5  ; XREF OUT: 0x00011ED0:byte_11ED0
  FFF6CBA5  FEC357            movu.b  [r3, r5], r7
  FFF6CBA8  8604              mov.b   r4, 20h+var_8[sp]
  FFF6CBAA  8707              mov.b   r7, 20h+var_4[sp]
  FFF6CBAC  44B7              cmp     [r11], r7
  FFF6CBAE  202A              beq.b   loc_FFF6CBD8  ; XREF OUT: 0xFFF6CBD8:loc_FFF6CBD8
  FFF6CBB0  FB2281F5F9FF      mov.l   #aFont, r2; "</font>\r\n"  ; XREF OUT: 0xFFF9F581:aFont
  FFF6CBB6  6693              mov.l   #9, r3
  FFF6CBB8  EF61              mov.l   r6, r1
  FFF6CBBA  7F8F              smovf
  FFF6CBBC  EF75              mov.l   r7, r5
  FFF6CBBE  6296              add     #9, r6
  FFF6CBC0  FB22FFCFF9FF      mov.l   #aFontColorFf6a6, r2; "<font color = \"#FF6A6A\">\r\n"  ; XREF OUT: 0xFFF9CFFF:aFontColorFf6a6
  FFF6CBC6  75151B            mul     #1Bh, r5
  FFF6CBC9  4B52              add     r5, r2
  FFF6CBCB  75431A            mov.l   #1Ah, r3
  FFF6CBCE  EF61              mov.l   r6, r1
  FFF6CBD0  7F8F              smovf
  FFF6CBD2  71661A            add     #1Ah, r6, r6
  FFF6CBD5  718823            add     #23h, r8, r8 ; '#'
loc_FFF6CBD8:
  ; XREF IN: 0xFFF6CBAE(Code_Near_Jump)
  FFF6CBD8  C10618            mov.b   20h+var_8[sp], [r6]
  FFF6CBDB  C3B7              mov.b   r7, [r11]
  FFF6CBDD  5865              movu.b  [r6], r5
  FFF6CBDF  61D5              cmp     #0Dh, r5
  FFF6CBE1  2126              bne.b   loc_FFF6CC07  ; XREF OUT: 0xFFF6CC07:loc_FFF6CC07
  FFF6CBE3  FB225BF5F9FF      mov.l   #aBr, r2; "<br>\r\n"  ; XREF OUT: 0xFFF9F55B:aBr
  FFF6CBE9  6663              mov.l   #6, r3
  FFF6CBEB  EF61              mov.l   r6, r1
  FFF6CBED  7F8F              smovf
  FFF6CBEF  6219              add     #1, r9
  FFF6CBF1  6268              add     #6, r8
  FFF6CBF3  C70910            mov.b   r9, 20h+var_10[sp]
  FFF6CBF6  5B99              movu.b  r9, r9
  FFF6CBF8  6266              add     #6, r6
  FFF6CBFA  D7080A            mov.w   r8, 20h+var_C[sp]
  FFF6CBFD  3C0C00            mov.b   #0, 20h+var_14[sp]
  FFF6CC00  61A9              cmp     #0Ah, r9
  FFF6CC02  2066              beq.b   loc_FFF6CC68  ; XREF OUT: 0xFFF6CC68:loc_FFF6CC68
  FFF6CC04  386EFF            bra.w   loc_FFF6CB72  ; XREF OUT: 0xFFF6CB72:loc_FFF6CB72
loc_FFF6CC07:
  ; XREF IN: 0xFFF6CBE1(Code_Near_Jump)
  FFF6CC07  755526            cmp     #26h, r5 ; '&'
  FFF6CC0A  2117              bne.b   loc_FFF6CC21  ; XREF OUT: 0xFFF6CC21:loc_FFF6CC21
  FFF6CC0C  FB228BF5F9FF      mov.l   #aAmp, r2; "&amp;"  ; XREF OUT: 0xFFF9F58B:aAmp
  FFF6CC12  6653              mov.l   #5, r3
  FFF6CC14  EF61              mov.l   r6, r1
  FFF6CC16  7F8F              smovf
  FFF6CC18  6258              add     #5, r8
  FFF6CC1A  D7080A            mov.w   r8, 20h+var_C[sp]
  FFF6CC1D  6256              add     #5, r6
  FFF6CC1F  2E2A              bra.b   loc_FFF6CC49  ; XREF OUT: 0xFFF6CC49:loc_FFF6CC49
loc_FFF6CC21:
  ; XREF IN: 0xFFF6CC0A(Code_Near_Jump)
  FFF6CC21  75553C            cmp     #3Ch, r5 ; '<'
  FFF6CC24  19                bne.s   loc_FFF6CC2D  ; XREF OUT: 0xFFF6CC2D:loc_FFF6CC2D
  FFF6CC25  FB3291F5F9FF      mov.l   #aLt, r3; "&lt;"  ; XREF OUT: 0xFFF9F591:aLt
  FFF6CC2B  2E0D              bra.b   loc_FFF6CC38  ; XREF OUT: 0xFFF6CC38:loc_FFF6CC38
loc_FFF6CC2D:
  ; XREF IN: 0xFFF6CC24(Code_Near_Jump)
  FFF6CC2D  75553E            cmp     #3Eh, r5 ; '>'
  FFF6CC30  2112              bne.b   loc_FFF6CC42  ; XREF OUT: 0xFFF6CC42:loc_FFF6CC42
  FFF6CC32  FB3296F5F9FF      mov.l   #aGt, r3; "&gt;"  ; XREF OUT: 0xFFF9F596:aGt
loc_FFF6CC38:
  ; XREF IN: 0xFFF6CC2B(Code_Near_Jump)
  FFF6CC38  6248              add     #4, r8
  FFF6CC3A  E036              mov.l   [r3], [r6]
  FFF6CC3C  D7080A            mov.w   r8, 20h+var_C[sp]
  FFF6CC3F  6246              add     #4, r6
  FFF6CC41  08                bra.s   loc_FFF6CC49  ; XREF OUT: 0xFFF6CC49:loc_FFF6CC49
loc_FFF6CC42:
  ; XREF IN: 0xFFF6CC30(Code_Near_Jump)
  FFF6CC42  6218              add     #1, r8
  FFF6CC44  D7080A            mov.w   r8, 20h+var_C[sp]
  FFF6CC47  6216              add     #1, r6
loc_FFF6CC49:
  ; XREF IN: 0xFFF6CC1F(Code_Near_Jump), 0xFFF6CC41(Code_Near_Jump)
  FFF6CC49  590F0C            movu.b  20h+var_14[sp], r15
  FFF6CC4C  621F              add     #1, r15
  FFF6CC4E  C70F0C            mov.b   r15, 20h+var_14[sp]
  FFF6CC51  5BFF              movu.b  r15, r15
  FFF6CC53  755F30            cmp     #30h, r15 ; '0'
  FFF6CC56  3B1CFF            bne.w   loc_FFF6CB72  ; XREF OUT: 0xFFF6CB72:loc_FFF6CB72
  FFF6CC59  6219              add     #1, r9
  FFF6CC5B  C70910            mov.b   r9, 20h+var_10[sp]
  FFF6CC5E  5B99              movu.b  r9, r9
  FFF6CC60  3C0C00            mov.b   #0, 20h+var_14[sp]
  FFF6CC63  61A9              cmp     #0Ah, r9
  FFF6CC65  3B0DFF            bne.w   loc_FFF6CB72  ; XREF OUT: 0xFFF6CB72:loc_FFF6CB72
loc_FFF6CC68:
  ; XREF IN: 0xFFF6CC02(Code_Near_Jump)
  FFF6CC68  3C8000            mov.b   #0, 20h+var_10[sp]
  FFF6CC6B  3807FF            bra.w   loc_FFF6CB72  ; XREF OUT: 0xFFF6CB72:loc_FFF6CB72
loc_FFF6CC6E:
  ; XREF IN: 0xFFF6CB7E(Code_Near_Jump), 0xFFF6CB88(Code_Near_Jump)
  FFF6CC6E  E306              mov.l   r6, 20h+var_20[sp]
  FFF6CC70  7FB8              clrpsw  i
loc_FFF6CC72:
  ; XREF IN: 0xFFF6CC77(Code_Near_Jump)
  FFF6CC72  FD6A05            mvfc    psw, r5
  FFF6CC75  7D05              btst    #10h, r5
  FFF6CC77  21FB              bne.b   loc_FFF6CC72  ; XREF OUT: 0xFFF6CC72:loc_FFF6CC72
  FFF6CC79  C50A0C03          mov.b   20h+var_14[sp], 3[r10]
  FFF6CC7D  C50A1002          mov.b   20h+var_10[sp], 2[r10]
  FFF6CC81  7FA8              setpsw  i
  FFF6CC83  BA81              movu.w  20h+var_C[sp], r1
  FFF6CC85  3F6B0E            rtsd    #38h, r6-r11
