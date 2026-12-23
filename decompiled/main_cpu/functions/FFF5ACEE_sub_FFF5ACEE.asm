; ============================================================================
; Function: sub_FFF5ACEE
; Address:  0xFFF5ACEE - 0xFFF5AE35 (size=327 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF535C1 (sub_FFF535C1) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF1AA89 (sub_FFF1AA89) [Code_Near_Call]
;   -> 0xFFF1AAA0 (sub_FFF1AAA0) [Code_Near_Call]
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
;   -> 0xFFF57B0A (sub_FFF57B0A) [Code_Near_Call]
;   -> 0xFFF5AF5B (sub_FFF5AF5B) [Code_Near_Call]
;   -> 0xFFF5AF1B (sub_FFF5AF1B) [Code_Near_Call]
; ============================================================================

sub_FFF5ACEE:
  ; XREF IN: 0xFFF535C1(Code_Near_Call)
  FFF5ACEE  6E6C              pushm   r6-r12
  FFF5ACF0  7100F0            add     #-10h, sp, sp
  FFF5ACF3  6609              mov.l   #0, r9
  FFF5ACF5  FB1265F10000      mov.l   #byte_F165, r1  ; XREF OUT: 0x0000F165:byte_F165
  FFF5ACFB  754319            mov.l   #19h, r3
  FFF5ACFE  7542FF            mov.l   #-1, r2
  FFF5AD01  EF9A              mov.l   r9, r10
  FFF5AD03  7F88              sstr.b
  FFF5AD05  FBB244CF0000      mov.l   #byte_CF44, r11  ; XREF OUT: 0x0000CF44:byte_CF44
  FFF5AD0B  71B401            add     #1, r11, r4
  FFF5AD0E  A084              mov.l   r4, 10h+var_8[sp]
  FFF5AD10  73940F8801        add     #1880Fh, r9, r4
  FFF5AD15  A08C              mov.l   r4, 10h+var_4[sp]
  FFF5AD17  EF94              mov.l   r9, r4
  FFF5AD19  EF98              mov.l   r9, r8
  FFF5AD1B  FBC265F10000      mov.l   #byte_F165, r12  ; XREF OUT: 0x0000F165:byte_F165
loc_FFF5AD21:
  ; XREF IN: 0xFFF5AE1E(Code_Near_Jump)
  FFF5AD21  FB5297C70000      mov.l   #byte_C797, r5  ; XREF OUT: 0x0000C797:byte_C797
  FFF5AD27  4B45              add     r4, r5
  FFF5AD29  5A56AD07          movu.b  7ADh[r5], r6
  FFF5AD2D  5B99              movu.b  r9, r9
  FFF5AD2F  7556FF            cmp     #-1, r6
  FFF5AD32  210C              bne.b   loc_FFF5AD3E  ; XREF OUT: 0xFFF5AD3E:loc_FFF5AD3E
  FFF5AD34  6109              cmp     #0, r9
  FFF5AD36  1B                bne.s   loc_FFF5AD39  ; XREF OUT: 0xFFF5AD39:loc_FFF5AD39
  FFF5AD37  EF8A              mov.l   r8, r10
loc_FFF5AD39:
  ; XREF IN: 0xFFF5AD36(Code_Near_Jump)
  FFF5AD39  6219              add     #1, r9
  FFF5AD3B  38D800            bra.w   loc_FFF5AE13  ; XREF OUT: 0xFFF5AE13:loc_FFF5AE13
loc_FFF5AD3E:
  ; XREF IN: 0xFFF5AD32(Code_Near_Jump)
  FFF5AD3E  6109              cmp     #0, r9
  FFF5AD40  204C              beq.b   loc_FFF5AD8C  ; XREF OUT: 0xFFF5AD8C:loc_FFF5AD8C
  FFF5AD42  5BAA              movu.b  r10, r10
  FFF5AD44  FF27BA            add     r11, r10, r7
  FFF5AD47  7554C8            cmp     #-38h, r4
  FFF5AD4A  2222              bgeu.b  loc_FFF5AD6C  ; XREF OUT: 0xFFF5AD6C:loc_FFF5AD6C
  FFF5AD4C  FF25B8            add     r11, r8, r5
  FFF5AD4F  7543C8            mov.l   #-38h, r3
  FFF5AD52  4383              sub     r8, r3
  FFF5AD54  4757              cmp     r5, r7
  FFF5AD56  2A0A              bgt.b   loc_FFF5AD60  ; XREF OUT: 0xFFF5AD60:loc_FFF5AD60
  FFF5AD58  EF71              mov.l   r7, r1
  FFF5AD5A  EF52              mov.l   r5, r2
  FFF5AD5C  7F8F              smovf
  FFF5AD5E  2E0E              bra.b   loc_FFF5AD6C  ; XREF OUT: 0xFFF5AD6C:loc_FFF5AD6C
loc_FFF5AD60:
  ; XREF IN: 0xFFF5AD56(Code_Near_Jump)
  FFF5AD60  FF2173            add     r7, r3, r1
  FFF5AD63  FF2253            add     r5, r3, r2
  FFF5AD66  6011              sub     #1, r1
  FFF5AD68  6012              sub     #1, r2
  FFF5AD6A  7F8B              smovb
loc_FFF5AD6C:
  ; XREF IN: 0xFFF5AD4A(Code_Near_Jump), 0xFFF5AD5E(Code_Near_Jump)
  FFF5AD6C  FF04A8            sub     r10, r8, r4
  FFF5AD6F  7545C7            mov.l   #-39h, r5
  FFF5AD72  2E0E              bra.b   loc_FFF5AD80  ; XREF OUT: 0xFFF5AD80:loc_FFF5AD80
loc_FFF5AD74:
  ; XREF IN: 0xFFF5AD84(Code_Near_Jump)
  FFF5AD74  5B55              movu.b  r5, r5
  FFF5AD76  7543FF            mov.l   #-1, r3
  FFF5AD79  FE05B3            mov.b   r3, [r5, r11]
  FFF5AD7C  6015              sub     #1, r5
  FFF5AD7E  6014              sub     #1, r4
loc_FFF5AD80:
  ; XREF IN: 0xFFF5AD72(Code_Near_Jump)
  FFF5AD80  5B44              movu.b  r4, r4
  FFF5AD82  6104              cmp     #0, r4
  FFF5AD84  21F0              bne.b   loc_FFF5AD74  ; XREF OUT: 0xFFF5AD74:loc_FFF5AD74
  FFF5AD86  EFA8              mov.l   r10, r8
  FFF5AD88  6609              mov.l   #0, r9
  FFF5AD8A  5876              movu.b  [r7], r6
loc_FFF5AD8C:
  ; XREF IN: 0xFFF5AD40(Code_Near_Jump)
  FFF5AD8C  EFC1              mov.l   r12, r1
  FFF5AD8E  EF62              mov.l   r6, r2
  FFF5AD90  05F9FCFB          bsr.a   sub_FFF1AA89  ; XREF OUT: 0xFFF1AA89:sub_FFF1AA89
  FFF5AD94  6101              cmp     #0, r1
  FFF5AD96  2036              beq.b   loc_FFF5ADCC  ; XREF OUT: 0xFFF5ADCC:loc_FFF5ADCC
  FFF5AD98  7556C8            cmp     #-38h, r6
  FFF5AD9B  2231              bgeu.b  loc_FFF5ADCC  ; XREF OUT: 0xFFF5ADCC:loc_FFF5ADCC
  FFF5AD9D  6603              mov.l   #0, r3
  FFF5AD9F  EFC1              mov.l   r12, r1
  FFF5ADA1  EF62              mov.l   r6, r2
  FFF5ADA3  05FDFCFB          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
  FFF5ADA7  A889              mov.l   10h+var_4[sp], r1
  FFF5ADA9  FDC365            shll    #3, r6, r5
  FFF5ADAC  4B51              add     r5, r1
  FFF5ADAE  6001              sub     #0, r1
  FFF5ADB0  6683              mov.l   #8, r3
  FFF5ADB2  EF02              mov.l   sp, r2
  FFF5ADB4  05FAC7FB          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF5ADB8  EF65              mov.l   r6, r5
  FFF5ADBA  FB12EDEB0000      mov.l   #byte_EBED, r1  ; XREF OUT: 0x0000EBED:byte_EBED
  FFF5ADC0  6375              mul     #7, r5
  FFF5ADC2  4B51              add     r5, r1
  FFF5ADC4  EF02              mov.l   sp, r2
  FFF5ADC6  0544CDFF          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF5ADCA  2E49              bra.b   loc_FFF5AE13  ; XREF OUT: 0xFFF5AE13:loc_FFF5AE13
loc_FFF5ADCC:
  ; XREF IN: 0xFFF5AD96(Code_Near_Jump), 0xFFF5AD9B(Code_Near_Jump)
  FFF5ADCC  5B88              movu.b  r8, r8
  FFF5ADCE  718501            add     #1, r8, r5
  FFF5ADD1  7555C8            cmp     #-38h, r5
  FFF5ADD4  2226              bgeu.b  loc_FFF5ADFA  ; XREF OUT: 0xFFF5ADFA:loc_FFF5ADFA
  FFF5ADD6  A884              mov.l   10h+var_8[sp], r4
  FFF5ADD8  FF2FB8            add     r11, r8, r15
  FFF5ADDB  4B84              add     r8, r4
  FFF5ADDD  7543C8            mov.l   #-38h, r3
  FFF5ADE0  4353              sub     r5, r3
  FFF5ADE2  474F              cmp     r4, r15
  FFF5ADE4  2A0A              bgt.b   loc_FFF5ADEE  ; XREF OUT: 0xFFF5ADEE:loc_FFF5ADEE
  FFF5ADE6  EFF1              mov.l   r15, r1
  FFF5ADE8  EF42              mov.l   r4, r2
  FFF5ADEA  7F8F              smovf
  FFF5ADEC  2E0E              bra.b   loc_FFF5ADFA  ; XREF OUT: 0xFFF5ADFA:loc_FFF5ADFA
loc_FFF5ADEE:
  ; XREF IN: 0xFFF5ADE4(Code_Near_Jump)
  FFF5ADEE  FF21F3            add     r15, r3, r1
  FFF5ADF1  FF2243            add     r4, r3, r2
  FFF5ADF4  6011              sub     #1, r1
  FFF5ADF6  6012              sub     #1, r2
  FFF5ADF8  7F8B              smovb
loc_FFF5ADFA:
  ; XREF IN: 0xFFF5ADD4(Code_Near_Jump), 0xFFF5ADEC(Code_Near_Jump)
  FFF5ADFA  6613              mov.l   #1, r3
  FFF5ADFC  7544C7            mov.l   #-39h, r4
loc_FFF5ADFF:
  ; XREF IN: 0xFFF5AE0F(Code_Near_Jump)
  FFF5ADFF  6013              sub     #1, r3
  FFF5AE01  7545FF            mov.l   #-1, r5
  FFF5AE04  5B44              movu.b  r4, r4
  FFF5AE06  5B33              movu.b  r3, r3
  FFF5AE08  FE04B5            mov.b   r5, [r4, r11]
  FFF5AE0B  6014              sub     #1, r4
  FFF5AE0D  6103              cmp     #0, r3
  FFF5AE0F  2AF0              bgt.b   loc_FFF5ADFF  ; XREF OUT: 0xFFF5ADFF:loc_FFF5ADFF
  FFF5AE11  6018              sub     #1, r8
loc_FFF5AE13:
  ; XREF IN: 0xFFF5AD3B(Code_Near_Jump), 0xFFF5ADCA(Code_Near_Jump)
  FFF5AE13  6218              add     #1, r8
  FFF5AE15  5B88              movu.b  r8, r8
  FFF5AE17  EF84              mov.l   r8, r4
  FFF5AE19  7558C8            cmp     #-38h, r8
  FFF5AE1C  2205              bgeu.b  loc_FFF5AE21  ; XREF OUT: 0xFFF5AE21:loc_FFF5AE21
  FFF5AE1E  3803FF            bra.w   loc_FFF5AD21  ; XREF OUT: 0xFFF5AD21:loc_FFF5AD21
loc_FFF5AE21:
  ; XREF IN: 0xFFF5AE1C(Code_Near_Jump)
  FFF5AE21  393A01            bsr.w   sub_FFF5AF5B  ; XREF OUT: 0xFFF5AF5B:sub_FFF5AF5B
  FFF5AE24  FB42ECEB0000      mov.l   #byte_EBEC, r4  ; XREF OUT: 0x0000EBEC:byte_EBEC
  FFF5AE2A  FA44F50500        mov.b   #0, 5F5h[r4]
  FFF5AE2F  39EC00            bsr.w   sub_FFF5AF1B  ; XREF OUT: 0xFFF5AF1B:sub_FFF5AF1B
  FFF5AE32  3F6C0B            rtsd    #2Ch, r6-r12
