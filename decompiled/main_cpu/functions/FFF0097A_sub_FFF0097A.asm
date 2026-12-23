; ============================================================================
; Function: sub_FFF0097A
; Address:  0xFFF0097A - 0xFFF009EA (size=600 bytes, chunks=2)
; Callers (11):
;   <- 0xFFF008DE (sub_FFF008A2) [Code_Near_Jump]
;   <- 0xFFF00EC3 (sub_FFF00E04) [Code_Near_Jump]
;   <- 0xFFF00EF3 (sub_FFF00EC7) [Code_Near_Jump]
;   <- 0xFFF00F21 (sub_FFF00EF7) [Code_Near_Jump]
;   <- 0xFFF00F74 (sub_FFF00F33) [Code_Near_Jump]
;   <- 0xFFF00FBC (sub_FFF00F78) [Code_Near_Jump]
;   <- 0xFFF01031 (sub_FFF00FC0) [Code_Near_Call]
;   <- 0xFFF0107A (sub_FFF01050) [Code_Near_Jump]
;   <- 0xFFF012C4 (sub_FFF0124A) [Code_Near_Jump]
;   <- 0xFFF0143B (sub_FFF013C1) [Code_Near_Jump]
;   <- 0xFFF0160E (sub_FFF01586) [Code_Near_Jump]
; Callees (6):
;   -> 0xFFF0093C (sub_FFF0093C) [Code_Near_Call]
;   -> 0xFFF01121 (sub_FFF01121) [Code_Near_Call]
;   -> 0xFFF005F5 (sub_FFF005F5) [Code_Near_Call]
;   -> 0xFFF005FE (sub_FFF005FE) [Code_Near_Call]
;   -> 0xFFF005E9 (sub_FFF005E9) [Code_Near_Call]
;   -> 0xFFF00A13 (app_reset) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF0097A..0xFFF009EA ---
sub_FFF0097A:
  ; XREF IN: 0xFFF005D3(Data_Offset)
  FFF0097A  6E67              pushm   r6-r7
  FFF0097C  FB52B0350100      mov.l   #byte_135B0, r5  ; XREF OUT: 0x000135B0:byte_135B0
  FFF00982  5852              movu.b  [r5], r2
  FFF00984  FB727C340100      mov.l   #byte_1347C, r7  ; XREF OUT: 0x0001347C:byte_1347C
  FFF0098A  7125FF            add     #-1, r2, r5
  FFF0098D  6C25              shll    #2, r5
  FFF0098F  4B75              add     r7, r5
  FFF00991  FB42B1350100      mov.l   #byte_135B1, r4  ; XREF OUT: 0x000135B1:byte_135B1
  FFF00997  E351              mov.l   r1, [r5]
  FFF00999  7145FF            add     #-1, r4, r5
  FFF0099C  6613              mov.l   #1, r3
  FFF0099E  FE0253            mov.b   r3, [r2, r5]
  FFF009A1  EC15              mov.l   [r1], r5
  FFF009A3  6014              sub     #1, r4
  FFF009A5  5B56              movu.b  r5, r6
  FFF009A7  FEC645            movu.b  [r6, r4], r5
  FFF009AA  7C15              btst    #1, r5
  FFF009AC  2015              beq.b   loc_FFF009C1  ; XREF OUT: 0xFFF009C1:loc_FFF009C1
  FFF009AE  EF61              mov.l   r6, r1
  FFF009B0  6016              sub     #1, r6
  FFF009B2  6622              mov.l   #2, r2
  FFF009B4  6C26              shll    #2, r6
  FFF009B6  3986FF            bsr.w   sub_FFF0093C  ; XREF OUT: 0xFFF0093C:sub_FFF0093C
  FFF009B9  4B67              add     r6, r7
  FFF009BB  EC75              mov.l   [r7], r5
  FFF009BD  F85600            mov.l   #0, [r5]
  FFF009C0  09                bra.s   loc_FFF009C9  ; XREF OUT: 0xFFF009C9:loc_FFF009C9
loc_FFF009C1:
  ; XREF IN: 0xFFF009AC(Code_Near_Jump)
  FFF009C1  6016              sub     #1, r6
  FFF009C3  5B61              movu.b  r6, r1
  FFF009C5  055C0700          bsr.a   sub_FFF01121  ; XREF OUT: 0xFFF01121:sub_FFF01121
