; ============================================================================
; Function: sub_FFF6CDD5
; Address:  0xFFF6CDD5 - 0xFFF6CF6F (size=410 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF0E7B5 (sub_FFF0E75E) [Code_Near_Call]
;   <- 0xFFF0ED91 (sub_FFF0EC95) [Code_Near_Call]
;   <- 0xFFF0EDA2 (sub_FFF0EC95) [Code_Near_Call]
;   <- 0xFFF6D107 (sub_FFF6CF6F) [Code_Near_Call]
; ============================================================================

sub_FFF6CDD5:
  ; XREF IN: 0xFFF0E7B5(Code_Near_Call), 0xFFF0ED91(Code_Near_Call), 0xFFF0EDA2(Code_Near_Call), 0xFFF6D107(Code_Near_Call)
  FFF6CDD5  6E6D              pushm   r6-r13
  FFF6CDD7  7100DC            add     #-24h, sp, sp
  FFF6CDDA  A083              mov.l   r3, 24h+var_1C[sp]
  FFF6CDDC  A00A              mov.l   r2, 24h+var_20[sp]
  FFF6CDDE  E301              mov.l   r1, 24h+var_24[sp]
  FFF6CDE0  8203              mov.b   r3, 24h+var_1C[sp]
  FFF6CDE2  7FB8              clrpsw  i
loc_FFF6CDE4:
  ; XREF IN: 0xFFF6CDE9(Code_Near_Jump)
  FFF6CDE4  FD6A05            mvfc    psw, r5
  FFF6CDE7  7D05              btst    #10h, r5
  FFF6CDE9  21FB              bne.b   loc_FFF6CDE4  ; XREF OUT: 0xFFF6CDE4:loc_FFF6CDE4
  FFF6CDEB  FB42B0200100      mov.l   #byte_120B0, r4  ; XREF OUT: 0x000120B0:byte_120B0
  FFF6CDF1  C540010C          mov.b   1[r4], 24h+var_18[sp]
  FFF6CDF5  C44010            mov.b   [r4], 24h+var_14[sp]
  FFF6CDF8  7FA8              setpsw  i
  FFF6CDFA  B405              movu.b  24h+var_14[sp], r5
  FFF6CDFC  590A0C            movu.b  24h+var_18[sp], r10
  FFF6CDFF  EC06              mov.l   24h+var_24[sp], r6
  FFF6CE01  A80A              mov.l   24h+var_20[sp], r2
  FFF6CE03  751530            mul     #30h, r5 ; '0'
  FFF6CE06  FF23A5            add     r10, r5, r3
  FFF6CE09  FBC2F01C0100      mov.l   #byte_11CF0, r12  ; XREF OUT: 0x00011CF0:byte_11CF0
  FFF6CE0F  FBB2D01E0100      mov.l   #byte_11ED0, r11  ; XREF OUT: 0x00011ED0:byte_11ED0
  FFF6CE15  4B62              add     r6, r2
  FFF6CE17  FF27C3            add     r12, r3, r7
  FFF6CE1A  FF28B3            add     r11, r3, r8
  FFF6CE1D  A10A              mov.l   r2, 24h+var_10[sp]
  FFF6CE1F  A187              mov.l   r7, 24h+var_C[sp]
  FFF6CE21  E70807            mov.l   r8, 24h+var_8[sp]
  FFF6CE24  66DD              mov.l   #0Dh, r13
loc_FFF6CE26:
  ; XREF IN: 0xFFF6CF1B(Code_Near_Jump), 0xFFF6CF4F(Code_Near_Jump)
  FFF6CE26  06850605          cmp     24h+var_10[sp].l, r6
  FFF6CE2A  2305              bltu.b  loc_FFF6CE2F  ; XREF OUT: 0xFFF6CE2F:loc_FFF6CE2F
  FFF6CE2C  382601            bra.w   loc_FFF6CF52  ; XREF OUT: 0xFFF6CF52:loc_FFF6CF52
loc_FFF6CE2F:
  ; XREF IN: 0xFFF6CE2A(Code_Near_Jump)
  FFF6CE2F  5865              movu.b  [r6], r5
  FFF6CE31  F9042000          mov.b   #0, 24h+var_4[sp]
  FFF6CE35  716901            add     #1, r6, r9
  FFF6CE38  61D5              cmp     #0Dh, r5
  FFF6CE3A  2038              beq.b   loc_FFF6CE72  ; XREF OUT: 0xFFF6CE72:loc_FFF6CE72
  FFF6CE3C  61A5              cmp     #0Ah, r5
  FFF6CE3E  2034              beq.b   loc_FFF6CE72  ; XREF OUT: 0xFFF6CE72:loc_FFF6CE72
  FFF6CE40  5863              movu.b  [r6], r3
  FFF6CE42  EF75              mov.l   r7, r5
  FFF6CE44  621A              add     #1, r10
  FFF6CE46  6217              add     #1, r7
  FFF6CE48  C353              mov.b   r3, [r5]
  FFF6CE4A  EF85              mov.l   r8, r5
  FFF6CE4C  6218              add     #1, r8
  FFF6CE4E  C70A0C            mov.b   r10, 24h+var_18[sp]
  FFF6CE51  5BAA              movu.b  r10, r10
  FFF6CE53  EF96              mov.l   r9, r6
  FFF6CE55  A187              mov.l   r7, 24h+var_C[sp]
  FFF6CE57  E70807            mov.l   r8, 24h+var_8[sp]
  FFF6CE5A  C10508            mov.b   24h+var_1C[sp], [r5]
  FFF6CE5D  755A30            cmp     #30h, r10 ; '0'
  FFF6CE60  2906              blt.b   loc_FFF6CE66  ; XREF OUT: 0xFFF6CE66:loc_FFF6CE66
  FFF6CE62  F9042001          mov.b   #1, 24h+var_4[sp]
loc_FFF6CE66:
  ; XREF IN: 0xFFF6CE60(Code_Near_Jump)
  FFF6CE66  FB42DF8C0000      mov.l   #byte_8CDF, r4  ; XREF OUT: 0x00008CDF:byte_8CDF
  FFF6CE6C  F84400            mov.b   #0, [r4]
  FFF6CE6F  38A700            bra.w   loc_FFF6CF16  ; XREF OUT: 0xFFF6CF16:loc_FFF6CF16
loc_FFF6CE72:
  ; XREF IN: 0xFFF6CE3A(Code_Near_Jump), 0xFFF6CE3E(Code_Near_Jump)
  FFF6CE72  FBE2B3C20000      mov.l   #byte_C2B3, r14  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF6CE78  5AE25201          movu.b  152h[r14], r2
  FFF6CE7C  6102              cmp     #0, r2
  FFF6CE7E  2154              bne.b   loc_FFF6CED2  ; XREF OUT: 0xFFF6CED2:loc_FFF6CED2
  FFF6CE80  61D5              cmp     #0Dh, r5
  FFF6CE82  2123              bne.b   loc_FFF6CEA5  ; XREF OUT: 0xFFF6CEA5:loc_FFF6CEA5
  FFF6CE84  FD207D            mov.b   r13, [r7+]
  FFF6CE87  C10808            mov.b   24h+var_1C[sp], [r8]
  FFF6CE8A  754630            mov.l   #30h, r6 ; '0'
  FFF6CE8D  FF03A6            sub     r10, r6, r3
  FFF6CE90  6218              add     #1, r8
  FFF6CE92  6013              sub     #1, r3
  FFF6CE94  EF71              mov.l   r7, r1
  FFF6CE96  6602              mov.l   #0, r2
  FFF6CE98  F9042001          mov.b   #1, 24h+var_4[sp]
  FFF6CE9C  A187              mov.l   r7, 24h+var_C[sp]
  FFF6CE9E  E70807            mov.l   r8, 24h+var_8[sp]
  FFF6CEA1  7F88              sstr.b
  FFF6CEA3  2E68              bra.b   loc_FFF6CF0B  ; XREF OUT: 0xFFF6CF0B:loc_FFF6CF0B
loc_FFF6CEA5:
  ; XREF IN: 0xFFF6CE82(Code_Near_Jump)
  FFF6CEA5  FB42DF8C0000      mov.l   #byte_8CDF, r4  ; XREF OUT: 0x00008CDF:byte_8CDF
  FFF6CEAB  5845              movu.b  [r4], r5
  FFF6CEAD  6105              cmp     #0, r5
  FFF6CEAF  2152              bne.b   loc_FFF6CF01  ; XREF OUT: 0xFFF6CF01:loc_FFF6CF01
  FFF6CEB1  FD207D            mov.b   r13, [r7+]
  FFF6CEB4  C10808            mov.b   24h+var_1C[sp], [r8]
  FFF6CEB7  754630            mov.l   #30h, r6 ; '0'
  FFF6CEBA  FF03A6            sub     r10, r6, r3
  FFF6CEBD  6218              add     #1, r8
  FFF6CEBF  6013              sub     #1, r3
  FFF6CEC1  EF71              mov.l   r7, r1
  FFF6CEC3  6602              mov.l   #0, r2
  FFF6CEC5  F9042001          mov.b   #1, 24h+var_4[sp]
  FFF6CEC9  A187              mov.l   r7, 24h+var_C[sp]
  FFF6CECB  E70807            mov.l   r8, 24h+var_8[sp]
  FFF6CECE  7F88              sstr.b
  FFF6CED0  2E44              bra.b   loc_FFF6CF14  ; XREF OUT: 0xFFF6CF14:loc_FFF6CF14
loc_FFF6CED2:
  ; XREF IN: 0xFFF6CE7E(Code_Near_Jump)
  FFF6CED2  61D5              cmp     #0Dh, r5
  FFF6CED4  2037              beq.b   loc_FFF6CF0B  ; XREF OUT: 0xFFF6CF0B:loc_FFF6CF0B
  FFF6CED6  FB42DF8C0000      mov.l   #byte_8CDF, r4  ; XREF OUT: 0x00008CDF:byte_8CDF
  FFF6CEDC  5845              movu.b  [r4], r5
  FFF6CEDE  6115              cmp     #1, r5
  FFF6CEE0  2121              bne.b   loc_FFF6CF01  ; XREF OUT: 0xFFF6CF01:loc_FFF6CF01
  FFF6CEE2  FD207D            mov.b   r13, [r7+]
  FFF6CEE5  C10808            mov.b   24h+var_1C[sp], [r8]
  FFF6CEE8  754630            mov.l   #30h, r6 ; '0'
  FFF6CEEB  FF03A6            sub     r10, r6, r3
  FFF6CEEE  6218              add     #1, r8
  FFF6CEF0  6013              sub     #1, r3
  FFF6CEF2  EF71              mov.l   r7, r1
  FFF6CEF4  6602              mov.l   #0, r2
  FFF6CEF6  F9042001          mov.b   #1, 24h+var_4[sp]
  FFF6CEFA  A187              mov.l   r7, 24h+var_C[sp]
  FFF6CEFC  E70807            mov.l   r8, 24h+var_8[sp]
  FFF6CEFF  7F88              sstr.b
loc_FFF6CF01:
  ; XREF IN: 0xFFF6CEAF(Code_Near_Jump), 0xFFF6CEE0(Code_Near_Jump)
  FFF6CF01  FB42DF8C0000      mov.l   #byte_8CDF, r4  ; XREF OUT: 0x00008CDF:byte_8CDF
  FFF6CF07  F84400            mov.b   #0, [r4]
  FFF6CF0A  0A                bra.s   loc_FFF6CF14  ; XREF OUT: 0xFFF6CF14:loc_FFF6CF14
loc_FFF6CF0B:
  ; XREF IN: 0xFFF6CEA3(Code_Near_Jump), 0xFFF6CED4(Code_Near_Jump)
  FFF6CF0B  FB42DF8C0000      mov.l   #byte_8CDF, r4  ; XREF OUT: 0x00008CDF:byte_8CDF
  FFF6CF11  F84401            mov.b   #1, [r4]
loc_FFF6CF14:
  ; XREF IN: 0xFFF6CED0(Code_Near_Jump), 0xFFF6CF0A(Code_Near_Jump)
  FFF6CF14  EF96              mov.l   r9, r6
loc_FFF6CF16:
  ; XREF IN: 0xFFF6CE6F(Code_Near_Jump)
  FFF6CF16  590520            movu.b  24h+var_4[sp], r5
  FFF6CF19  6105              cmp     #0, r5
  FFF6CF1B  3A0BFF            beq.w   loc_FFF6CE26  ; XREF OUT: 0xFFF6CE26:loc_FFF6CE26
  FFF6CF1E  590F10            movu.b  24h+var_14[sp], r15
  FFF6CF21  660A              mov.l   #0, r10
  FFF6CF23  621F              add     #1, r15
  FFF6CF25  C70F10            mov.b   r15, 24h+var_14[sp]
  FFF6CF28  5BFF              movu.b  r15, r15
  FFF6CF2A  C70A0C            mov.b   r10, 24h+var_18[sp]
  FFF6CF2D  61AF              cmp     #0Ah, r15
  FFF6CF2F  2907              blt.b   loc_FFF6CF36  ; XREF OUT: 0xFFF6CF36:loc_FFF6CF36
  FFF6CF31  660F              mov.l   #0, r15
  FFF6CF33  C70F10            mov.b   r15, 24h+var_14[sp]
loc_FFF6CF36:
  ; XREF IN: 0xFFF6CF2F(Code_Near_Jump)
  FFF6CF36  EFF3              mov.l   r15, r3
  FFF6CF38  751330            mul     #30h, r3 ; '0'
  FFF6CF3B  FF21C3            add     r12, r3, r1
  FFF6CF3E  FF28B3            add     r11, r3, r8
  FFF6CF41  754330            mov.l   #30h, r3 ; '0'
  FFF6CF44  6602              mov.l   #0, r2
  FFF6CF46  EF17              mov.l   r1, r7
  FFF6CF48  A181              mov.l   r1, 24h+var_C[sp]
  FFF6CF4A  E70807            mov.l   r8, 24h+var_8[sp]
  FFF6CF4D  7F88              sstr.b
  FFF6CF4F  38D7FE            bra.w   loc_FFF6CE26  ; XREF OUT: 0xFFF6CE26:loc_FFF6CE26
loc_FFF6CF52:
  ; XREF IN: 0xFFF6CE2C(Code_Near_Jump)
  FFF6CF52  E306              mov.l   r6, 24h+var_24[sp]
  FFF6CF54  7FB8              clrpsw  i
loc_FFF6CF56:
  ; XREF IN: 0xFFF6CF5B(Code_Near_Jump)
  FFF6CF56  FD6A05            mvfc    psw, r5
  FFF6CF59  7D05              btst    #10h, r5
  FFF6CF5B  21FB              bne.b   loc_FFF6CF56  ; XREF OUT: 0xFFF6CF56:loc_FFF6CF56
  FFF6CF5D  FB42B0200100      mov.l   #byte_120B0, r4  ; XREF OUT: 0x000120B0:byte_120B0
  FFF6CF63  C5040C01          mov.b   24h+var_18[sp], 1[r4]
  FFF6CF67  C10410            mov.b   24h+var_14[sp], [r4]
  FFF6CF6A  7FA8              setpsw  i
  FFF6CF6C  3F6D11            rtsd    #44h, r6-r13
