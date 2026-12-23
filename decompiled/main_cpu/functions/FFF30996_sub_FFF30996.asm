; ============================================================================
; Function: sub_FFF30996
; Address:  0xFFF30996 - 0xFFF30BDD (size=583 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3092B (sub_FFF308DF) [Code_Near_Call]
; Callees (18):
;   -> 0xFFF54E36 (sub_FFF54E36) [Code_Near_Call]
;   -> 0xFFF54DC9 (sub_FFF54DC9) [Code_Near_Call]
;   -> 0xFFF54DF9 (sub_FFF54DF9) [Code_Near_Call]
;   -> 0xFFF54E12 (sub_FFF54E12) [Code_Near_Call]
;   -> 0xFFF54E2B (sub_FFF54E2B) [Code_Near_Call]
;   -> 0xFFF395DA (sub_FFF395DA) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
;   -> 0xFFF1AE70 (sub_FFF1AE70) [Code_Near_Call]
;   -> 0xFFF1AEBA (sub_FFF1AEBA) [Code_Near_Call]
;   -> 0xFFF5CBFC (sub_FFF5CBFC) [Code_Near_Call]
;   -> 0xFFF3096C (sub_FFF3096C) [Code_Near_Call]
;   -> 0xFFF2FCD7 (sub_FFF2FCD7) [Code_Near_Call]
;   -> 0xFFF2F9C5 (sub_FFF2F9C5) [Code_Near_Call]
;   -> 0xFFF2FA3C (sub_FFF2FA3C) [Code_Near_Call]
;   -> 0xFFF2FAB3 (sub_FFF2FAB3) [Code_Near_Call]
;   -> 0xFFF2FE66 (sub_FFF2FE66) [Code_Near_Call]
;   -> 0xFFF2FD51 (sub_FFF2FD51) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
; ============================================================================

sub_FFF30996:
  ; XREF IN: 0xFFF3092B(Code_Near_Call)
  FFF30996  6E6A              pushm   r6-r10
  FFF30998  7100DC            add     #-24h, sp, sp
  FFF3099B  059B4402          bsr.a   sub_FFF54E36  ; XREF OUT: 0xFFF54E36:sub_FFF54E36
  FFF3099F  EF16              mov.l   r1, r6
  FFF309A1  05284402          bsr.a   sub_FFF54DC9  ; XREF OUT: 0xFFF54DC9:sub_FFF54DC9
  FFF309A5  FB7217B20000      mov.l   #byte_B217, r7  ; XREF OUT: 0x0000B217:byte_B217
  FFF309AB  6101              cmp     #0, r1
  FFF309AD  213C              bne.b   loc_FFF309E9  ; XREF OUT: 0xFFF309E9:loc_FFF309E9
  FFF309AF  FB3297C8F9FF      mov.l   #off_FFF9C897, r3  ; XREF OUT: 0xFFF9C897:off_FFF9C897
  FFF309B5  E030              mov.l   [r3], 24h+var_24[sp]
  FFF309B7  E43001            mov.l   [r3], 24h+var_20[sp]
  FFF309BA  710108            add     #24h+var_1C, sp, r1
  FFF309BD  6663              mov.l   #6, r3
  FFF309BF  7542FF            mov.l   #-1, r2
  FFF309C2  7F88              sstr.b
  FFF309C4  FB8EFFFF00        mov.l   #byte_FFFF, r8  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF309C9  F9742500          mov.b   #0, 25h[r7]
  FFF309CD  717121            add     #21h, r7, r1 ; '!'
  FFF309D0  FB229AEAF9FF      mov.l   #aMy_1, r2; "MY "  ; XREF OUT: 0xFFF9EA9A:aMy_1
  FFF309D6  6633              mov.l   #3, r3
  FFF309D8  FB92FFFFFF7F      mov.l   #7FFFFFFFh, r9
  FFF309DE  EF86              mov.l   r8, r6
  FFF309E0  7F8F              smovf
  FFF309E2  F90420FF          mov.b   #-1, 24h+var_4[sp]
  FFF309E6  38C200            bra.w   loc_FFF30AA8  ; XREF OUT: 0xFFF30AA8:loc_FFF30AA8
loc_FFF309E9:
  ; XREF IN: 0xFFF309AD(Code_Near_Jump)
  FFF309E9  EF01              mov.l   sp, r1
  FFF309EB  EF62              mov.l   r6, r2
  FFF309ED  050C4402          bsr.a   sub_FFF54DF9  ; XREF OUT: 0xFFF54DF9:sub_FFF54DF9
  FFF309F1  710104            add     #24h+var_20, sp, r1
  FFF309F4  EF62              mov.l   r6, r2
  FFF309F6  051C4402          bsr.a   sub_FFF54E12  ; XREF OUT: 0xFFF54E12:sub_FFF54E12
  FFF309FA  EF61              mov.l   r6, r1
  FFF309FC  052F4402          bsr.a   sub_FFF54E2B  ; XREF OUT: 0xFFF54E2B:sub_FFF54E2B
  FFF30A00  EF19              mov.l   r1, r9
  FFF30A02  6106              cmp     #0, r6
  FFF30A04  201E              beq.b   loc_FFF30A22  ; XREF OUT: 0xFFF30A22:loc_FFF30A22
  FFF30A06  710110            add     #24h+var_14, sp, r1
  FFF30A09  05D18B00          bsr.a   sub_FFF395DA  ; XREF OUT: 0xFFF395DA:sub_FFF395DA
  FFF30A0D  710214            add     #24h+var_10, sp, r2
  FFF30A10  710108            add     #24h+var_1C, sp, r1
  FFF30A13  6633              mov.l   #3, r3
  FFF30A15  05BDA2FE          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF30A19  FB8EFFFF00        mov.l   #byte_FFFF, r8  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF30A1E  EF86              mov.l   r8, r6
  FFF30A20  2E6F              bra.b   loc_FFF30A8F  ; XREF OUT: 0xFFF30A8F:loc_FFF30A8F
loc_FFF30A22:
  ; XREF IN: 0xFFF30A04(Code_Near_Jump)
  FFF30A22  FB621A0B0000      mov.l   #byte_B1A, r6  ; XREF OUT: 0x00000B1A:byte_B1A
  FFF30A28  EF61              mov.l   r6, r1
  FFF30A2A  6662              mov.l   #6, r2
  FFF30A2C  0544A4FE          bsr.a   sub_FFF1AE70  ; XREF OUT: 0xFFF1AE70:sub_FFF1AE70
  FFF30A30  6101              cmp     #0, r1
  FFF30A32  2049              beq.b   loc_FFF30A7B  ; XREF OUT: 0xFFF30A7B:loc_FFF30A7B
  FFF30A34  FB22140B0000      mov.l   #byte_B14, r2  ; XREF OUT: 0x00000B14:byte_B14
  FFF30A3A  710118            add     #24h+var_C, sp, r1
  FFF30A3D  6663              mov.l   #6, r3
  FFF30A3F  057BA4FE          bsr.a   sub_FFF1AEBA  ; XREF OUT: 0xFFF1AEBA:sub_FFF1AEBA
  FFF30A43  EF62              mov.l   r6, r2
  FFF30A45  71011C            add     #24h+var_8, sp, r1
  FFF30A48  6663              mov.l   #6, r3
  FFF30A4A  0570A4FE          bsr.a   sub_FFF1AEBA  ; XREF OUT: 0xFFF1AEBA:sub_FFF1AEBA
  FFF30A4E  FBA238C30000      mov.l   #byte_C338, r10  ; XREF OUT: 0x0000C338:byte_C338
  FFF30A54  DCA5              mov.w   [r10], r5
  FFF30A56  6355              mul     #5, r5
  FFF30A58  6040              sub     #4, sp
  FFF30A5A  D305              mov.w   r5, 28h+var_28[sp]
  FFF30A5C  710420            add     #28h+var_8, sp, r4
  FFF30A5F  71031C            add     #28h+var_C, sp, r3
  FFF30A62  710220            add     #28h+var_8, sp, r2
  FFF30A65  71011C            add     #28h+var_C, sp, r1
  FFF30A68  0594C102          bsr.a   sub_FFF5CBFC  ; XREF OUT: 0xFFF5CBFC:sub_FFF5CBFC
  FFF30A6C  6240              add     #4, sp
  FFF30A6E  71021C            add     #24h+var_8, sp, r2
  FFF30A71  710108            add     #24h+var_1C, sp, r1
  FFF30A74  6663              mov.l   #6, r3
  FFF30A76  055CA2FE          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF30A7A  0A                bra.s   loc_FFF30A84  ; XREF OUT: 0xFFF30A84:loc_FFF30A84
loc_FFF30A7B:
  ; XREF IN: 0xFFF30A32(Code_Near_Jump)
  FFF30A7B  710108            add     #24h+var_1C, sp, r1
  FFF30A7E  EF62              mov.l   r6, r2
  FFF30A80  6663              mov.l   #6, r3
  FFF30A82  7F8F              smovf
loc_FFF30A84:
  ; XREF IN: 0xFFF30A7A(Code_Near_Jump)
  FFF30A84  FB42100B0000      mov.l   #byte_B10, r4  ; XREF OUT: 0x00000B10:byte_B10
  FFF30A8A  BBC6              movu.w  1Ch[r4], r6
  FFF30A8C  5D480F            movu.w  1Eh[r4], r8
loc_FFF30A8F:
  ; XREF IN: 0xFFF30A20(Code_Near_Jump)
  FFF30A8F  F9742500          mov.b   #0, 25h[r7]
  FFF30A93  717121            add     #21h, r7, r1 ; '!'
  FFF30A96  FB229AEAF9FF      mov.l   #aMy_1, r2; "MY "  ; XREF OUT: 0xFFF9EA9A:aMy_1
  FFF30A9C  6633              mov.l   #3, r3
  FFF30A9E  7F8F              smovf
  FFF30AA0  710220            add     #24h+var_4, sp, r2
  FFF30AA3  5F61              movu.w  r6, r1
  FFF30AA5  39C7FE            bsr.w   sub_FFF3096C  ; XREF OUT: 0xFFF3096C:sub_FFF3096C
loc_FFF30AA8:
  ; XREF IN: 0xFFF309E6(Code_Near_Jump)
  FFF30AA8  590320            movu.b  24h+var_4[sp], r3
  FFF30AAB  F17704            bset    #7, 4[r7].b
  FFF30AAE  7553FF            cmp     #-1, r3
  FFF30AB1  210F              bne.b   loc_FFF30AC0  ; XREF OUT: 0xFFF30AC0:loc_FFF30AC0
  FFF30AB3  F17E04            bclr    #6, 4[r7].b
  FFF30AB6  B175              movu.b  4[r7], r5
  FFF30AB8  7625CF00          and     #0CFh, r5
  FFF30ABC  8175              mov.b   r5, 4[r7]
  FFF30ABE  2E75              bra.b   loc_FFF30B33  ; XREF OUT: 0xFFF30B33:loc_FFF30B33
loc_FFF30AC0:
  ; XREF IN: 0xFFF30AB1(Code_Near_Jump)
  FFF30AC0  F17604            bset    #6, 4[r7].b
  FFF30AC3  B175              movu.b  4[r7], r5
  FFF30AC5  FBA238C30000      mov.l   #byte_C338, r10  ; XREF OUT: 0x0000C338:byte_C338
  FFF30ACB  7625CF00          and     #0CFh, r5
  FFF30ACF  7845              bset    #4, r5
  FFF30AD1  8175              mov.b   r5, 4[r7]
  FFF30AD3  59A5DA            movu.b  0DAh[r10], r5
  FFF30AD6  6125              cmp     #2, r5
  FFF30AD8  17                beq.s   loc_FFF30ADF  ; XREF OUT: 0xFFF30ADF:loc_FFF30ADF
  FFF30AD9  6105              cmp     #0, r5
  FFF30ADB  2024              beq.b   loc_FFF30AFF  ; XREF OUT: 0xFFF30AFF:loc_FFF30AFF
  FFF30ADD  2E46              bra.b   loc_FFF30B23  ; XREF OUT: 0xFFF30B23:loc_FFF30B23
loc_FFF30ADF:
  ; XREF IN: 0xFFF30AD8(Code_Near_Jump)
  FFF30ADF  713508            add     #8, r3, r5
  FFF30AE2  EF54              mov.l   r5, r4
  FFF30AE4  FD748410          div     #10h, r4
  FFF30AE8  751410            mul     #10h, r4
  FFF30AEB  4345              sub     r4, r5
  FFF30AED  B17C              movu.b  5[r7], r4
  FFF30AEF  64F5              and     #0Fh, r5
  FFF30AF1  64F4              and     #0Fh, r4
  FFF30AF3  6C45              shll    #4, r5
  FFF30AF5  5754              or      r5, r4
  FFF30AF7  7624F000          and     #0F0h, r4
  FFF30AFB  7834              bset    #3, r4
  FFF30AFD  2E34              bra.b   loc_FFF30B31  ; XREF OUT: 0xFFF30B31:loc_FFF30B31
loc_FFF30AFF:
  ; XREF IN: 0xFFF30ADB(Code_Near_Jump)
  FFF30AFF  B17D              movu.b  5[r7], r5
  FFF30B01  754410            mov.l   #10h, r4
  FFF30B04  64F5              and     #0Fh, r5
  FFF30B06  4334              sub     r3, r4
  FFF30B08  817D              mov.b   r5, 5[r7]
  FFF30B0A  EF45              mov.l   r4, r5
  FFF30B0C  FD748510          div     #10h, r5
  FFF30B10  751510            mul     #10h, r5
  FFF30B13  4354              sub     r5, r4
  FFF30B15  B17D              movu.b  5[r7], r5
  FFF30B17  64F4              and     #0Fh, r4
  FFF30B19  7625F000          and     #0F0h, r5
  FFF30B1D  5745              or      r4, r5
  FFF30B1F  817D              mov.b   r5, 5[r7]
  FFF30B21  2E12              bra.b   loc_FFF30B33  ; XREF OUT: 0xFFF30B33:loc_FFF30B33
loc_FFF30B23:
  ; XREF IN: 0xFFF30ADD(Code_Near_Jump)
  FFF30B23  B17C              movu.b  5[r7], r4
  FFF30B25  64F3              and     #0Fh, r3
  FFF30B27  64F4              and     #0Fh, r4
  FFF30B29  6C43              shll    #4, r3
  FFF30B2B  5734              or      r3, r4
  FFF30B2D  7624F000          and     #0F0h, r4
loc_FFF30B31:
  ; XREF IN: 0xFFF30AFD(Code_Near_Jump)
  FFF30B31  817C              mov.b   r4, 5[r7]
loc_FFF30B33:
  ; XREF IN: 0xFFF30ABE(Code_Near_Jump), 0xFFF30B21(Code_Near_Jump)
  FFF30B33  71712E            add     #2Eh, r7, r1 ; '.'
  FFF30B36  5F62              movu.w  r6, r2
  FFF30B38  399FF1            bsr.w   sub_FFF2FCD7  ; XREF OUT: 0xFFF2FCD7:sub_FFF2FCD7
  FFF30B3B  FBA238C30000      mov.l   #byte_C338, r10  ; XREF OUT: 0x0000C338:byte_C338
  FFF30B41  59A315            movu.b  15h[r10], r3
  FFF30B44  EF02              mov.l   sp, r2
  FFF30B46  717106            add     #6, r7, r1
  FFF30B49  397CEE            bsr.w   sub_FFF2F9C5  ; XREF OUT: 0xFFF2F9C5:sub_FFF2F9C5
  FFF30B4C  59A315            movu.b  15h[r10], r3
  FFF30B4F  710204            add     #24h+var_20, sp, r2
  FFF30B52  717110            add     #10h, r7, r1
  FFF30B55  39E7EE            bsr.w   sub_FFF2FA3C  ; XREF OUT: 0xFFF2FA3C:sub_FFF2FA3C
  FFF30B58  710304            add     #24h+var_20, sp, r3
  FFF30B5B  EF02              mov.l   sp, r2
  FFF30B5D  71711B            add     #1Bh, r7, r1
  FFF30B60  3953EF            bsr.w   sub_FFF2FAB3  ; XREF OUT: 0xFFF2FAB3:sub_FFF2FAB3
  FFF30B63  59A316            movu.b  16h[r10], r3
  FFF30B66  717126            add     #26h, r7, r1 ; '&'
  FFF30B69  6614              mov.l   #1, r4
  FFF30B6B  EF92              mov.l   r9, r2
  FFF30B6D  39F9F2            bsr.w   sub_FFF2FE66  ; XREF OUT: 0xFFF2FE66:sub_FFF2FE66
  FFF30B70  59A317            movu.b  17h[r10], r3
  FFF30B73  717132            add     #32h, r7, r1 ; '2'
  FFF30B76  EF82              mov.l   r8, r2
  FFF30B78  39D9F1            bsr.w   sub_FFF2FD51  ; XREF OUT: 0xFFF2FD51:sub_FFF2FD51
  FFF30B7B  710109            add     #24h+var_1B, sp, r1
  FFF30B7E  6612              mov.l   #1, r2
  FFF30B80  05F0A2FE          bsr.a   sub_FFF1AE70  ; XREF OUT: 0xFFF1AE70:sub_FFF1AE70
  FFF30B84  6101              cmp     #0, r1
  FFF30B86  2117              bne.b   loc_FFF30B9D  ; XREF OUT: 0xFFF30B9D:loc_FFF30B9D
  FFF30B88  71713A            add     #3Ah, r7, r1 ; ':'
  FFF30B8B  6683              mov.l   #8, r3
  FFF30B8D  754214            mov.l   #14h, r2
  FFF30B90  7F88              sstr.b
  FFF30B92  F9743C3A          mov.b   #3Ah, 3Ch[r7] ; ':'
  FFF30B96  F9743F3A          mov.b   #3Ah, 3Fh[r7] ; ':'
  FFF30B9A  3F6A0E            rtsd    #38h, r6-r10 ; '8'
loc_FFF30B9D:
  ; XREF IN: 0xFFF30B86(Code_Near_Jump)
  FFF30B9D  71763A            add     #3Ah, r7, r6 ; ':'
  FFF30BA0  EF61              mov.l   r6, r1
  FFF30BA2  6683              mov.l   #8, r3
  FFF30BA4  754220            mov.l   #20h, r2 ; ' '
  FFF30BA7  7F88              sstr.b
  FFF30BA9  710108            add     #24h+var_1C, sp, r1
  FFF30BAC  6644              mov.l   #4, r4
  FFF30BAE  754330            mov.l   #30h, r3 ; '0'
  FFF30BB1  6612              mov.l   #1, r2
  FFF30BB3  05A074FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF30BB7  710108            add     #24h+var_1C, sp, r1
  FFF30BBA  66F4              mov.l   #0Fh, r4
  FFF30BBC  754330            mov.l   #30h, r3 ; '0'
  FFF30BBF  6662              mov.l   #6, r2
  FFF30BC1  059274FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF30BC5  D10604            mov.w   24h+var_1C[sp], [r6]
  FFF30BC8  F9743C3A          mov.b   #3Ah, 3Ch[r7] ; ':'
  FFF30BCC  71743D            add     #3Dh, r7, r4 ; '='
  FFF30BCF  D10405            mov.w   24h+var_1A[sp], [r4]
  FFF30BD2  F9743F3A          mov.b   #3Ah, 3Fh[r7] ; ':'
  FFF30BD6  D5070620          mov.w   24h+var_18[sp], 40h[r7]
  FFF30BDA  3F6A0E            rtsd    #38h, r6-r10