loc_FFF009C9:
  ; XREF IN: 0xFFF009C0(Code_Near_Jump)
  FFF009C9  6F67              popm    r6-r7
loc_FFF009CB:
  ; XREF IN: 0xFFF008DE(Code_Near_Jump), 0xFFF00EC3(Code_Near_Jump), 0xFFF00EF3(Code_Near_Jump), 0xFFF00F21(Code_Near_Jump), 0xFFF00F74(Code_Near_Jump), 0xFFF00FBC(Code_Near_Jump), 0xFFF01031(Code_Near_Call), 0xFFF0107A(Code_Near_Jump), ... (+3)
  FFF009CB  FB123CCCF7FF      mov.l   #unk_FFF7CC3C, r1  ; XREF OUT: 0xFFF7CC3C:unk_FFF7CC3C
  FFF009D1  EC10              mov.l   [r1], sp
  FFF009D3  FB42B0350100      mov.l   #byte_135B0, r4  ; XREF OUT: 0x000135B0:byte_135B0
  FFF009D9  F84400            mov.b   #0, [r4]
  FFF009DC  0519FCFF          bsr.a   sub_FFF005F5  ; XREF OUT: 0xFFF005F5:sub_FFF005F5
  FFF009E0  051EFCFF          bsr.a   sub_FFF005FE  ; XREF OUT: 0xFFF005FE:sub_FFF005FE
  FFF009E4  0505FCFF          bsr.a   sub_FFF005E9  ; XREF OUT: 0xFFF005E9:sub_FFF005E9
  FFF009E8  2E2B              bra.b   loc_FFF00A13  ; XREF OUT: 0xFFF00A13:loc_FFF00A13
; --- Chunk 0xFFF00A13..0xFFF00BFB ---
loc_FFF00A13:
  ; XREF IN: 0xFFF009E8(Code_Near_Jump), 0xFFF00A0F(Code_Near_Jump), 0xFFF00D47(Code_Near_Jump)
  FFF00A13  6E6A              pushm   r6-r10
  FFF00A15  7100F0            add     #-10h, sp, sp
  FFF00A18  6602              mov.l   #0, r2
  FFF00A1A  C302              mov.b   r2, 24h+var_24[sp]
  FFF00A1C  FB92B0350100      mov.l   #byte_135B0, r9  ; XREF OUT: 0x000135B0:byte_135B0
  FFF00A22  FBA216360100      mov.l   #byte_13616, r10  ; XREF OUT: 0x00013616:byte_13616
  FFF00A28  382B01            bra.w   loc_FFF00B53  ; XREF OUT: 0xFFF00B53:loc_FFF00B53
loc_FFF00A2B:
  ; XREF IN: 0xFFF00B60(Code_Near_Jump)
  FFF00A2B  FB72BC350100      mov.l   #byte_135BC, r7  ; XREF OUT: 0x000135BC:byte_135BC
  FFF00A31  FF2672            add     r7, r2, r6
  FFF00A34  5864              movu.b  [r6], r4
  FFF00A36  FB828017F0FF      mov.l   #unk_FFF01780, r8  ; XREF OUT: 0xFFF01780:unk_FFF01780
  FFF00A3C  EF45              mov.l   r4, r5
  FFF00A3E  64F5              and     #0Fh, r5
  FFF00A40  FEC583            movu.b  [r5, r8], r3
  FFF00A43  C393              mov.b   r3, [r9]
  FFF00A45  6103              cmp     #0, r3
  FFF00A47  207E              beq.b   loc_FFF00AC5  ; XREF OUT: 0xFFF00AC5:loc_FFF00AC5
  FFF00A49  6C32              shll    #3, r2
  FFF00A4B  4B23              add     r2, r3
  FFF00A4D  C393              mov.b   r3, [r9]
  FFF00A4F  58A4              movu.b  [r10], r4
  FFF00A51  5B33              movu.b  r3, r3
  FFF00A53  4734              cmp     r3, r4
  FFF00A55  2051              beq.b   loc_FFF00AA6  ; XREF OUT: 0xFFF00AA6:loc_FFF00AA6
  FFF00A57  FD6A04            mvfc    psw, r4
  FFF00A5A  A00C              mov.l   r4, 24h+var_20[sp]
  FFF00A5C  7724FFFFFE        and     #-10001h, r4
  FFF00A61  FD6840            mvtc    r4, psw
  FFF00A64  FB1E708108        mov.l   #byte_88170, r1  ; XREF OUT: 0x00088170:byte_88170
  FFF00A69  FBFE908108        mov.l   #byte_88190, r15  ; XREF OUT: 0x00088190:byte_88190
  FFF00A6E  FB224817F0FF      mov.l   #unk_FFF01748, r2  ; XREF OUT: 0xFFF01748:unk_FFF01748
