; ============================================================================
; Function: sub_FFF759EE
; Address:  0xFFF759EE - 0xFFF75D3E (size=848 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF7649A (sub_FFF7644F) [Code_Near_Call]
;   <- 0xFFF764C9 (sub_FFF7644F) [Code_Near_Call]
;   <- 0xFFF7650E (sub_FFF7644F) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF87E14: 'GR-FILE '
; ============================================================================

sub_FFF759EE:
  ; XREF IN: 0xFFF7649A(Code_Near_Call), 0xFFF764C9(Code_Near_Call), 0xFFF7650E(Code_Near_Call)
  FFF759EE  6E6D              pushm   r6-r13
  FFF759F0  7100EC            add     #-14h, sp, sp
  FFF759F3  6605              mov.l   #0, r5
  FFF759F5  C345              mov.b   r5, [r4]
  FFF759F7  A245              mov.l   r5, 20h[r4]
  FFF759F9  A24D              mov.l   r5, 24h[r4]
  FFF759FB  E5340303          mov.l   0Ch[r3], 0Ch[r4]
  FFF759FF  A8BD              mov.l   0Ch[r3], r5
  FFF75A01  EF46              mov.l   r4, r6
  FFF75A03  A08C              mov.l   r4, 14h+var_8[sp]
  FFF75A05  EF37              mov.l   r3, r7
  FFF75A07  A083              mov.l   r3, 14h+var_C[sp]
  FFF75A09  EF29              mov.l   r2, r9
  FFF75A0B  A00A              mov.l   r2, 14h+var_10[sp]
  FFF75A0D  EF1A              mov.l   r1, r10
  FFF75A0F  E301              mov.l   r1, 14h+var_14[sp]
  FFF75A11  FBB2247EF8FF      mov.l   #unk_FFF87E24, r11  ; XREF OUT: 0xFFF87E24:unk_FFF87E24
  FFF75A17  6105              cmp     #0, r5
  FFF75A19  14                beq.s   loc_FFF75A1D  ; XREF OUT: 0xFFF75A1D:loc_FFF75A1D
  FFF75A1A  A0ED              mov.l   r5, 0Ch[r6]
  FFF75A1C  0C                bra.s   loc_FFF75A20  ; XREF OUT: 0xFFF75A20:loc_FFF75A20
loc_FFF75A1D:
  ; XREF IN: 0xFFF75A19(Code_Near_Jump)
  FFF75A1D  3E6301            mov.l   #1, 0Ch[r6]
loc_FFF75A20:
  ; XREF IN: 0xFFF75A1C(Code_Near_Jump)
  FFF75A20  A974              mov.l   10h[r7], r4
  FFF75A22  6104              cmp     #0, r4
  FFF75A24  14                beq.s   loc_FFF75A28  ; XREF OUT: 0xFFF75A28:loc_FFF75A28
  FFF75A25  EF45              mov.l   r4, r5
  FFF75A27  0B                bra.s   loc_FFF75A2A  ; XREF OUT: 0xFFF75A2A:loc_FFF75A2A
loc_FFF75A28:
  ; XREF IN: 0xFFF75A24(Code_Near_Jump)
  FFF75A28  ECB5              mov.l   [r11], r5
loc_FFF75A2A:
  ; XREF IN: 0xFFF75A27(Code_Near_Jump)
  FFF75A2A  A165              mov.l   r5, 10h[r6]
  FFF75A2C  A97D              mov.l   14h[r7], r5
  FFF75A2E  6105              cmp     #0, r5
  FFF75A30  14                beq.s   loc_FFF75A34  ; XREF OUT: 0xFFF75A34:loc_FFF75A34
  FFF75A31  EF53              mov.l   r5, r3
  FFF75A33  0C                bra.s   loc_FFF75A37  ; XREF OUT: 0xFFF75A37:loc_FFF75A37
loc_FFF75A34:
  ; XREF IN: 0xFFF75A30(Code_Near_Jump)
  FFF75A34  EDB301            mov.l   4[r11], r3
loc_FFF75A37:
  ; XREF IN: 0xFFF75A33(Code_Near_Jump)
  FFF75A37  A16B              mov.l   r3, 14h[r6]
  FFF75A39  A965              mov.l   10h[r6], r5
  FFF75A3B  6618              mov.l   #1, r8
  FFF75A3D  FD6298            shll    r9, r8
  FFF75A40  6C55              shll    #5, r5
  FFF75A42  FF2158            add     r5, r8, r1
  FFF75A45  718502            add     #2, r8, r5
  FFF75A48  6011              sub     #1, r1
  FFF75A4A  FD6195            shar    r9, r5
  FFF75A4D  FD6091            shlr    r9, r1
  FFF75A50  6C15              shll    #1, r5
  FFF75A52  4B15              add     r1, r5
  FFF75A54  4B35              add     r3, r5
  FFF75A56  475A              cmp     r5, r10
  FFF75A58  2408              bgtu.b  loc_FFF75A60  ; XREF OUT: 0xFFF75A60:loc_FFF75A60
  FFF75A5A  3E0400            mov.l   #0, 14h+var_4[sp]
  FFF75A5D  38DC02            bra.w   loc_FFF75D39  ; XREF OUT: 0xFFF75D39:loc_FFF75D39
loc_FFF75A60:
  ; XREF IN: 0xFFF75A58(Code_Near_Jump)
  FFF75A60  FBD2147EF8FF      mov.l   #aGrFile, r13; "GR-FILE "  ; XREF OUT: 0xFFF87E14:aGrFile
  FFF75A66  EDD402            mov.l   8[r13], r4
  FFF75A69  FBCAF70F          mov.l   #0FF7h, r12
  FFF75A6D  FF054C            sub     r4, r12, r5
  FFF75A70  A8EA              mov.l   0Ch[r6], r2
  FFF75A72  FF2F31            add     r3, r1, r15
  FFF75A75  7153FE            add     #-2, r5, r3
  FFF75A78  4F23              mul     r2, r3
  FFF75A7A  6335              mul     #3, r5
  FFF75A7C  6215              add     #1, r5
  FFF75A7E  6815              shlr    #1, r5
  FFF75A80  4B85              add     r8, r5
  FFF75A82  6015              sub     #1, r5
  FFF75A84  FD6095            shlr    r9, r5
  FFF75A87  6C15              shll    #1, r5
  FFF75A89  4B53              add     r5, r3
  FFF75A8B  4BF3              add     r15, r3
  FFF75A8D  473A              cmp     r3, r10
  FFF75A8F  2470              bgtu.b  loc_FFF75AFF  ; XREF OUT: 0xFFF75AFF:loc_FFF75AFF
  FFF75A91  FDC124            shll    #1, r2, r4
  FFF75A94  4BA4              add     r10, r4
  FFF75A96  FDC185            shll    #1, r8, r5
  FFF75A99  43F4              sub     r15, r4
  FFF75A9B  4F25              mul     r2, r5
  FFF75A9D  715306            add     #6, r5, r3
  FFF75AA0  EF41              mov.l   r4, r1
  FFF75AA2  FC2731            divu    r3, r1
  FFF75AA5  EF32              mov.l   r3, r2
  FFF75AA7  FD749203          divu    #3, r2
  FFF75AAB  4F13              mul     r1, r3
  FFF75AAD  FF0534            sub     r3, r4, r5
  FFF75AB0  4B25              add     r2, r5
  FFF75AB2  6015              sub     #1, r5
  FFF75AB4  FC2725            divu    r2, r5
  FFF75AB7  6135              cmp     #3, r5
  FFF75AB9  2504              bleu.b  loc_FFF75ABD  ; XREF OUT: 0xFFF75ABD:loc_FFF75ABD
  FFF75ABB  6635              mov.l   #3, r5
loc_FFF75ABD:
  ; XREF IN: 0xFFF75AB9(Code_Near_Jump)
  FFF75ABD  EF13              mov.l   r1, r3
  FFF75ABF  6333              mul     #3, r3
  FFF75AC1  4B53              add     r5, r3
  FFF75AC3  A26B              mov.l   r3, 24h[r6]
  FFF75AC5  6C13              shll    #1, r3
  FFF75AC7  FF0534            sub     r3, r4, r5
  FFF75ACA  06A1096503        divu    0Ch[r6].l, r5
  FFF75ACF  A265              mov.l   r5, 20h[r6]
  FFF75AD1  6335              mul     #3, r5
  FFF75AD3  6215              add     #1, r5
  FFF75AD5  6815              shlr    #1, r5
  FFF75AD7  FF2458            add     r5, r8, r4
  FFF75ADA  AA6B              mov.l   24h[r6], r3
  FFF75ADC  6014              sub     #1, r4
  FFF75ADE  FD6094            shlr    r9, r4
  FFF75AE1  4734              cmp     r3, r4
  FFF75AE3  2213              bgeu.b  loc_FFF75AF6  ; XREF OUT: 0xFFF75AF6:loc_FFF75AF6
  FFF75AE5  7134FF            add     #-1, r3, r4
  FFF75AE8  EF85              mov.l   r8, r5
  FFF75AEA  4F45              mul     r4, r5
  FFF75AEC  6C15              shll    #1, r5
  FFF75AEE  FD749503          divu    #3, r5
  FFF75AF2  A26C              mov.l   r4, 24h[r6]
  FFF75AF4  A265              mov.l   r5, 20h[r6]
loc_FFF75AF6:
  ; XREF IN: 0xFFF75AE3(Code_Near_Jump)
  FFF75AF6  F86401            mov.b   #1, [r6]
  FFF75AF9  3E0401            mov.l   #1, 14h+var_4[sp]
  FFF75AFC  383D02            bra.w   loc_FFF75D39  ; XREF OUT: 0xFFF75D39:loc_FFF75D39
loc_FFF75AFF:
  ; XREF IN: 0xFFF75A8F(Code_Near_Jump)
  FFF75AFF  A8FD              mov.l   0Ch[r7], r5
  FFF75B01  6105              cmp     #0, r5
  FFF75B03  14                beq.s   loc_FFF75B07  ; XREF OUT: 0xFFF75B07:loc_FFF75B07
  FFF75B04  A0ED              mov.l   r5, 0Ch[r6]
  FFF75B06  0C                bra.s   loc_FFF75B0A  ; XREF OUT: 0xFFF75B0A:loc_FFF75B0A
loc_FFF75B07:
  ; XREF IN: 0xFFF75B03(Code_Near_Jump)
  FFF75B07  3E6301            mov.l   #1, 0Ch[r6]
loc_FFF75B0A:
  ; XREF IN: 0xFFF75B06(Code_Near_Jump)
  FFF75B0A  A974              mov.l   10h[r7], r4
  FFF75B0C  6104              cmp     #0, r4
  FFF75B0E  14                beq.s   loc_FFF75B12  ; XREF OUT: 0xFFF75B12:loc_FFF75B12
  FFF75B0F  EF45              mov.l   r4, r5
  FFF75B11  0C                bra.s   loc_FFF75B15  ; XREF OUT: 0xFFF75B15:loc_FFF75B15
loc_FFF75B12:
  ; XREF IN: 0xFFF75B0E(Code_Near_Jump)
  FFF75B12  EDB503            mov.l   0Ch[r11], r5
loc_FFF75B15:
  ; XREF IN: 0xFFF75B11(Code_Near_Jump)
  FFF75B15  A165              mov.l   r5, 10h[r6]
  FFF75B17  A97C              mov.l   14h[r7], r4
  FFF75B19  6104              cmp     #0, r4
  FFF75B1B  1C                bne.s   loc_FFF75B1F  ; XREF OUT: 0xFFF75B1F:loc_FFF75B1F
  FFF75B1C  EDB404            mov.l   10h[r11], r4
loc_FFF75B1F:
  ; XREF IN: 0xFFF75B1B(Code_Near_Jump)
  FFF75B1F  A16C              mov.l   r4, 14h[r6]
  FFF75B21  A965              mov.l   10h[r6], r5
  FFF75B23  EDD102            mov.l   8[r13], r1
  FFF75B26  6C55              shll    #5, r5
  FFF75B28  4B85              add     r8, r5
  FFF75B2A  6015              sub     #1, r5
  FFF75B2C  FD6095            shlr    r9, r5
  FFF75B2F  FF2254            add     r5, r4, r2
  FFF75B32  FDC114            shll    #1, r1, r4
  FFF75B35  4B84              add     r8, r4
  FFF75B37  ED6F03            mov.l   0Ch[r6], r15
  FFF75B3A  7245ED1F          add     #1FEDh, r4, r5
  FFF75B3E  7213F50F          add     #0FF5h, r1, r3
  FFF75B42  FD6095            shlr    r9, r5
  FFF75B45  4FF3              mul     r15, r3
  FFF75B47  6C15              shll    #1, r5
  FFF75B49  4B53              add     r5, r3
  FFF75B4B  4B23              add     r2, r3
  FFF75B4D  473A              cmp     r3, r10
  FFF75B4F  224B              bgeu.b  loc_FFF75B9A  ; XREF OUT: 0xFFF75B9A:loc_FFF75B9A
  FFF75B51  A8FD              mov.l   0Ch[r7], r5
  FFF75B53  6105              cmp     #0, r5
  FFF75B55  14                beq.s   loc_FFF75B59  ; XREF OUT: 0xFFF75B59:loc_FFF75B59
  FFF75B56  A0ED              mov.l   r5, 0Ch[r6]
  FFF75B58  0C                bra.s   loc_FFF75B5C  ; XREF OUT: 0xFFF75B5C:loc_FFF75B5C
loc_FFF75B59:
  ; XREF IN: 0xFFF75B55(Code_Near_Jump)
  FFF75B59  3E6301            mov.l   #1, 0Ch[r6]
loc_FFF75B5C:
  ; XREF IN: 0xFFF75B58(Code_Near_Jump)
  FFF75B5C  A974              mov.l   10h[r7], r4
  FFF75B5E  6104              cmp     #0, r4
  FFF75B60  14                beq.s   loc_FFF75B64  ; XREF OUT: 0xFFF75B64:loc_FFF75B64
  FFF75B61  EF45              mov.l   r4, r5
  FFF75B63  0B                bra.s   loc_FFF75B66  ; XREF OUT: 0xFFF75B66:loc_FFF75B66
loc_FFF75B64:
  ; XREF IN: 0xFFF75B60(Code_Near_Jump)
  FFF75B64  ECB5              mov.l   [r11], r5
loc_FFF75B66:
  ; XREF IN: 0xFFF75B63(Code_Near_Jump)
  FFF75B66  A165              mov.l   r5, 10h[r6]
  FFF75B68  A97C              mov.l   14h[r7], r4
  FFF75B6A  6104              cmp     #0, r4
  FFF75B6C  14                beq.s   loc_FFF75B70  ; XREF OUT: 0xFFF75B70:loc_FFF75B70
  FFF75B6D  EF45              mov.l   r4, r5
  FFF75B6F  0C                bra.s   loc_FFF75B73  ; XREF OUT: 0xFFF75B73:loc_FFF75B73
loc_FFF75B70:
  ; XREF IN: 0xFFF75B6C(Code_Near_Jump)
  FFF75B70  EDB501            mov.l   4[r11], r5
loc_FFF75B73:
  ; XREF IN: 0xFFF75B6F(Code_Near_Jump)
  FFF75B73  A16D              mov.l   r5, 14h[r6]
  FFF75B75  EDD402            mov.l   8[r13], r4
  FFF75B78  3E0401            mov.l   #1, 14h+var_4[sp]
  FFF75B7B  FF054C            sub     r4, r12, r5
  FFF75B7E  6335              mul     #3, r5
  FFF75B80  6215              add     #1, r5
  FFF75B82  6815              shlr    #1, r5
  FFF75B84  4B85              add     r8, r5
  FFF75B86  6015              sub     #1, r5
  FFF75B88  FD6095            shlr    r9, r5
  FFF75B8B  A26D              mov.l   r5, 24h[r6]
  FFF75B8D  0681DC02          sub     8[r13].l, r12
  FFF75B91  E76C08            mov.l   r12, 20h[r6]
  FFF75B94  F86401            mov.b   #1, [r6]
  FFF75B97  38A201            bra.w   loc_FFF75D39  ; XREF OUT: 0xFFF75D39:loc_FFF75D39
loc_FFF75B9A:
  ; XREF IN: 0xFFF75B4F(Code_Near_Jump)
  FFF75B9A  FB5EF7FF00        mov.l   #byte_FFF7, r5  ; XREF OUT: 0x0000FFF7:byte_FFF7
  FFF75B9F  4315              sub     r1, r5
  FFF75BA1  7154FE            add     #-2, r5, r4
  FFF75BA4  6C15              shll    #1, r5
  FFF75BA6  4B85              add     r8, r5
  FFF75BA8  6015              sub     #1, r5
  FFF75BAA  FD6095            shlr    r9, r5
  FFF75BAD  4FF4              mul     r15, r4
  FFF75BAF  6C15              shll    #1, r5
  FFF75BB1  4B54              add     r5, r4
  FFF75BB3  4B24              add     r2, r4
  FFF75BB5  474A              cmp     r4, r10
  FFF75BB7  244D              bgtu.b  loc_FFF75C04  ; XREF OUT: 0xFFF75C04:loc_FFF75C04
  FFF75BB9  FDC1F5            shll    #1, r15, r5
  FFF75BBC  FF235A            add     r5, r10, r3
  FFF75BBF  EF85              mov.l   r8, r5
  FFF75BC1  FD748502          div     #2, r5
  FFF75BC5  4FF5              mul     r15, r5
  FFF75BC7  4323              sub     r2, r3
  FFF75BC9  715402            add     #2, r5, r4
  FFF75BCC  FF2534            add     r3, r4, r5
  FFF75BCF  6015              sub     #1, r5
  FFF75BD1  FC2745            divu    r4, r5
  FFF75BD4  A26D              mov.l   r5, 24h[r6]
  FFF75BD6  6C15              shll    #1, r5
  FFF75BD8  FF0453            sub     r5, r3, r4
  FFF75BDB  06A1096403        divu    0Ch[r6].l, r4
  FFF75BE0  A264              mov.l   r4, 20h[r6]
  FFF75BE2  6C14              shll    #1, r4
  FFF75BE4  4B84              add     r8, r4
  FFF75BE6  AA6D              mov.l   24h[r6], r5
  FFF75BE8  6014              sub     #1, r4
  FFF75BEA  FD6094            shlr    r9, r4
  FFF75BED  4754              cmp     r5, r4
  FFF75BEF  2305              bltu.b  loc_FFF75BF4  ; XREF OUT: 0xFFF75BF4:loc_FFF75BF4
  FFF75BF1  38C800            bra.w   loc_FFF75CB9  ; XREF OUT: 0xFFF75CB9:loc_FFF75CB9
loc_FFF75BF4:
  ; XREF IN: 0xFFF75BEF(Code_Near_Jump)
  FFF75BF4  7154FF            add     #-1, r5, r4
  FFF75BF7  EF85              mov.l   r8, r5
  FFF75BF9  4F45              mul     r4, r5
  FFF75BFB  6815              shlr    #1, r5
  FFF75BFD  A26C              mov.l   r4, 24h[r6]
  FFF75BFF  A265              mov.l   r5, 20h[r6]
  FFF75C01  38B800            bra.w   loc_FFF75CB9  ; XREF OUT: 0xFFF75CB9:loc_FFF75CB9
loc_FFF75C04:
  ; XREF IN: 0xFFF75BB7(Code_Near_Jump)
  FFF75C04  A887              mov.l   14h+var_C[sp], r7
  FFF75C06  FB82247EF8FF      mov.l   #unk_FFF87E24, r8  ; XREF OUT: 0xFFF87E24:unk_FFF87E24
  FFF75C0C  A8FD              mov.l   0Ch[r7], r5
  FFF75C0E  6105              cmp     #0, r5
  FFF75C10  10                beq.s   loc_FFF75C18  ; XREF OUT: 0xFFF75C18:loc_FFF75C18
  FFF75C11  ED0F03            mov.l   14h+var_8[sp], r15
  FFF75C14  E7F503            mov.l   r5, 0Ch[r15]
  FFF75C17  08                bra.s   loc_FFF75C1F  ; XREF OUT: 0xFFF75C1F:loc_FFF75C1F
loc_FFF75C18:
  ; XREF IN: 0xFFF75C10(Code_Near_Jump)
  FFF75C18  ED0F03            mov.l   14h+var_8[sp], r15
  FFF75C1B  F9F60301          mov.l   #1, 0Ch[r15]
loc_FFF75C1F:
  ; XREF IN: 0xFFF75C17(Code_Near_Jump)
  FFF75C1F  A975              mov.l   10h[r7], r5
  FFF75C21  6105              cmp     #0, r5
  FFF75C23  14                beq.s   loc_FFF75C27  ; XREF OUT: 0xFFF75C27:loc_FFF75C27
  FFF75C24  EF54              mov.l   r5, r4
  FFF75C26  0C                bra.s   loc_FFF75C2A  ; XREF OUT: 0xFFF75C2A:loc_FFF75C2A
loc_FFF75C27:
  ; XREF IN: 0xFFF75C23(Code_Near_Jump)
  FFF75C27  ED8406            mov.l   18h[r8], r4
loc_FFF75C2A:
  ; XREF IN: 0xFFF75C26(Code_Near_Jump)
  FFF75C2A  E7F404            mov.l   r4, 10h[r15]
  FFF75C2D  A97D              mov.l   14h[r7], r5
  FFF75C2F  6105              cmp     #0, r5
  FFF75C31  14                beq.s   loc_FFF75C35  ; XREF OUT: 0xFFF75C35:loc_FFF75C35
  FFF75C32  EF52              mov.l   r5, r2
  FFF75C34  0C                bra.s   loc_FFF75C38  ; XREF OUT: 0xFFF75C38:loc_FFF75C38
loc_FFF75C35:
  ; XREF IN: 0xFFF75C31(Code_Near_Jump)
  FFF75C35  ED8207            mov.l   1Ch[r8], r2
loc_FFF75C38:
  ; XREF IN: 0xFFF75C34(Code_Near_Jump)
  FFF75C38  E7F205            mov.l   r2, 14h[r15]
  FFF75C3B  FBA2147EF8FF      mov.l   #aGrFile, r10; "GR-FILE "  ; XREF OUT: 0xFFF87E14:aGrFile
  FFF75C41  ED0901            mov.l   14h+var_10[sp], r9
  FFF75C44  EDA402            mov.l   8[r10], r4
  FFF75C47  6616              mov.l   #1, r6
  FFF75C49  FD6296            shll    r9, r6
  FFF75C4C  FDC245            shll    #2, r4, r5
  FFF75C4F  4B65              add     r6, r5
  FFF75C51  EDF303            mov.l   0Ch[r15], r3
  FFF75C54  7355DBFF03        add     #3FFDBh, r5, r5
  FFF75C59  7341F5FF00        add     #0FFF5h, r4, r1
  FFF75C5E  FD6095            shlr    r9, r5
  FFF75C61  4F31              mul     r3, r1
  FFF75C63  FDC154            shll    #1, r5, r4
  FFF75C66  4B41              add     r4, r1
  FFF75C68  EC04              mov.l   14h+var_14[sp], r4
  FFF75C6A  4B21              add     r2, r1
  FFF75C6C  4714              cmp     r1, r4
  FFF75C6E  2253              bgeu.b  loc_FFF75CC1  ; XREF OUT: 0xFFF75CC1:loc_FFF75CC1
  FFF75C70  A8FD              mov.l   0Ch[r7], r5
  FFF75C72  6105              cmp     #0, r5
  FFF75C74  15                beq.s   loc_FFF75C79  ; XREF OUT: 0xFFF75C79:loc_FFF75C79
  FFF75C75  E7F503            mov.l   r5, 0Ch[r15]
  FFF75C78  0D                bra.s   loc_FFF75C7D  ; XREF OUT: 0xFFF75C7D:loc_FFF75C7D
loc_FFF75C79:
  ; XREF IN: 0xFFF75C74(Code_Near_Jump)
  FFF75C79  F9F60301          mov.l   #1, 0Ch[r15]
loc_FFF75C7D:
  ; XREF IN: 0xFFF75C78(Code_Near_Jump)
  FFF75C7D  A974              mov.l   10h[r7], r4
  FFF75C7F  6104              cmp     #0, r4
  FFF75C81  14                beq.s   loc_FFF75C85  ; XREF OUT: 0xFFF75C85:loc_FFF75C85
  FFF75C82  EF45              mov.l   r4, r5
  FFF75C84  0C                bra.s   loc_FFF75C88  ; XREF OUT: 0xFFF75C88:loc_FFF75C88
loc_FFF75C85:
  ; XREF IN: 0xFFF75C81(Code_Near_Jump)
  FFF75C85  ED8503            mov.l   0Ch[r8], r5
loc_FFF75C88:
  ; XREF IN: 0xFFF75C84(Code_Near_Jump)
  FFF75C88  E7F504            mov.l   r5, 10h[r15]
  FFF75C8B  A97C              mov.l   14h[r7], r4
  FFF75C8D  6104              cmp     #0, r4
  FFF75C8F  14                beq.s   loc_FFF75C93  ; XREF OUT: 0xFFF75C93:loc_FFF75C93
  FFF75C90  EF45              mov.l   r4, r5
  FFF75C92  0C                bra.s   loc_FFF75C96  ; XREF OUT: 0xFFF75C96:loc_FFF75C96
loc_FFF75C93:
  ; XREF IN: 0xFFF75C8F(Code_Near_Jump)
  FFF75C93  ED8504            mov.l   10h[r8], r5
loc_FFF75C96:
  ; XREF IN: 0xFFF75C92(Code_Near_Jump)
  FFF75C96  E7F505            mov.l   r5, 14h[r15]
  FFF75C99  EDA302            mov.l   8[r10], r3
  FFF75C9C  FB4EF7FF00        mov.l   #byte_FFF7, r4  ; XREF OUT: 0x0000FFF7:byte_FFF7
  FFF75CA1  FF0534            sub     r3, r4, r5
  FFF75CA4  6C15              shll    #1, r5
  FFF75CA6  4B65              add     r6, r5
  FFF75CA8  6015              sub     #1, r5
  FFF75CAA  FD6095            shlr    r9, r5
  FFF75CAD  E7F509            mov.l   r5, 24h[r15]
  FFF75CB0  EDA302            mov.l   8[r10], r3
  FFF75CB3  FF0534            sub     r3, r4, r5
  FFF75CB6  E7F508            mov.l   r5, 20h[r15]
loc_FFF75CB9:
  ; XREF IN: 0xFFF75BF1(Code_Near_Jump), 0xFFF75C01(Code_Near_Jump)
  FFF75CB9  ED0F03            mov.l   14h+var_8[sp], r15
  FFF75CBC  F8F402            mov.b   #2, [r15]
  FFF75CBF  2E76              bra.b   loc_FFF75D35  ; XREF OUT: 0xFFF75D35:loc_FFF75D35
loc_FFF75CC1:
  ; XREF IN: 0xFFF75C6E(Code_Near_Jump)
  FFF75CC1  FDC135            shll    #1, r3, r5
  FFF75CC4  4B45              add     r4, r5
  FFF75CC6  EF64              mov.l   r6, r4
  FFF75CC8  FD748404          div     #4, r4
  FFF75CCC  4F34              mul     r3, r4
  FFF75CCE  4325              sub     r2, r5
  FFF75CD0  714302            add     #2, r4, r3
  FFF75CD3  FF2453            add     r5, r3, r4
  FFF75CD6  6014              sub     #1, r4
  FFF75CD8  FC2734            divu    r3, r4
  FFF75CDB  E7F409            mov.l   r4, 24h[r15]
  FFF75CDE  6C14              shll    #1, r4
  FFF75CE0  FF0345            sub     r4, r5, r3
  FFF75CE3  06A109F303        divu    0Ch[r15].l, r3
  FFF75CE8  FDC234            shll    #2, r3, r4
  FFF75CEB  E7F308            mov.l   r3, 20h[r15]
  FFF75CEE  4B64              add     r6, r4
  FFF75CF0  EDF509            mov.l   24h[r15], r5
  FFF75CF3  6014              sub     #1, r4
  FFF75CF5  FD6094            shlr    r9, r4
  FFF75CF8  4754              cmp     r5, r4
  FFF75CFA  2212              bgeu.b  loc_FFF75D0C  ; XREF OUT: 0xFFF75D0C:loc_FFF75D0C
  FFF75CFC  7154FF            add     #-1, r5, r4
  FFF75CFF  EF65              mov.l   r6, r5
  FFF75D01  4F45              mul     r4, r5
  FFF75D03  FD8253            shlr    #2, r5, r3
  FFF75D06  E7F409            mov.l   r4, 24h[r15]
  FFF75D09  E7F308            mov.l   r3, 20h[r15]
loc_FFF75D0C:
  ; XREF IN: 0xFFF75CFA(Code_Near_Jump)
  FFF75D0C  7403F7FFFF0F      cmp     #0FFFFFF7h, r3
  FFF75D12  2515              bleu.b  loc_FFF75D27  ; XREF OUT: 0xFFF75D27:loc_FFF75D27
  FFF75D14  7065DBFFFF3F      add     #3FFFFFDBh, r6, r5
  FFF75D1A  FD6195            shar    r9, r5
  FFF75D1D  E7F509            mov.l   r5, 24h[r15]
  FFF75D20  F9F208F7FFFF0F    mov.l   #0FFFFFF7h, 20h[r15]
loc_FFF75D27:
  ; XREF IN: 0xFFF75D12(Code_Near_Jump)
  FFF75D27  EDF505            mov.l   14h[r15], r5
  FFF75D2A  6165              cmp     #6, r5
  FFF75D2C  2406              bgtu.b  loc_FFF75D32  ; XREF OUT: 0xFFF75D32:loc_FFF75D32
  FFF75D2E  3E0400            mov.l   #0, 14h+var_4[sp]
  FFF75D31  08                bra.s   loc_FFF75D39  ; XREF OUT: 0xFFF75D39:loc_FFF75D39
loc_FFF75D32:
  ; XREF IN: 0xFFF75D2C(Code_Near_Jump)
  FFF75D32  F8F403            mov.b   #3, [r15]
loc_FFF75D35:
  ; XREF IN: 0xFFF75CBF(Code_Near_Jump)
  FFF75D35  58F5              movu.b  [r15], r5
  FFF75D37  A105              mov.l   r5, 14h+var_4[sp]
loc_FFF75D39:
  ; XREF IN: 0xFFF75A5D(Code_Near_Jump), 0xFFF75AFC(Code_Near_Jump), 0xFFF75B97(Code_Near_Jump), 0xFFF75D31(Code_Near_Jump)
  FFF75D39  A901              mov.l   14h+var_4[sp], r1
  FFF75D3B  3F6D0D            rtsd    #34h, r6-r13
