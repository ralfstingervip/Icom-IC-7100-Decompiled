; ============================================================================
; Function: isr_vec_218
; Address:  0xFFF24A32 - 0xFFF24B9F (size=365 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF00368 (non-func) [Code_Near_Jump]
;   <- 0xFFF0036C (non-func) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF1CBC5 (sub_FFF1CBC5) [Code_Near_Call]
; ============================================================================

isr_vec_218:
  ; XREF IN: 0xFFF00368(Code_Near_Jump), 0xFFF0036C(Code_Near_Jump)
  FFF24A32  60C0              sub     #0Ch, sp
  FFF24A34  FB2E488208        mov.l   #SCI1_BASE, r2  ; XREF OUT: 0x00088248:SCI1_BASE
  FFF24A39  C12005            mov.b   5[r2], 0Ch+var_C[sp]
  FFF24A3C  C5200404          mov.b   4[r2], 0Ch+var_8[sp]
  FFF24A40  FD6A03            mvfc    psw, r3
  FFF24A43  6605              mov.l   #0, r5
  FFF24A45  7D03              btst    #10h, r3
  FFF24A47  13                beq.s   loc_FFF24A4A  ; XREF OUT: 0xFFF24A4A:loc_FFF24A4A
  FFF24A48  6615              mov.l   #1, r5
loc_FFF24A4A:
  ; XREF IN: 0xFFF24A47(Code_Near_Jump)
  FFF24A4A  8205              mov.b   r5, 0Ch+var_4[sp]
  FFF24A4C  7FB8              clrpsw  i
loc_FFF24A4E:
  ; XREF IN: 0xFFF24A53(Code_Near_Jump)
  FFF24A4E  FD6A05            mvfc    psw, r5
  FFF24A51  7D05              btst    #10h, r5
  FFF24A53  21FB              bne.b   loc_FFF24A4E  ; XREF OUT: 0xFFF24A4E:loc_FFF24A4E
  FFF24A55  B125              movu.b  4[r2], r5
  FFF24A57  FD74C538          tst     #38h, r5 ; '8'
  FFF24A5B  2012              beq.b   loc_FFF24A6D  ; XREF OUT: 0xFFF24A6D:loc_FFF24A6D
  FFF24A5D  B125              movu.b  4[r2], r5
  FFF24A5F  7625C700          and     #0C7h, r5
  FFF24A63  8125              mov.b   r5, 4[r2]
loc_FFF24A65:
  ; XREF IN: 0xFFF24A6B(Code_Near_Jump)
  FFF24A65  B125              movu.b  4[r2], r5
  FFF24A67  FD74C538          tst     #38h, r5 ; '8'
  FFF24A6B  21FA              bne.b   loc_FFF24A65  ; XREF OUT: 0xFFF24A65:loc_FFF24A65
loc_FFF24A6D:
  ; XREF IN: 0xFFF24A5B(Code_Near_Jump)
  FFF24A6D  B205              movu.b  0Ch+var_4[sp], r5
  FFF24A6F  6105              cmp     #0, r5
  FFF24A71  13                beq.s   loc_FFF24A74  ; XREF OUT: 0xFFF24A74:loc_FFF24A74
  FFF24A72  7FA8              setpsw  i
loc_FFF24A74:
  ; XREF IN: 0xFFF24A71(Code_Near_Jump)
  FFF24A74  B105              movu.b  0Ch+var_8[sp], r5
  FFF24A76  FD74C538          tst     #38h, r5 ; '8'
  FFF24A7A  3B9900            bne.w   loc_FFF24B13  ; XREF OUT: 0xFFF24B13:loc_FFF24B13
  FFF24A7D  5801              movu.b  0Ch+var_C[sp], r1
  FFF24A7F  FBF2F5AE0000      mov.l   #byte_AEF5, r15  ; XREF OUT: 0x0000AEF5:byte_AEF5
  FFF24A85  7551FE            cmp     #-2, r1
  FFF24A88  2110              bne.b   loc_FFF24A98  ; XREF OUT: 0xFFF24A98:loc_FFF24A98
  FFF24A8A  FB5280B90000      mov.l   #byte_B980, r5  ; XREF OUT: 0x0000B980:byte_B980
  FFF24A90  F058              bclr    #0, [r5].b
  FFF24A92  F8F401            mov.b   #1, [r15]
  FFF24A95  388700            bra.w   loc_FFF24B1C  ; XREF OUT: 0xFFF24B1C:loc_FFF24B1C
loc_FFF24A98:
  ; XREF IN: 0xFFF24A88(Code_Near_Jump)
  FFF24A98  58F3              movu.b  [r15], r3
  FFF24A9A  7551FD            cmp     #-3, r1
  FFF24A9D  2117              bne.b   loc_FFF24AB4  ; XREF OUT: 0xFFF24AB4:loc_FFF24AB4
  FFF24A9F  6123              cmp     #2, r3
  FFF24AA1  2972              blt.b   loc_FFF24B13  ; XREF OUT: 0xFFF24B13:loc_FFF24B13
  FFF24AA3  FB5280B90000      mov.l   #byte_B980, r5  ; XREF OUT: 0x0000B980:byte_B980
  FFF24AA9  F450              btst    #0, [r5].b
  FFF24AAB  FCDB52            scgeu.l r5
  FFF24AAE  2165              bne.b   loc_FFF24B13  ; XREF OUT: 0xFFF24B13:loc_FFF24B13
  FFF24AB0  62C0              add     #0Ch, sp
  FFF24AB2  2E6D              bra.b   loc_FFF24B1F  ; XREF OUT: 0xFFF24B1F:loc_FFF24B1F
loc_FFF24AB4:
  ; XREF IN: 0xFFF24A9D(Code_Near_Jump)
  FFF24AB4  7551FF            cmp     #-1, r1
  FFF24AB7  2117              bne.b   loc_FFF24ACE  ; XREF OUT: 0xFFF24ACE:loc_FFF24ACE
  FFF24AB9  6103              cmp     #0, r3
  FFF24ABB  2061              beq.b   loc_FFF24B1C  ; XREF OUT: 0xFFF24B1C:loc_FFF24B1C
  FFF24ABD  FB4280B90000      mov.l   #byte_B980, r4  ; XREF OUT: 0x0000B980:byte_B980
  FFF24AC3  F440              btst    #0, [r4].b
  FFF24AC5  FCDB52            scgeu.l r5
  FFF24AC8  214B              bne.b   loc_FFF24B13  ; XREF OUT: 0xFFF24B13:loc_FFF24B13
  FFF24ACA  F040              bset    #0, [r4].b
  FFF24ACC  2E50              bra.b   loc_FFF24B1C  ; XREF OUT: 0xFFF24B1C:loc_FFF24B1C
loc_FFF24ACE:
  ; XREF IN: 0xFFF24AB7(Code_Near_Jump)
  FFF24ACE  6103              cmp     #0, r3
  FFF24AD0  204C              beq.b   loc_FFF24B1C  ; XREF OUT: 0xFFF24B1C:loc_FFF24B1C
  FFF24AD2  755322            cmp     #22h, r3 ; '"'
  FFF24AD5  223E              bgeu.b  loc_FFF24B13  ; XREF OUT: 0xFFF24B13:loc_FFF24B13
  FFF24AD7  FB4280B90000      mov.l   #byte_B980, r4  ; XREF OUT: 0x0000B980:byte_B980
  FFF24ADD  F440              btst    #0, [r4].b
  FFF24ADF  FCDB52            scgeu.l r5
  FFF24AE2  2021              beq.b   loc_FFF24B03  ; XREF OUT: 0xFFF24B03:loc_FFF24B03
  FFF24AE4  61D1              cmp     #0Dh, r1
  FFF24AE6  292D              blt.b   loc_FFF24B13  ; XREF OUT: 0xFFF24B13:loc_FFF24B13
  FFF24AE8  61F1              cmp     #0Fh, r1
  FFF24AEA  2A29              bgt.b   loc_FFF24B13  ; XREF OUT: 0xFFF24B13:loc_FFF24B13
  FFF24AEC  6213              add     #1, r3
  FFF24AEE  F048              bclr    #0, [r4].b
  FFF24AF0  C3F3              mov.b   r3, [r15]
  FFF24AF2  7214F000          add     #0F0h, r1, r4
  FFF24AF6  FB5218AB0000      mov.l   #byte_AB18, r5  ; XREF OUT: 0x0000AB18:byte_AB18
  FFF24AFC  5B33              movu.b  r3, r3
  FFF24AFE  FE0354            mov.b   r4, [r3, r5]
  FFF24B01  2E1B              bra.b   loc_FFF24B1C  ; XREF OUT: 0xFFF24B1C:loc_FFF24B1C
loc_FFF24B03:
  ; XREF IN: 0xFFF24AE2(Code_Near_Jump)
  FFF24B03  6213              add     #1, r3
  FFF24B05  C3F3              mov.b   r3, [r15]
  FFF24B07  FB5218AB0000      mov.l   #byte_AB18, r5  ; XREF OUT: 0x0000AB18:byte_AB18
  FFF24B0D  5B33              movu.b  r3, r3
  FFF24B0F  FE0351            mov.b   r1, [r3, r5]
  FFF24B12  0A                bra.s   loc_FFF24B1C  ; XREF OUT: 0xFFF24B1C:loc_FFF24B1C
loc_FFF24B13:
  ; XREF IN: 0xFFF24A7A(Code_Near_Jump), 0xFFF24AA1(Code_Near_Jump), 0xFFF24AAE(Code_Near_Jump), 0xFFF24AC8(Code_Near_Jump), 0xFFF24AD5(Code_Near_Jump), 0xFFF24AE6(Code_Near_Jump), 0xFFF24AEA(Code_Near_Jump)
  FFF24B13  FBF2F5AE0000      mov.l   #byte_AEF5, r15  ; XREF OUT: 0x0000AEF5:byte_AEF5
  FFF24B19  F8F400            mov.b   #0, [r15]
loc_FFF24B1C:
  ; XREF IN: 0xFFF24A95(Code_Near_Jump), 0xFFF24ABB(Code_Near_Jump), 0xFFF24ACC(Code_Near_Jump), 0xFFF24AD0(Code_Near_Jump), 0xFFF24B01(Code_Near_Jump), 0xFFF24B12(Code_Near_Jump)
  FFF24B1C  62C0              add     #0Ch, sp
  FFF24B1E  02                rts
loc_FFF24B1F:
  ; XREF IN: 0xFFF24AB2(Code_Near_Jump)
  FFF24B1F  6040              sub     #4, sp
  FFF24B21  FBF21AAB0000      mov.l   #byte_AB1A, r15  ; XREF OUT: 0x0000AB1A:byte_AB1A
  FFF24B27  58F5              movu.b  [r15], r5
  FFF24B29  7555F0            cmp     #-10h, r5
  FFF24B2C  10                beq.s   loc_FFF24B34  ; XREF OUT: 0xFFF24B34:loc_FFF24B34
  FFF24B2D  7555F1            cmp     #-0Fh, r5
  FFF24B30  201A              beq.b   loc_FFF24B4A  ; XREF OUT: 0xFFF24B4A:loc_FFF24B4A
  FFF24B32  2E22              bra.b   loc_FFF24B54  ; XREF OUT: 0xFFF24B54:loc_FFF24B54
loc_FFF24B34:
  ; XREF IN: 0xFFF24B2C(Code_Near_Jump)
  FFF24B34  FB5280B90000      mov.l   #byte_B980, r5  ; XREF OUT: 0x0000B980:byte_B980
  FFF24B3A  C050              mov.b   [r5], 4+var_4[sp]
  FFF24B3C  F00F              bclr    #7, [sp].b
  FFF24B3E  F006              bset    #6, [sp].b
  FFF24B40  F005              bset    #5, [sp].b
  FFF24B42  C005              mov.b   4+var_4[sp], [r5]
  FFF24B44  058180FF          bsr.a   sub_FFF1CBC5  ; XREF OUT: 0xFFF1CBC5:sub_FFF1CBC5
  FFF24B48  2E43              bra.b   loc_FFF24B8B  ; XREF OUT: 0xFFF24B8B:loc_FFF24B8B
loc_FFF24B4A:
  ; XREF IN: 0xFFF24B30(Code_Near_Jump)
  FFF24B4A  FB5280B90000      mov.l   #byte_B980, r5  ; XREF OUT: 0x0000B980:byte_B980
  FFF24B50  F05F              bclr    #7, [r5].b
  FFF24B52  2E39              bra.b   loc_FFF24B8B  ; XREF OUT: 0xFFF24B8B:loc_FFF24B8B
loc_FFF24B54:
  ; XREF IN: 0xFFF24B32(Code_Near_Jump)
  FFF24B54  EF54              mov.l   r5, r4
  FFF24B56  755520            cmp     #20h, r5 ; ' '
  FFF24B59  223B              bgeu.b  loc_FFF24B94  ; XREF OUT: 0xFFF24B94:loc_FFF24B94
  FFF24B5B  FB32F5AE0000      mov.l   #byte_AEF5, r3  ; XREF OUT: 0x0000AEF5:byte_AEF5
  FFF24B61  5832              movu.b  [r3], r2
  FFF24B63  6022              sub     #2, r2
  FFF24B65  5B23              movu.b  r2, r3
  FFF24B67  6103              cmp     #0, r3
  FFF24B69  202B              beq.b   loc_FFF24B94  ; XREF OUT: 0xFFF24B94:loc_FFF24B94
  FFF24B6B  4B35              add     r3, r5
  FFF24B6D  6015              sub     #1, r5
  FFF24B6F  5B55              movu.b  r5, r5
  FFF24B71  755520            cmp     #20h, r5 ; ' '
  FFF24B74  2220              bgeu.b  loc_FFF24B94  ; XREF OUT: 0xFFF24B94:loc_FFF24B94
  FFF24B76  FB12A8B50000      mov.l   #byte_B5A8, r1  ; XREF OUT: 0x0000B5A8:byte_B5A8
  FFF24B7C  4B41              add     r4, r1
  FFF24B7E  71F201            add     #1, r15, r2
  FFF24B81  7F8F              smovf
  FFF24B83  FB5280B90000      mov.l   #byte_B980, r5  ; XREF OUT: 0x0000B980:byte_B980
  FFF24B89  F052              bset    #2, [r5].b
loc_FFF24B8B:
  ; XREF IN: 0xFFF24B48(Code_Near_Jump), 0xFFF24B52(Code_Near_Jump)
  FFF24B8B  FB42F8AE0000      mov.l   #byte_AEF8, r4  ; XREF OUT: 0x0000AEF8:byte_AEF8
  FFF24B91  F84401            mov.b   #1, [r4]
loc_FFF24B94:
  ; XREF IN: 0xFFF24B59(Code_Near_Jump), 0xFFF24B69(Code_Near_Jump), 0xFFF24B74(Code_Near_Jump)
  FFF24B94  FB32F5AE0000      mov.l   #byte_AEF5, r3  ; XREF OUT: 0x0000AEF5:byte_AEF5
  FFF24B9A  F83400            mov.b   #0, [r3]
  FFF24B9D  6701              rtsd    #1