loc_FFF00A74:
  ; XREF IN: 0xFFF00A79(Code_Near_Jump)
  FFF00A74  FD6A04            mvfc    psw, r4
  FFF00A77  7D04              btst    #10h, r4
  FFF00A79  21FB              bne.b   loc_FFF00A74  ; XREF OUT: 0xFFF00A74:loc_FFF00A74
  FFF00A7B  F019              bclr    #1, [r1].b
  FFF00A7D  F9F50300          mov.w   #0, 6[r15]
  FFF00A81  5893              movu.b  [r9], r3
  FFF00A83  6022              sub     #2, r2
  FFF00A85  FED324            movu.w  [r3, r2], r4
  FFF00A88  A80B              mov.l   24h+var_20[sp], r3
  FFF00A8A  D7F404            mov.w   r4, 8[r15]
  FFF00A8D  7723000001        and     #10000h, r3
  FFF00A92  F011              bset    #1, [r1].b
  FFF00A94  A00B              mov.l   r3, 24h+var_20[sp]
  FFF00A96  FD6A04            mvfc    psw, r4
  FFF00A99  5734              or      r3, r4
  FFF00A9B  FD6840            mvtc    r4, psw
  FFF00A9E  5893              movu.b  [r9], r3
  FFF00AA0  5806              movu.b  24h+var_24[sp], r6
  FFF00AA2  C3A3              mov.b   r3, [r10]
  FFF00AA4  4B76              add     r7, r6
loc_FFF00AA6:
  ; XREF IN: 0xFFF00A55(Code_Near_Jump)
  FFF00AA6  FB52B0350100      mov.l   #byte_135B0, r5  ; XREF OUT: 0x000135B0:byte_135B0
  FFF00AAC  6604              mov.l   #0, r4
  FFF00AAE  FE0354            mov.b   r4, [r3, r5]
  FFF00AB1  6013              sub     #1, r3
  FFF00AB3  FB427C340100      mov.l   #byte_1347C, r4  ; XREF OUT: 0x0001347C:byte_1347C
  FFF00AB9  6C23              shll    #2, r3
  FFF00ABB  4B34              add     r3, r4
  FFF00ABD  EC41              mov.l   [r4], r1
  FFF00ABF  0543FBFF          bsr.a   sub_FFF00602  ; XREF OUT: 0xFFF00602:sub_FFF00602
  FFF00AC3  5864              movu.b  [r6], r4
loc_FFF00AC5:
  ; XREF IN: 0xFFF00A47(Code_Near_Jump)
  FFF00AC5  FD8445            shlr    #4, r4, r5
  FFF00AC8  64F5              and     #0Fh, r5
  FFF00ACA  FEC583            movu.b  [r5, r8], r3
  FFF00ACD  C393              mov.b   r3, [r9]
  FFF00ACF  6103              cmp     #0, r3
  FFF00AD1  207C              beq.b   loc_FFF00B4D  ; XREF OUT: 0xFFF00B4D:loc_FFF00B4D
  FFF00AD3  5802              movu.b  24h+var_24[sp], r2
  FFF00AD5  58A4              movu.b  [r10], r4
  FFF00AD7  6C32              shll    #3, r2
  FFF00AD9  4B23              add     r2, r3
  FFF00ADB  6243              add     #4, r3
  FFF00ADD  C393              mov.b   r3, [r9]
  FFF00ADF  5B33              movu.b  r3, r3
  FFF00AE1  4734              cmp     r3, r4
  FFF00AE3  204D              beq.b   loc_FFF00B30  ; XREF OUT: 0xFFF00B30:loc_FFF00B30
  FFF00AE5  FD6A04            mvfc    psw, r4
  FFF00AE8  A084              mov.l   r4, 24h+var_1C[sp]
  FFF00AEA  7724FFFFFE        and     #-10001h, r4
  FFF00AEF  FD6840            mvtc    r4, psw
  FFF00AF2  FB1E708108        mov.l   #byte_88170, r1  ; XREF OUT: 0x00088170:byte_88170
  FFF00AF7  FBFE908108        mov.l   #byte_88190, r15  ; XREF OUT: 0x00088190:byte_88190
  FFF00AFC  FB224817F0FF      mov.l   #unk_FFF01748, r2  ; XREF OUT: 0xFFF01748:unk_FFF01748
