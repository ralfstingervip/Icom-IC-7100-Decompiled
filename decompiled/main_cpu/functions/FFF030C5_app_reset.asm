; ============================================================================
; Function: app_reset
; Address:  0xFFF030C5 - 0xFFF030DD (size=800 bytes, chunks=4)
; Callers (3):
;   <- 0xFFF0047C (non-func) [Code_Near_Jump]
;   <- 0xFFF009E8 (sub_FFF0097A) [Code_Near_Jump]
;   <- 0xFFF00A0F (sub_FFF00A03) [Code_Near_Jump]
; Callees (10):
;   -> 0xFFF005F5 (sub_FFF005F5) [Code_Near_Call]
;   -> 0xFFF004E4 (app_code_start) [Code_Near_Jump]
;   -> 0xFFF00602 (sub_FFF00602) [Code_Near_Call]
;   -> 0xFFF00A10 (sub_FFF00A10) [Code_Near_Call]
;   -> 0xFFF004E6 (sub_FFF004E6) [Code_Near_Call]
;   -> 0xFFF017D0 (sub_FFF017D0) [Code_Near_Call]
;   -> 0xFFF00C2A (sub_FFF00C2A) [Code_Near_Call]
;   -> 0xFFF00537 (sub_FFF00537) [Code_Near_Call]
;   -> 0xFFF008E1 (sub_FFF008E1) [Code_Near_Call]
;   -> 0xFFF024C4 (sub_FFF024C4) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF030C5..0xFFF030DD ---
app_reset:
  ; XREF IN: 0xFFF0047C(Code_Near_Jump)
  FFF030C5  FB323CCCF7FF      mov.l   #unk_FFF7CC3C, r3  ; XREF OUT: 0xFFF7CC3C:unk_FFF7CC3C
  FFF030CB  EC34              mov.l   [r3], r4
  FFF030CD  FD684A            mvtc    r4, isp
  FFF030D0  EC34              mov.l   [r3], r4
  FFF030D2  FD6842            mvtc    r4, usp
  FFF030D5  05EFF3FF          bsr.a   sub_FFF024C4  ; XREF OUT: 0xFFF024C4:sub_FFF024C4
  FFF030D9  046ADBFF          bra.a   loc_FFF00C43  ; XREF OUT: 0xFFF00C43:loc_FFF00C43
; --- Chunk 0xFFF009EA..0xFFF00A03 ---
loc_FFF009EA:
  ; XREF IN: 0xFFF00BF8(Code_Near_Jump)
  FFF009EA  FB123CCCF7FF      mov.l   #unk_FFF7CC3C, r1  ; XREF OUT: 0xFFF7CC3C:unk_FFF7CC3C
  FFF009F0  EC10              mov.l   [r1], sp
  FFF009F2  FB42B0350100      mov.l   #byte_135B0, r4  ; XREF OUT: 0x000135B0:byte_135B0
  FFF009F8  F84400            mov.b   #0, [r4]
  FFF009FB  05FAFBFF          bsr.a   sub_FFF005F5  ; XREF OUT: 0xFFF005F5:sub_FFF005F5
  FFF009FF  04E5FAFF          bra.a   app_code_start  ; XREF OUT: 0xFFF004E4:app_code_start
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
; --- Chunk 0xFFF00C43..0xFFF00D4A ---
loc_FFF00C43:
  ; XREF IN: 0xFFF030D9(Code_Near_Jump)
  FFF00C43  6E69              pushm   r6-r9
  FFF00C45  6605              mov.l   #0, r5
  FFF00C47  FB429C350100      mov.l   #byte_1359C, r4  ; XREF OUT: 0x0001359C:byte_1359C
  FFF00C4D  FB32A0350100      mov.l   #byte_135A0, r3  ; XREF OUT: 0x000135A0:byte_135A0
  FFF00C53  E345              mov.l   r5, [r4]
  FFF00C55  E335              mov.l   r5, [r3]
  FFF00C57  FB32A4350100      mov.l   #byte_135A4, r3  ; XREF OUT: 0x000135A4:byte_135A4
  FFF00C5D  FB42AC350100      mov.l   #byte_135AC, r4  ; XREF OUT: 0x000135AC:byte_135AC
  FFF00C63  E335              mov.l   r5, [r3]
  FFF00C65  FB32A8350100      mov.l   #byte_135A8, r3  ; XREF OUT: 0x000135A8:byte_135A8
  FFF00C6B  E345              mov.l   r5, [r4]
  FFF00C6D  FB4216360100      mov.l   #byte_13616, r4  ; XREF OUT: 0x00013616:byte_13616
  FFF00C73  E335              mov.l   r5, [r3]
  FFF00C75  F844FF            mov.b   #-1, [r4]
  FFF00C78  056EF8FF          bsr.a   sub_FFF004E6  ; XREF OUT: 0xFFF004E6:sub_FFF004E6
  FFF00C7C  05540B00          bsr.a   sub_FFF017D0  ; XREF OUT: 0xFFF017D0:sub_FFF017D0
  FFF00C80  FB92BC350100      mov.l   #byte_135BC, r9  ; XREF OUT: 0x000135BC:byte_135BC
  FFF00C86  EF95              mov.l   r9, r5
  FFF00C88  FB226C17F0FF      mov.l   #unk_FFF0176C, r2  ; XREF OUT: 0xFFF0176C:unk_FFF0176C
  FFF00C8E  CC23              mov.b   [r2], r3
  FFF00C90  6604              mov.l   #0, r4
  FFF00C92  6602              mov.l   #0, r2
  FFF00C94  0E                bra.s   loc_FFF00C9A  ; XREF OUT: 0xFFF00C9A:loc_FFF00C9A
