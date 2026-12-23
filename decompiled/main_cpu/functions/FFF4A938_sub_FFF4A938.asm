; ============================================================================
; Function: sub_FFF4A938
; Address:  0xFFF4A938 - 0xFFF4AA7D (size=325 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF47CD3 (sub_FFF47C26) [Code_Near_Call]
;   <- 0xFFF48F13 (sub_FFF48EDC) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF48627 (sub_FFF48627) [Code_Near_Call]
;   -> 0xFFF483D9 (sub_FFF483D9) [Code_Near_Call]
; ============================================================================

sub_FFF4A938:
  ; XREF IN: 0xFFF47CD3(Code_Near_Call), 0xFFF48F13(Code_Near_Call)
  FFF4A938  6E6B              pushm   r6-r11
  FFF4A93A  60C0              sub     #0Ch, sp
  FFF4A93C  EF2A              mov.l   r2, r10
  FFF4A93E  EF1B              mov.l   r1, r11
  FFF4A940  EF36              mov.l   r3, r6
  FFF4A942  F812FFFFFF7F      mov.l   #7FFFFFFFh, [r1]
  FFF4A948  EF21              mov.l   r2, r1
  FFF4A94A  5B32              movu.b  r3, r2
  FFF4A94C  39DBDC            bsr.w   sub_FFF48627  ; XREF OUT: 0xFFF48627:sub_FFF48627
  FFF4A94F  6216              add     #1, r6
  FFF4A951  EF19              mov.l   r1, r9
  FFF4A953  EFA1              mov.l   r10, r1
  FFF4A955  5B62              movu.b  r6, r2
  FFF4A957  FB72FFFFFF7F      mov.l   #7FFFFFFFh, r7
  FFF4A95D  39CADC            bsr.w   sub_FFF48627  ; XREF OUT: 0xFFF48627:sub_FFF48627
  FFF4A960  7559FF            cmp     #-1, r9
  FFF4A963  3A1501            beq.w   loc_FFF4AA78  ; XREF OUT: 0xFFF4AA78:loc_FFF4AA78
  FFF4A966  7551FF            cmp     #-1, r1
  FFF4A969  3A0F01            beq.w   loc_FFF4AA78  ; XREF OUT: 0xFFF4AA78:loc_FFF4AA78
  FFF4A96C  6219              add     #1, r9
  FFF4A96E  5B98              movu.b  r9, r8
  FFF4A970  4718              cmp     r1, r8
  FFF4A972  3A0801            beq.w   loc_FFF4AA7A  ; XREF OUT: 0xFFF4AA7A:loc_FFF4AA7A
  FFF4A975  6011              sub     #1, r1
  FFF4A977  5B16              movu.b  r1, r6
  FFF4A979  FF0286            sub     r8, r6, r2
  FFF4A97C  FF29A8            add     r10, r8, r9
  FFF4A97F  6212              add     #1, r2
  FFF4A981  EF91              mov.l   r9, r1
  FFF4A983  6623              mov.l   #2, r3
  FFF4A985  5B22              movu.b  r2, r2
  FFF4A987  3952DA            bsr.w   sub_FFF483D9  ; XREF OUT: 0xFFF483D9:sub_FFF483D9
  FFF4A98A  6101              cmp     #0, r1
  FFF4A98C  3BEC00            bne.w   loc_FFF4AA78  ; XREF OUT: 0xFFF4AA78:loc_FFF4AA78
  FFF4A98F  5895              movu.b  [r9], r5
  FFF4A991  EF07              mov.l   sp, r7
  FFF4A993  6691              mov.l   #9, r1
  FFF4A995  75552D            cmp     #2Dh, r5 ; '-'
  FFF4A998  18                bne.s   loc_FFF4A9A0  ; XREF OUT: 0xFFF4A9A0:loc_FFF4A9A0
  FFF4A999  FD2075            mov.b   r5, [r7+]
  FFF4A99C  6218              add     #1, r8
  FFF4A99E  6681              mov.l   #8, r1
loc_FFF4A9A0:
  ; XREF IN: 0xFFF4A998(Code_Near_Jump)
  FFF4A9A0  EF82              mov.l   r8, r2
  FFF4A9A2  0A                bra.s   loc_FFF4A9AC  ; XREF OUT: 0xFFF4A9AC:loc_FFF4A9AC
loc_FFF4A9A3:
  ; XREF IN: 0xFFF4A9B0(Code_Near_Jump)
  FFF4A9A3  FEC2A5            movu.b  [r2, r10], r5
  FFF4A9A6  755530            cmp     #30h, r5 ; '0'
  FFF4A9A9  19                bne.s   loc_FFF4A9B2  ; XREF OUT: 0xFFF4A9B2:loc_FFF4A9B2
  FFF4A9AA  6212              add     #1, r2
loc_FFF4A9AC:
  ; XREF IN: 0xFFF4A9A2(Code_Near_Jump)
  FFF4A9AC  5B22              movu.b  r2, r2
  FFF4A9AE  4762              cmp     r6, r2
  FFF4A9B0  29F3              blt.b   loc_FFF4A9A3  ; XREF OUT: 0xFFF4A9A3:loc_FFF4A9A3
loc_FFF4A9B2:
  ; XREF IN: 0xFFF4A9A9(Code_Near_Jump)
  FFF4A9B2  EF28              mov.l   r2, r8
  FFF4A9B4  2E0D              bra.b   loc_FFF4A9C1  ; XREF OUT: 0xFFF4A9C1:loc_FFF4A9C1
loc_FFF4A9B6:
  ; XREF IN: 0xFFF4A9C3(Code_Near_Jump)
  FFF4A9B6  FEC2A5            movu.b  [r2, r10], r5
  FFF4A9B9  75552E            cmp     #2Eh, r5 ; '.'
  FFF4A9BC  11                beq.s   loc_FFF4A9C5  ; XREF OUT: 0xFFF4A9C5:loc_FFF4A9C5
  FFF4A9BD  6212              add     #1, r2
  FFF4A9BF  5B22              movu.b  r2, r2
loc_FFF4A9C1:
  ; XREF IN: 0xFFF4A9B4(Code_Near_Jump)
  FFF4A9C1  4762              cmp     r6, r2
  FFF4A9C3  2BF3              ble.b   loc_FFF4A9B6  ; XREF OUT: 0xFFF4A9B6:loc_FFF4A9B6
loc_FFF4A9C5:
  ; XREF IN: 0xFFF4A9BC(Code_Near_Jump)
  FFF4A9C5  FF0482            sub     r8, r2, r4
  FFF4A9C8  7115FE            add     #-2, r1, r5
  FFF4A9CB  4754              cmp     r5, r4
  FFF4A9CD  2B05              ble.b   loc_FFF4A9D2  ; XREF OUT: 0xFFF4A9D2:loc_FFF4A9D2
  FFF4A9CF  389700            bra.w   loc_FFF4AA66  ; XREF OUT: 0xFFF4AA66:loc_FFF4AA66
loc_FFF4A9D2:
  ; XREF IN: 0xFFF4A9CD(Code_Near_Jump)
  FFF4A9D2  6011              sub     #1, r1
  FFF4A9D4  5B11              movu.b  r1, r1
  FFF4A9D6  FF2371            add     r7, r1, r3
  FFF4A9D9  4762              cmp     r6, r2
  FFF4A9DB  2906              blt.b   loc_FFF4A9E1  ; XREF OUT: 0xFFF4A9E1:loc_FFF4A9E1
  FFF4A9DD  F83430            mov.b   #30h, [r3] ; '0'
  FFF4A9E0  09                bra.s   loc_FFF4A9E9  ; XREF OUT: 0xFFF4A9E9:loc_FFF4A9E9
loc_FFF4A9E1:
  ; XREF IN: 0xFFF4A9DB(Code_Near_Jump)
  FFF4A9E1  71A501            add     #1, r10, r5
  FFF4A9E4  FEC254            movu.b  [r2, r5], r4
  FFF4A9E7  C334              mov.b   r4, [r3]
loc_FFF4A9E9:
  ; XREF IN: 0xFFF4A9E0(Code_Near_Jump)
  FFF4A9E9  6011              sub     #1, r1
  FFF4A9EB  75452E            mov.l   #2Eh, r5 ; '.'
  FFF4A9EE  5B11              movu.b  r1, r1
  FFF4A9F0  FE0175            mov.b   r5, [r1, r7]
  FFF4A9F3  6012              sub     #1, r2
loc_FFF4A9F5:
  ; XREF IN: 0xFFF4AA0B(Code_Near_Jump)
  FFF4A9F5  5B22              movu.b  r2, r2
  FFF4A9F7  2E19              bra.b   loc_FFF4AA10  ; XREF OUT: 0xFFF4AA10:loc_FFF4AA10
loc_FFF4A9F9:
  ; XREF IN: 0xFFF4AA12(Code_Near_Jump)
  FFF4A9F9  6011              sub     #1, r1
  FFF4A9FB  5B11              movu.b  r1, r1
  FFF4A9FD  FF2471            add     r7, r1, r4
  FFF4AA00  4782              cmp     r8, r2
  FFF4AA02  290B              blt.b   loc_FFF4AA0D  ; XREF OUT: 0xFFF4AA0D:loc_FFF4AA0D
  FFF4AA04  FEC2A5            movu.b  [r2, r10], r5
  FFF4AA07  6012              sub     #1, r2
  FFF4AA09  C345              mov.b   r5, [r4]
  FFF4AA0B  2EEA              bra.b   loc_FFF4A9F5  ; XREF OUT: 0xFFF4A9F5:loc_FFF4A9F5
loc_FFF4AA0D:
  ; XREF IN: 0xFFF4AA02(Code_Near_Jump)
  FFF4AA0D  F84430            mov.b   #30h, [r4] ; '0'
loc_FFF4AA10:
  ; XREF IN: 0xFFF4A9F7(Code_Near_Jump)
  FFF4AA10  6101              cmp     #0, r1
  FFF4AA12  24E7              bgtu.b  loc_FFF4A9F9  ; XREF OUT: 0xFFF4A9F9:loc_FFF4A9F9
  FFF4AA14  B184              movu.b  0Ch+var_6[sp], r4
  FFF4AA16  B10D              movu.b  0Ch+var_7[sp], r5
  FFF4AA18  63A4              mul     #0Ah, r4
  FFF4AA1A  490408            add     0Ch+var_4[sp], r4
  FFF4AA1D  751564            mul     #64h, r5 ; 'd'
  FFF4AA20  4B54              add     r5, r4
  FFF4AA22  B105              movu.b  0Ch+var_8[sp], r5
  FFF4AA24  7615E803          mul     #3E8h, r5
  FFF4AA28  4B54              add     r5, r4
  FFF4AA2A  B08D              movu.b  0Ch+var_9[sp], r5
  FFF4AA2C  76151027          mul     #2710h, r5
  FFF4AA30  4B54              add     r5, r4
  FFF4AA32  B085              movu.b  0Ch+var_A[sp], r5
  FFF4AA34  7715A08601        mul     #186A0h, r5
  FFF4AA39  4B54              add     r5, r4
  FFF4AA3B  B00D              movu.b  0Ch+var_B[sp], r5
  FFF4AA3D  771540420F        mul     #0F4240h, r5
  FFF4AA42  4B54              add     r5, r4
  FFF4AA44  7047B032D2FC      add     #-32DCD50h, r4, r7
  FFF4AA4A  5804              movu.b  0Ch+var_C[sp], r4
  FFF4AA4C  75542D            cmp     #2Dh, r4 ; '-'
  FFF4AA4F  1D                bne.s   loc_FFF4AA54  ; XREF OUT: 0xFFF4AA54:loc_FFF4AA54
  FFF4AA50  7E17              neg     r7
  FFF4AA52  2E26              bra.b   loc_FFF4AA78  ; XREF OUT: 0xFFF4AA78:loc_FFF4AA78
loc_FFF4AA54:
  ; XREF IN: 0xFFF4AA4F(Code_Near_Jump)
  FFF4AA54  EF45              mov.l   r4, r5
  FFF4AA56  741580969800      mul     #989680h, r5
  FFF4AA5C  4B75              add     r7, r5
  FFF4AA5E  705700C863E3      add     #-1C9C3800h, r5, r7
  FFF4AA64  2E14              bra.b   loc_FFF4AA78  ; XREF OUT: 0xFFF4AA78:loc_FFF4AA78
loc_FFF4AA66:
  ; XREF IN: 0xFFF4A9CF(Code_Near_Jump)
  FFF4AA66  5805              movu.b  0Ch+var_C[sp], r5
  FFF4AA68  FB7200E1F505      mov.l   #5F5E100h, r7
  FFF4AA6E  75552D            cmp     #2Dh, r5 ; '-'
  FFF4AA71  1F                bne.s   loc_FFF4AA78  ; XREF OUT: 0xFFF4AA78:loc_FFF4AA78
  FFF4AA72  FB72806967FF      mov.l   #-989680h, r7
loc_FFF4AA78:
  ; XREF IN: 0xFFF4A963(Code_Near_Jump), 0xFFF4A969(Code_Near_Jump), 0xFFF4A98C(Code_Near_Jump), 0xFFF4AA52(Code_Near_Jump), 0xFFF4AA64(Code_Near_Jump), 0xFFF4AA71(Code_Near_Jump)
  FFF4AA78  E3B7              mov.l   r7, [r11]
loc_FFF4AA7A:
  ; XREF IN: 0xFFF4A972(Code_Near_Jump)
  FFF4AA7A  3F6B09            rtsd    #24h, r6-r11