loc_FFF00B02:
  ; XREF IN: 0xFFF00B07(Code_Near_Jump)
  FFF00B02  FD6A05            mvfc    psw, r5
  FFF00B05  7D05              btst    #10h, r5
  FFF00B07  21FB              bne.b   loc_FFF00B02  ; XREF OUT: 0xFFF00B02:loc_FFF00B02
  FFF00B09  F019              bclr    #1, [r1].b
  FFF00B0B  F9F50300          mov.w   #0, 6[r15]
  FFF00B0F  5893              movu.b  [r9], r3
  FFF00B11  6022              sub     #2, r2
  FFF00B13  FED325            movu.w  [r3, r2], r5
  FFF00B16  A883              mov.l   24h+var_1C[sp], r3
  FFF00B18  D7F504            mov.w   r5, 8[r15]
  FFF00B1B  7723000001        and     #10000h, r3
  FFF00B20  F011              bset    #1, [r1].b
  FFF00B22  A083              mov.l   r3, 24h+var_1C[sp]
  FFF00B24  FD6A04            mvfc    psw, r4
  FFF00B27  5734              or      r3, r4
  FFF00B29  FD6840            mvtc    r4, psw
  FFF00B2C  5893              movu.b  [r9], r3
  FFF00B2E  C3A3              mov.b   r3, [r10]
loc_FFF00B30:
  ; XREF IN: 0xFFF00AE3(Code_Near_Jump)
  FFF00B30  FB52B0350100      mov.l   #byte_135B0, r5  ; XREF OUT: 0x000135B0:byte_135B0
  FFF00B36  6604              mov.l   #0, r4
  FFF00B38  FE0354            mov.b   r4, [r3, r5]
  FFF00B3B  6013              sub     #1, r3
  FFF00B3D  FB427C340100      mov.l   #byte_1347C, r4  ; XREF OUT: 0x0001347C:byte_1347C
  FFF00B43  6C23              shll    #2, r3
  FFF00B45  4B34              add     r3, r4
  FFF00B47  EC41              mov.l   [r4], r1
  FFF00B49  05B9FAFF          bsr.a   sub_FFF00602  ; XREF OUT: 0xFFF00602:sub_FFF00602
loc_FFF00B4D:
  ; XREF IN: 0xFFF00AD1(Code_Near_Jump)
  FFF00B4D  5802              movu.b  24h+var_24[sp], r2
  FFF00B4F  6212              add     #1, r2
  FFF00B51  C302              mov.b   r2, 24h+var_24[sp]
loc_FFF00B53:
  ; XREF IN: 0xFFF00A28(Code_Near_Jump)
  FFF00B53  5B22              movu.b  r2, r2
  FFF00B55  FBE26C17F0FF      mov.l   #unk_FFF0176C, r14  ; XREF OUT: 0xFFF0176C:unk_FFF0176C
  FFF00B5B  0604E2            cmp     [r14].b, r2
  FFF00B5E  2805              bge.b   loc_FFF00B63  ; XREF OUT: 0xFFF00B63:loc_FFF00B63
  FFF00B60  38CBFE            bra.w   loc_FFF00A2B  ; XREF OUT: 0xFFF00A2B:loc_FFF00A2B