loc_FFF00C95:
  ; XREF IN: 0xFFF00C9C(Code_Near_Jump)
  FFF00C95  FD2052            mov.b   r2, [r5+]
  FFF00C98  6214              add     #1, r4
loc_FFF00C9A:
  ; XREF IN: 0xFFF00C94(Code_Near_Jump)
  FFF00C9A  4734              cmp     r3, r4
  FFF00C9C  29F9              blt.b   loc_FFF00C95  ; XREF OUT: 0xFFF00C95:loc_FFF00C95
  FFF00C9E  FB526B17F0FF      mov.l   #unk_FFF0176B, r5  ; XREF OUT: 0xFFF0176B:unk_FFF0176B
  FFF00CA4  5853              movu.b  [r5], r3
  FFF00CA6  FB22BD350100      mov.l   #byte_135BD, r2  ; XREF OUT: 0x000135BD:byte_135BD
  FFF00CAC  FB12A8340100      mov.l   #byte_134A8, r1  ; XREF OUT: 0x000134A8:byte_134A8
  FFF00CB2  3978FF            bsr.w   sub_FFF00C2A  ; XREF OUT: 0xFFF00C2A:sub_FFF00C2A
  FFF00CB5  6607              mov.l   #0, r7
  FFF00CB7  2E7F              bra.b   loc_FFF00D36  ; XREF OUT: 0xFFF00D36:loc_FFF00D36
