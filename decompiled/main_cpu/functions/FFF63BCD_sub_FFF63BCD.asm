; ============================================================================
; Function: sub_FFF63BCD
; Address:  0xFFF63BCD - 0xFFF63CF6 (size=297 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64811 (sub_FFF647EA) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF77F19 (sub_FFF77F19) [Code_Near_Call]
;   -> 0xFFF6438C (sub_FFF6438C) [Code_Near_Call]
;   -> 0xFFF6462B (sub_FFF6462B) [Code_Near_Call]
;   -> 0xFFF64684 (sub_FFF64684) [Code_Near_Call]
;   -> 0xFFF61C24 (sub_FFF61C24) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9F123: 'C:\\IC-7100\\VoiceTx'
; ============================================================================

sub_FFF63BCD:
  ; XREF IN: 0xFFF64811(Code_Near_Call)
  FFF63BCD  6E6B              pushm   r6-r11
  FFF63BCF  60C0              sub     #0Ch, sp
  FFF63BD1  6609              mov.l   #0, r9
  FFF63BD3  EF28              mov.l   r2, r8
  FFF63BD5  EF17              mov.l   r1, r7
  FFF63BD7  5B3B              movu.b  r3, r11
  FFF63BD9  EF01              mov.l   sp, r1
  FFF63BDB  6683              mov.l   #8, r3
  FFF63BDD  EF92              mov.l   r9, r2
  FFF63BDF  EF4A              mov.l   r4, r10
  FFF63BE1  7F88              sstr.b
  FFF63BE3  610B              cmp     #0, r11
  FFF63BE5  2038              beq.b   loc_FFF63C1D  ; XREF OUT: 0xFFF63C1D:loc_FFF63C1D
  FFF63BE7  FB1222180100      mov.l   #byte_11822, r1  ; XREF OUT: 0x00011822:byte_11822
  FFF63BED  FB2223F1F9FF      mov.l   #aCIc7100Voicetx_1, r2; "C:\\IC-7100\\VoiceTx"  ; XREF OUT: 0xFFF9F123:aCIc7100Voicetx_1
  FFF63BF3  754312            mov.l   #12h, r3
  FFF63BF6  6606              mov.l   #0, r6
  FFF63BF8  7F83              scmpu
  FFF63BFA  2117              bne.b   loc_FFF63C11  ; XREF OUT: 0xFFF63C11:loc_FFF63C11
  FFF63BFC  FB42461C0100      mov.l   #byte_11C46, r4  ; XREF OUT: 0x00011C46:byte_11C46
  FFF63C02  5844              movu.b  [r4], r4
  FFF63C04  FB52BC170000      mov.l   #byte_17BC, r5  ; XREF OUT: 0x000017BC:byte_17BC
  FFF63C0A  751418            mul     #18h, r4
  FFF63C0D  4B45              add     r4, r5
  FFF63C0F  EC56              mov.l   [r5], r6
loc_FFF63C11:
  ; XREF IN: 0xFFF63BFA(Code_Near_Jump)
  FFF63C11  FB1222180100      mov.l   #byte_11822, r1  ; XREF OUT: 0x00011822:byte_11822
  FFF63C17  EF72              mov.l   r7, r2
  FFF63C19  EF63              mov.l   r6, r3
  FFF63C1B  2E39              bra.b   loc_FFF63C54  ; XREF OUT: 0xFFF63C54:loc_FFF63C54
loc_FFF63C1D:
  ; XREF IN: 0xFFF63BE5(Code_Near_Jump)
  FFF63C1D  F9020222180100    mov.l   #byte_11822, 0Ch+var_4[sp]  ; XREF OUT: 0x00011822:byte_11822
  FFF63C24  FB62BF180100      mov.l   #byte_118BF, r6  ; XREF OUT: 0x000118BF:byte_118BF
loc_FFF63C2A:
  ; XREF IN: 0xFFF63C38(Code_Near_Jump)
  FFF63C2A  754314            mov.l   #14h, r3
  FFF63C2D  710108            add     #0Ch+var_4, sp, r1
  FFF63C30  EF62              mov.l   r6, r2
  FFF63C32  05E74201          bsr.a   sub_FFF77F19  ; XREF OUT: 0xFFF77F19:sub_FFF77F19
  FFF63C36  6111              cmp     #1, r1
  FFF63C38  21F2              bne.b   loc_FFF63C2A  ; XREF OUT: 0xFFF63C2A:loc_FFF63C2A
  FFF63C3A  FB521C78F8FF      mov.l   #unk_FFF8781C, r5  ; XREF OUT: 0xFFF8781C:unk_FFF8781C
  FFF63C40  FB3220190000      mov.l   #byte_1920, r3  ; XREF OUT: 0x00001920:byte_1920
  FFF63C46  ABD4              mov.l   38h[r5], r4
  FFF63C48  EC35              mov.l   [r3], r5
  FFF63C4A  EF61              mov.l   r6, r1
  FFF63C4C  6C35              shll    #3, r5
  FFF63C4E  4B54              add     r5, r4
  FFF63C50  EC43              mov.l   [r4], r3
  FFF63C52  EF72              mov.l   r7, r2
loc_FFF63C54:
  ; XREF IN: 0xFFF63C1B(Code_Near_Jump)
  FFF63C54  393807            bsr.w   sub_FFF6438C  ; XREF OUT: 0xFFF6438C:sub_FFF6438C
  FFF63C57  711600            add     #0, r1, r6
  FFF63C5A  3B8100            bne.w   loc_FFF63CDB  ; XREF OUT: 0xFFF63CDB:loc_FFF63CDB
  FFF63C5D  EC71              mov.l   [r7], r1
  FFF63C5F  FB2249180000      mov.l   #byte_1849, r2  ; XREF OUT: 0x00001849:byte_1849
  FFF63C65  6603              mov.l   #0, r3
  FFF63C67  39C409            bsr.w   sub_FFF6462B  ; XREF OUT: 0xFFF6462B:sub_FFF6462B
  FFF63C6A  C3A1              mov.b   r1, [r10]
  FFF63C6C  711900            add     #0, r1, r9
  FFF63C6F  200D              beq.b   loc_FFF63C7C  ; XREF OUT: 0xFFF63C7C:loc_FFF63C7C
  FFF63C71  EC71              mov.l   [r7], r1
  FFF63C73  EF02              mov.l   sp, r2
  FFF63C75  6603              mov.l   #0, r3
  FFF63C77  390D0A            bsr.w   sub_FFF64684  ; XREF OUT: 0xFFF64684:sub_FFF64684
  FFF63C7A  C3A1              mov.b   r1, [r10]
loc_FFF63C7C:
  ; XREF IN: 0xFFF63C6F(Code_Near_Jump)
  FFF63C7C  6101              cmp     #0, r1
  FFF63C7E  201F              beq.b   loc_FFF63C9D  ; XREF OUT: 0xFFF63C9D:loc_FFF63C9D
  FFF63C80  6108              cmp     #0, r8
  FFF63C82  2B0B              ble.b   loc_FFF63C8D  ; XREF OUT: 0xFFF63C8D:loc_FFF63C8D
  FFF63C84  06850801          cmp     0Ch+var_8[sp].l, r8
  FFF63C88  2205              bgeu.b  loc_FFF63C8D  ; XREF OUT: 0xFFF63C8D:loc_FFF63C8D
  FFF63C8A  E70801            mov.l   r8, 0Ch+var_8[sp]
loc_FFF63C8D:
  ; XREF IN: 0xFFF63C82(Code_Near_Jump), 0xFFF63C88(Code_Near_Jump)
  FFF63C8D  EC05              mov.l   0Ch+var_C[sp], r5
  FFF63C8F  FB421C180000      mov.l   #byte_181C, r4  ; XREF OUT: 0x0000181C:byte_181C
  FFF63C95  E504010C          mov.l   0Ch+var_8[sp], 30h[r4]
  FFF63C99  6245              add     #4, r5
  FFF63C9B  2E0C              bra.b   loc_FFF63CA7  ; XREF OUT: 0xFFF63CA7:loc_FFF63CA7
loc_FFF63C9D:
  ; XREF IN: 0xFFF63C7E(Code_Near_Jump)
  FFF63C9D  6605              mov.l   #0, r5
  FFF63C9F  FB421C180000      mov.l   #byte_181C, r4  ; XREF OUT: 0x0000181C:byte_181C
  FFF63CA5  A345              mov.l   r5, 30h[r4]
loc_FFF63CA7:
  ; XREF IN: 0xFFF63C9B(Code_Near_Jump)
  FFF63CA7  FB4234190000      mov.l   #byte_1934, r4  ; XREF OUT: 0x00001934:byte_1934
  FFF63CAD  E345              mov.l   r5, [r4]
  FFF63CAF  58A5              movu.b  [r10], r5
  FFF63CB1  6105              cmp     #0, r5
  FFF63CB3  2028              beq.b   loc_FFF63CDB  ; XREF OUT: 0xFFF63CDB:loc_FFF63CDB
  FFF63CB5  610B              cmp     #0, r11
  FFF63CB7  2113              bne.b   loc_FFF63CCA  ; XREF OUT: 0xFFF63CCA:loc_FFF63CCA
  FFF63CB9  EC71              mov.l   [r7], r1
  FFF63CBB  FB2250180000      mov.l   #byte_1850, r2  ; XREF OUT: 0x00001850:byte_1850
  FFF63CC1  6603              mov.l   #0, r3
  FFF63CC3  3961DF            bsr.w   sub_FFF61C24  ; XREF OUT: 0xFFF61C24:sub_FFF61C24
  FFF63CC6  6101              cmp     #0, r1
  FFF63CC8  2113              bne.b   loc_FFF63CDB  ; XREF OUT: 0xFFF63CDB:loc_FFF63CDB
loc_FFF63CCA:
  ; XREF IN: 0xFFF63CB7(Code_Near_Jump)
  FFF63CCA  FB226CCEF9FF      mov.l   #(aM_5+9), r2; "         "  ; XREF OUT: 0xFFF9CE6C
  FFF63CD0  FB1250180000      mov.l   #byte_1850, r1  ; XREF OUT: 0x00001850:byte_1850
  FFF63CD6  754387            mov.l   #-79h, r3
  FFF63CD9  7F8F              smovf
loc_FFF63CDB:
  ; XREF IN: 0xFFF63C5A(Code_Near_Jump), 0xFFF63CB3(Code_Near_Jump), 0xFFF63CC8(Code_Near_Jump)
  FFF63CDB  FB42DC180000      mov.l   #byte_18DC, r4  ; XREF OUT: 0x000018DC:byte_18DC
  FFF63CE1  FB221C180000      mov.l   #byte_181C, r2  ; XREF OUT: 0x0000181C:byte_181C
  FFF63CE7  EC41              mov.l   [r4], r1
  FFF63CE9  C7292C            mov.b   r9, 2Ch[r2]
  FFF63CEC  7543BC            mov.l   #-44h, r3
  FFF63CEF  7F8F              smovf
  FFF63CF1  EF61              mov.l   r6, r1
  FFF63CF3  3F6B09            rtsd    #24h, r6-r11