loc_FFF00B63:
  ; XREF IN: 0xFFF00B5E(Code_Near_Jump)
  FFF00B63  FB12A8340100      mov.l   #byte_134A8, r1  ; XREF OUT: 0x000134A8:byte_134A8
  FFF00B69  39A7FE            bsr.w   sub_FFF00A10  ; XREF OUT: 0xFFF00A10:sub_FFF00A10
  FFF00B6C  C391              mov.b   r1, [r9]
  FFF00B6E  7551FF            cmp     #-1, r1
  FFF00B71  3A8200            beq.w   loc_FFF00BF3  ; XREF OUT: 0xFFF00BF3:loc_FFF00BF3
  FFF00B74  FB526A17F0FF      mov.l   #unk_FFF0176A, r5  ; XREF OUT: 0xFFF0176A:unk_FFF0176A
  FFF00B7A  5854              movu.b  [r5], r4
  FFF00B7C  FF2341            add     r4, r1, r3
  FFF00B7F  6213              add     #1, r3
  FFF00B81  C393              mov.b   r3, [r9]
  FFF00B83  58A4              movu.b  [r10], r4
  FFF00B85  5B33              movu.b  r3, r3
  FFF00B87  4734              cmp     r3, r4
  FFF00B89  204D              beq.b   loc_FFF00BD6  ; XREF OUT: 0xFFF00BD6:loc_FFF00BD6
  FFF00B8B  FD6A04            mvfc    psw, r4
  FFF00B8E  A08C              mov.l   r4, 24h+var_18[sp]
  FFF00B90  7724FFFFFE        and     #-10001h, r4
  FFF00B95  FD6840            mvtc    r4, psw
  FFF00B98  FB1E708108        mov.l   #byte_88170, r1  ; XREF OUT: 0x00088170:byte_88170
  FFF00B9D  FBFE908108        mov.l   #byte_88190, r15  ; XREF OUT: 0x00088190:byte_88190
  FFF00BA2  FB224817F0FF      mov.l   #unk_FFF01748, r2  ; XREF OUT: 0xFFF01748:unk_FFF01748
loc_FFF00BA8:
  ; XREF IN: 0xFFF00BAD(Code_Near_Jump)
  FFF00BA8  FD6A05            mvfc    psw, r5
  FFF00BAB  7D05              btst    #10h, r5
  FFF00BAD  21FB              bne.b   loc_FFF00BA8  ; XREF OUT: 0xFFF00BA8:loc_FFF00BA8
  FFF00BAF  F019              bclr    #1, [r1].b
  FFF00BB1  F9F50300          mov.w   #0, 6[r15]
  FFF00BB5  5893              movu.b  [r9], r3
  FFF00BB7  6022              sub     #2, r2
  FFF00BB9  FED325            movu.w  [r3, r2], r5
  FFF00BBC  A88B              mov.l   24h+var_18[sp], r3
  FFF00BBE  D7F504            mov.w   r5, 8[r15]
  FFF00BC1  7723000001        and     #10000h, r3
  FFF00BC6  F011              bset    #1, [r1].b
  FFF00BC8  A08B              mov.l   r3, 24h+var_18[sp]
  FFF00BCA  FD6A04            mvfc    psw, r4
  FFF00BCD  5734              or      r3, r4
  FFF00BCF  FD6840            mvtc    r4, psw
  FFF00BD2  5893              movu.b  [r9], r3
  FFF00BD4  C3A3              mov.b   r3, [r10]
loc_FFF00BD6:
  ; XREF IN: 0xFFF00B89(Code_Near_Jump)
  FFF00BD6  FB52B0350100      mov.l   #byte_135B0, r5  ; XREF OUT: 0x000135B0:byte_135B0
  FFF00BDC  6604              mov.l   #0, r4
  FFF00BDE  FE0354            mov.b   r4, [r3, r5]
  FFF00BE1  6013              sub     #1, r3
  FFF00BE3  FB427C340100      mov.l   #byte_1347C, r4  ; XREF OUT: 0x0001347C:byte_1347C
  FFF00BE9  6C23              shll    #2, r3
  FFF00BEB  4B34              add     r3, r4
  FFF00BED  EC41              mov.l   [r4], r1
  FFF00BEF  0513FAFF          bsr.a   sub_FFF00602  ; XREF OUT: 0xFFF00602:sub_FFF00602
loc_FFF00BF3:
  ; XREF IN: 0xFFF00B71(Code_Near_Jump)
  FFF00BF3  710010            add     #10h, sp, sp
  FFF00BF6  6F6A              popm    r6-r10
  FFF00BF8  38F2FD            bra.w   loc_FFF009EA  ; XREF OUT: 0xFFF009EA:loc_FFF009EA