loc_FFF00CB9:
  ; XREF IN: 0xFFF00D42(Code_Near_Jump)
  FFF00CB9  FB425E17F0FF      mov.l   #unk_FFF0175E, r4  ; XREF OUT: 0xFFF0175E:unk_FFF0175E
  FFF00CBF  FB62B1350100      mov.l   #byte_135B1, r6  ; XREF OUT: 0x000135B1:byte_135B1
  FFF00CC5  FEC745            movu.b  [r7, r4], r5
  FFF00CC8  4B76              add     r7, r6
  FFF00CCA  C365              mov.b   r5, [r6]
  FFF00CCC  FDC274            shll    #2, r7, r4
  FFF00CCF  FB52E816F0FF      mov.l   #unk_FFF016E8, r5  ; XREF OUT: 0xFFF016E8:unk_FFF016E8
  FFF00CD5  4B45              add     r4, r5
  FFF00CD7  EC52              mov.l   [r5], r2
  FFF00CD9  FB527C340100      mov.l   #byte_1347C, r5  ; XREF OUT: 0x0001347C:byte_1347C
  FFF00CDF  7122B0            add     #-50h, r2, r2
  FFF00CE2  4B45              add     r4, r5
  FFF00CE4  717101            add     #1, r7, r1
  FFF00CE7  E352              mov.l   r2, [r5]
  FFF00CE9  5B11              movu.b  r1, r1
  FFF00CEB  054CF8FF          bsr.a   sub_FFF00537  ; XREF OUT: 0xFFF00537:sub_FFF00537
  FFF00CEF  5865              movu.b  [r6], r5
  FFF00CF1  6115              cmp     #1, r5
  FFF00CF3  2136              bne.b   loc_FFF00D29  ; XREF OUT: 0xFFF00D29:loc_FFF00D29
  FFF00CF5  FBE26A17F0FF      mov.l   #unk_FFF0176A, r14  ; XREF OUT: 0xFFF0176A:unk_FFF0176A
  FFF00CFB  58E4              movu.b  [r14], r4
  FFF00CFD  4747              cmp     r4, r7
  FFF00CFF  281C              bge.b   loc_FFF00D1B  ; XREF OUT: 0xFFF00D1B:loc_FFF00D1B
  FFF00D01  FD8372            shlr    #3, r7, r2
  FFF00D04  EF75              mov.l   r7, r5
  FFF00D06  4B92              add     r9, r2
  FFF00D08  FB127017F0FF      mov.l   #unk_FFF01770, r1  ; XREF OUT: 0xFFF01770:unk_FFF01770
  FFF00D0E  6475              and     #7, r5
  FFF00D10  5823              movu.b  [r2], r3
  FFF00D12  FEC514            movu.b  [r5, r1], r4
  FFF00D15  5743              or      r4, r3
  FFF00D17  C323              mov.b   r3, [r2]
  FFF00D19  2E10              bra.b   loc_FFF00D29  ; XREF OUT: 0xFFF00D29:loc_FFF00D29
loc_FFF00D1B:
  ; XREF IN: 0xFFF00CFF(Code_Near_Jump)
  FFF00D1B  FF0847            sub     r4, r7, r8
  FFF00D1E  FB12A8340100      mov.l   #byte_134A8, r1  ; XREF OUT: 0x000134A8:byte_134A8
  FFF00D24  5B82              movu.b  r8, r2
  FFF00D26  39BBFB            bsr.w   sub_FFF008E1  ; XREF OUT: 0xFFF008E1:sub_FFF008E1
loc_FFF00D29:
  ; XREF IN: 0xFFF00CF3(Code_Near_Jump), 0xFFF00D19(Code_Near_Jump)
  FFF00D29  FB52C8350100      mov.l   #byte_135C8, r5  ; XREF OUT: 0x000135C8:byte_135C8
  FFF00D2F  6604              mov.l   #0, r4
  FFF00D31  FE0754            mov.b   r4, [r7, r5]
  FFF00D34  6217              add     #1, r7
loc_FFF00D36:
  ; XREF IN: 0xFFF00CB7(Code_Near_Jump)
  FFF00D36  5B77              movu.b  r7, r7
  FFF00D38  FBE26917F0FF      mov.l   #unk_FFF01769, r14  ; XREF OUT: 0xFFF01769:unk_FFF01769
  FFF00D3E  44E7              cmp     [r14], r7
  FFF00D40  2805              bge.b   loc_FFF00D45  ; XREF OUT: 0xFFF00D45:loc_FFF00D45
  FFF00D42  3877FF            bra.w   loc_FFF00CB9  ; XREF OUT: 0xFFF00CB9:loc_FFF00CB9
loc_FFF00D45:
  ; XREF IN: 0xFFF00D40(Code_Near_Jump)
  FFF00D45  6F69              popm    r6-r9
  FFF00D47  38CCFC            bra.w   loc_FFF00A13  ; XREF OUT: 0xFFF00A13:loc_FFF00A13
