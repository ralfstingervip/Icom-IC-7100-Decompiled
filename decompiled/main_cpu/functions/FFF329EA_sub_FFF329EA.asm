; ============================================================================
; Function: sub_FFF329EA
; Address:  0xFFF329EA - 0xFFF32B4F (size=421 bytes, chunks=2)
; Callers (2):
;   <- 0xFFF2EA69 (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF32C84 (sub_FFF32C52) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF2BE21 (sub_FFF2BE21) [Code_Near_Call]
;   -> 0xFFF1B36A (sub_FFF1B36A) [Code_Near_Call]
;   -> 0xFFF14ACF (sub_FFF14ACF) [Code_Near_Call]
;   -> 0xFFF14194 (sub_FFF14194) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
;   -> 0xFFF3F3F3 (sub_FFF3F3F3) [Code_Near_Call]
;   -> 0xFFF32B9E (sub_FFF32B9E) [Code_Near_Call]
;   -> 0xFFF32B4F (sub_FFF32B4F) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9EB2A: '(RT )'
;   0xFFF9EB30: '(d )'
; ============================================================================

; --- Chunk 0xFFF329EA..0xFFF32B4F ---
sub_FFF329EA:
  ; XREF IN: 0xFFF2EA69(Code_Near_Call), 0xFFF32C84(Code_Near_Call)
  FFF329EA  EF3F              mov.l   r3, r15
  FFF329EC  6603              mov.l   #0, r3
  FFF329EE  5F44              movu.w  r4, r4
  FFF329F0  5B22              movu.b  r2, r2
  FFF329F2  EF35              mov.l   r3, r5
  FFF329F4  75546E            cmp     #6Eh, r4 ; 'n'
  FFF329F7  201D              beq.b   loc_FFF32A14  ; XREF OUT: 0xFFF32A14:loc_FFF32A14
  FFF329F9  75546F            cmp     #6Fh, r4 ; 'o'
  FFF329FC  201C              beq.b   loc_FFF32A18  ; XREF OUT: 0xFFF32A18:loc_FFF32A18
  FFF329FE  755470            cmp     #70h, r4 ; 'p'
  FFF32A01  201B              beq.b   loc_FFF32A1C  ; XREF OUT: 0xFFF32A1C:loc_FFF32A1C
  FFF32A03  75542F            cmp     #2Fh, r4 ; '/'
  FFF32A06  201B              beq.b   loc_FFF32A21  ; XREF OUT: 0xFFF32A21:loc_FFF32A21
  FFF32A08  7554C5            cmp     #-3Bh, r4
  FFF32A0B  2019              beq.b   loc_FFF32A24  ; XREF OUT: 0xFFF32A24:loc_FFF32A24
  FFF32A0D  7554C6            cmp     #-3Ah, r4
  FFF32A10  2019              beq.b   loc_FFF32A29  ; XREF OUT: 0xFFF32A29:loc_FFF32A29
  FFF32A12  2E1B              bra.b   loc_FFF32A2D  ; XREF OUT: 0xFFF32A2D:loc_FFF32A2D
loc_FFF32A14:
  ; XREF IN: 0xFFF329F7(Code_Near_Jump)
  FFF32A14  66E5              mov.l   #0Eh, r5
  FFF32A16  2E17              bra.b   loc_FFF32A2D  ; XREF OUT: 0xFFF32A2D:loc_FFF32A2D
loc_FFF32A18:
  ; XREF IN: 0xFFF329FC(Code_Near_Jump)
  FFF32A18  66F5              mov.l   #0Fh, r5
  FFF32A1A  2E13              bra.b   loc_FFF32A2D  ; XREF OUT: 0xFFF32A2D:loc_FFF32A2D
loc_FFF32A1C:
  ; XREF IN: 0xFFF32A01(Code_Near_Jump)
  FFF32A1C  754510            mov.l   #10h, r5
  FFF32A1F  2E0E              bra.b   loc_FFF32A2D  ; XREF OUT: 0xFFF32A2D:loc_FFF32A2D
loc_FFF32A21:
  ; XREF IN: 0xFFF32A06(Code_Near_Jump)
  FFF32A21  6665              mov.l   #6, r5
  FFF32A23  0A                bra.s   loc_FFF32A2D  ; XREF OUT: 0xFFF32A2D:loc_FFF32A2D
loc_FFF32A24:
  ; XREF IN: 0xFFF32A0B(Code_Near_Jump)
  FFF32A24  6613              mov.l   #1, r3
  FFF32A26  6625              mov.l   #2, r5
  FFF32A28  0D                bra.s   loc_FFF32A2D  ; XREF OUT: 0xFFF32A2D:loc_FFF32A2D
loc_FFF32A29:
  ; XREF IN: 0xFFF32A10(Code_Near_Jump)
  FFF32A29  6613              mov.l   #1, r3
  FFF32A2B  6635              mov.l   #3, r5
loc_FFF32A2D:
  ; XREF IN: 0xFFF32A12(Code_Near_Jump), 0xFFF32A16(Code_Near_Jump), 0xFFF32A1A(Code_Near_Jump), 0xFFF32A1F(Code_Near_Jump), 0xFFF32A23(Code_Near_Jump), 0xFFF32A28(Code_Near_Jump)
  FFF32A2D  6103              cmp     #0, r3
  FFF32A2F  10                beq.s   loc_FFF32A37  ; XREF OUT: 0xFFF32A37:loc_FFF32A37
  FFF32A30  EFF3              mov.l   r15, r3
  FFF32A32  EF54              mov.l   r5, r4
  FFF32A34  38DE01            bra.w   loc_FFF32C12  ; XREF OUT: 0xFFF32C12:loc_FFF32C12
loc_FFF32A37:
  ; XREF IN: 0xFFF32A2F(Code_Near_Jump)
  FFF32A37  EFF3              mov.l   r15, r3
  FFF32A39  EF54              mov.l   r5, r4
  FFF32A3B  6E6A              pushm   r6-r10
  FFF32A3D  EF39              mov.l   r3, r9
  FFF32A3F  EF1A              mov.l   r1, r10
  FFF32A41  EF26              mov.l   r2, r6
  FFF32A43  5B47              movu.b  r4, r7
  FFF32A45  39DC93            bsr.w   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF32A48  6605              mov.l   #0, r5
  FFF32A4A  6101              cmp     #0, r1
  FFF32A4C  1B                bne.s   loc_FFF32A4F  ; XREF OUT: 0xFFF32A4F:loc_FFF32A4F
  FFF32A4D  6615              mov.l   #1, r5
loc_FFF32A4F:
  ; XREF IN: 0xFFF32A4C(Code_Near_Jump)
  FFF32A4F  C395              mov.b   r5, [r9]
  FFF32A51  5B63              movu.b  r6, r3
  FFF32A53  EFA1              mov.l   r10, r1
  FFF32A55  754220            mov.l   #20h, r2 ; ' '
  FFF32A58  7F88              sstr.b
  FFF32A5A  EF75              mov.l   r7, r5
  FFF32A5C  FB82585BF8FF      mov.l   #unk_FFF85B58, r8  ; XREF OUT: 0xFFF85B58:unk_FFF85B58
  FFF32A62  751524            mul     #24h, r5 ; '$'
  FFF32A65  4B58              add     r5, r8
  FFF32A67  EC81              mov.l   [r8], r1
  FFF32A69  6101              cmp     #0, r1
  FFF32A6B  3AE100            beq.w   loc_FFF32B4C  ; XREF OUT: 0xFFF32B4C:loc_FFF32B4C
  FFF32A6E  755710            cmp     #10h, r7
  FFF32A71  213A              bne.b   loc_FFF32AAB  ; XREF OUT: 0xFFF32AAB:loc_FFF32AAB
  FFF32A73  598204            movu.b  4[r8], r2
  FFF32A76  05F488FE          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF32A7A  EF16              mov.l   r1, r6
  FFF32A7C  055320FE          bsr.a   sub_FFF14ACF  ; XREF OUT: 0xFFF14ACF:sub_FFF14ACF
  FFF32A80  EF17              mov.l   r1, r7
  FFF32A82  EC82              mov.l   [r8], r2
  FFF32A84  4716              cmp     r1, r6
  FFF32A86  2A0B              bgt.b   loc_FFF32A91  ; XREF OUT: 0xFFF32A91:loc_FFF32A91
  FFF32A88  EF63              mov.l   r6, r3
  FFF32A8A  EFA1              mov.l   r10, r1
  FFF32A8C  7F8F              smovf
  FFF32A8E  3F6A05            rtsd    #14h, r6-r10
loc_FFF32A91:
  ; XREF IN: 0xFFF32A86(Code_Near_Jump)
  FFF32A91  EFA1              mov.l   r10, r1
  FFF32A93  EF73              mov.l   r7, r3
  FFF32A95  7F8F              smovf
  FFF32A97  FF21A7            add     r10, r7, r1
  FFF32A9A  F81415            mov.b   #15h, [r1]
  FFF32A9D  EC82              mov.l   [r8], r2
  FFF32A9F  6211              add     #1, r1
  FFF32AA1  4B72              add     r7, r2
  FFF32AA3  FF0376            sub     r7, r6, r3
  FFF32AA6  7F8F              smovf
  FFF32AA8  3F6A05            rtsd    #14h, r6-r10
loc_FFF32AAB:
  ; XREF IN: 0xFFF32A71(Code_Near_Jump)
  FFF32AAB  6167              cmp     #6, r7
  FFF32AAD  2147              bne.b   loc_FFF32AF4  ; XREF OUT: 0xFFF32AF4:loc_FFF32AF4
  FFF32AAF  F89401            mov.b   #1, [r9]
  FFF32AB2  FB12FBB10000      mov.l   #byte_B1FB, r1  ; XREF OUT: 0x0000B1FB:byte_B1FB
  FFF32AB8  FB222AEBF9FF      mov.l   #aRt_0, r2; "(RT )"  ; XREF OUT: 0xFFF9EB2A:aRt_0
  FFF32ABE  6653              mov.l   #5, r3
  FFF32AC0  7F8F              smovf
  FFF32AC2  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF32AC8  594540            movu.b  40h[r4], r5
  FFF32ACB  FB12FBB10000      mov.l   #byte_B1FB, r1  ; XREF OUT: 0x0000B1FB:byte_B1FB
  FFF32AD1  FDDA54            shll    #1Ah, r5, r4
  FFF32AD4  69C4              shlr    #1Ch, r4
  FFF32AD6  714530            add     #30h, r4, r5 ; '0'
  FFF32AD9  809D              mov.b   r5, 3[r1]
  FFF32ADB  5B45              movu.b  r4, r5
  FFF32ADD  6015              sub     #1, r5
  FFF32ADF  FB228ED10000      mov.l   #byte_D18E, r2  ; XREF OUT: 0x0000D18E:byte_D18E
  FFF32AE5  751546            mul     #46h, r5 ; 'F'
  FFF32AE8  598304            movu.b  4[r8], r3
  FFF32AEB  4B52              add     r5, r2
  FFF32AED  EFA1              mov.l   r10, r1
  FFF32AEF  7F8F              smovf
  FFF32AF1  3F6A05            rtsd    #14h, r6-r10
loc_FFF32AF4:
  ; XREF IN: 0xFFF32AAD(Code_Near_Jump)
  FFF32AF4  6187              cmp     #8, r7
  FFF32AF6  214D              bne.b   loc_FFF32B43  ; XREF OUT: 0xFFF32B43:loc_FFF32B43
  FFF32AF8  FBF2FBB10000      mov.l   #byte_B1FB, r15  ; XREF OUT: 0x0000B1FB:byte_B1FB
  FFF32AFE  FB4230EBF9FF      mov.l   #aD_2, r4; "(d )"  ; XREF OUT: 0xFFF9EB30:aD_2
  FFF32B04  E04F              mov.l   [r4], [r15]
  FFF32B06  FB620DC10000      mov.l   #byte_C10D, r6  ; XREF OUT: 0x0000C10D:byte_C10D
  FFF32B0C  C46F02            mov.b   [r6], 2[r15]
  FFF32B0F  71F102            add     #2, r15, r1
  FFF32B12  EF12              mov.l   r1, r2
  FFF32B14  6613              mov.l   #1, r3
  FFF32B16  057E16FE          bsr.a   sub_FFF14194  ; XREF OUT: 0xFFF14194:sub_FFF14194
  FFF32B1A  FB12FBB10000      mov.l   #byte_B1FB, r1  ; XREF OUT: 0x0000B1FB:byte_B1FB
  FFF32B20  66F4              mov.l   #0Fh, r4
  FFF32B22  754330            mov.l   #30h, r3 ; '0'
  FFF32B25  754214            mov.l   #14h, r2
  FFF32B28  052B55FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF32B2C  5865              movu.b  [r6], r5
  FFF32B2E  FB2237BF0000      mov.l   #byte_BF37, r2  ; XREF OUT: 0x0000BF37:byte_BF37
  FFF32B34  751518            mul     #18h, r5
  FFF32B37  598304            movu.b  4[r8], r3
  FFF32B3A  4B52              add     r5, r2
  FFF32B3C  EFA1              mov.l   r10, r1
  FFF32B3E  7F8F              smovf
  FFF32B40  3F6A05            rtsd    #14h, r6-r10
loc_FFF32B43:
  ; XREF IN: 0xFFF32AF6(Code_Near_Jump)
  FFF32B43  598304            movu.b  4[r8], r3
  FFF32B46  EF12              mov.l   r1, r2
  FFF32B48  EFA1              mov.l   r10, r1
  FFF32B4A  7F8F              smovf
loc_FFF32B4C:
  ; XREF IN: 0xFFF32A6B(Code_Near_Jump)
  FFF32B4C  3F6A05            rtsd    #14h, r6-r10
; --- Chunk 0xFFF32C12..0xFFF32C52 ---
loc_FFF32C12:
  ; XREF IN: 0xFFF32A34(Code_Near_Jump)
  FFF32C12  6E68              pushm   r6-r8
  FFF32C14  5B46              movu.b  r4, r6
  FFF32C16  EF65              mov.l   r6, r5
  FFF32C18  FB72585BF8FF      mov.l   #unk_FFF85B58, r7  ; XREF OUT: 0xFFF85B58:unk_FFF85B58
  FFF32C1E  751524            mul     #24h, r5 ; '$'
  FFF32C21  F83401            mov.b   #1, [r3]
  FFF32C24  5B23              movu.b  r2, r3
  FFF32C26  754220            mov.l   #20h, r2 ; ' '
  FFF32C29  EF18              mov.l   r1, r8
  FFF32C2B  4B57              add     r5, r7
  FFF32C2D  7F88              sstr.b
  FFF32C2F  6126              cmp     #2, r6
  FFF32C31  17                beq.s   loc_FFF32C38  ; XREF OUT: 0xFFF32C38:loc_FFF32C38
  FFF32C32  6136              cmp     #3, r6
  FFF32C34  2012              beq.b   loc_FFF32C46  ; XREF OUT: 0xFFF32C46:loc_FFF32C46
  FFF32C36  2E19              bra.b   loc_FFF32C4F  ; XREF OUT: 0xFFF32C4F:loc_FFF32C4F
loc_FFF32C38:
  ; XREF IN: 0xFFF32C31(Code_Near_Jump)
  FFF32C38  05BBC700          bsr.a   sub_FFF3F3F3  ; XREF OUT: 0xFFF3F3F3:sub_FFF3F3F3
  FFF32C3C  EF12              mov.l   r1, r2
  FFF32C3E  EF81              mov.l   r8, r1
  FFF32C40  395EFF            bsr.w   sub_FFF32B9E  ; XREF OUT: 0xFFF32B9E:sub_FFF32B9E
  FFF32C43  3F6803            rtsd    #0Ch, r6-r8
loc_FFF32C46:
  ; XREF IN: 0xFFF32C34(Code_Near_Jump)
  FFF32C46  EC75              mov.l   [r7], r5
  FFF32C48  EF81              mov.l   r8, r1
  FFF32C4A  DC52              mov.w   [r5], r2
  FFF32C4C  3903FF            bsr.w   sub_FFF32B4F  ; XREF OUT: 0xFFF32B4F:sub_FFF32B4F
loc_FFF32C4F:
  ; XREF IN: 0xFFF32C36(Code_Near_Jump)
  FFF32C4F  3F6803            rtsd    #0Ch, r6-r8
