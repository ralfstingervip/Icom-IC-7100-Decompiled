; ============================================================================
; Function: sub_FFF594E1
; Address:  0xFFF594E1 - 0xFFF595AA (size=201 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF595C4 (sub_FFF595AA) [Code_Near_Call]
;   <- 0xFFF596CA (sub_FFF596B1) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF58F53 (sub_FFF58F53) [Code_Near_Call]
;   -> 0xFFF50768 (sub_FFF50768) [Code_Near_Call]
; ============================================================================

sub_FFF594E1:
  ; XREF IN: 0xFFF595C4(Code_Near_Call), 0xFFF596CA(Code_Near_Call)
  FFF594E1  6E6C              pushm   r6-r12
  FFF594E3  7100E8            add     #-18h, sp, sp
  FFF594E6  FB526C430000      mov.l   #byte_436C, r5  ; XREF OUT: 0x0000436C:byte_436C
  FFF594EC  EF36              mov.l   r3, r6
  FFF594EE  5C53              movu.w  [r5], r3
  FFF594F0  5F1B              movu.w  r1, r11
  FFF594F2  5B28              movu.b  r2, r8
  FFF594F4  FF09B3            sub     r11, r3, r9
  FFF594F7  FBC2A1CE0000      mov.l   #byte_CEA1, r12  ; XREF OUT: 0x0000CEA1:byte_CEA1
  FFF594FD  FDC187            shll    #1, r8, r7
  FFF59500  6019              sub     #1, r9
  FFF59502  FBA299C70000      mov.l   #byte_C799, r10  ; XREF OUT: 0x0000C799:byte_C799
  FFF59508  4BC7              add     r12, r7
  FFF5950A  FDC1B5            shll    #1, r11, r5
  FFF5950D  5F99              movu.w  r9, r9
  FFF5950F  E70A05            mov.l   r10, 18h+var_4[sp]
  FFF59512  4B5A              add     r5, r10
  FFF59514  06C47B            cmp     [r7].uw, r11
  FFF59517  211A              bne.b   loc_FFF59531  ; XREF OUT: 0xFFF59531:loc_FFF59531
  FFF59519  71B101            add     #1, r11, r1
  FFF5951C  5F11              movu.w  r1, r1
  FFF5951E  755818            cmp     #18h, r8
  FFF59521  1E                bne.s   loc_FFF59527  ; XREF OUT: 0xFFF59527:loc_FFF59527
  FFF59522  4731              cmp     r3, r1
  FFF59524  11                beq.s   loc_FFF5952D  ; XREF OUT: 0xFFF5952D:loc_FFF5952D
  FFF59525  2E0C              bra.b   loc_FFF59531  ; XREF OUT: 0xFFF59531:loc_FFF59531
loc_FFF59527:
  ; XREF IN: 0xFFF59521(Code_Near_Jump)
  FFF59527  392CFA            bsr.w   sub_FFF58F53  ; XREF OUT: 0xFFF58F53:sub_FFF58F53
  FFF5952A  4781              cmp     r8, r1
  FFF5952C  15                beq.s   loc_FFF59531  ; XREF OUT: 0xFFF59531:loc_FFF59531
loc_FFF5952D:
  ; XREF IN: 0xFFF59524(Code_Near_Jump)
  FFF5952D  F879FFFF          mov.w   #-1, [r7]
loc_FFF59531:
  ; XREF IN: 0xFFF59517(Code_Near_Jump), 0xFFF59525(Code_Near_Jump), 0xFFF5952C(Code_Near_Jump), 0xFFF59546(Code_Near_Jump), 0xFFF5954C(Code_Near_Jump)
  FFF59531  6218              add     #1, r8
  FFF59533  5B88              movu.b  r8, r8
  FFF59535  755819            cmp     #19h, r8
  FFF59538  2816              bge.b   loc_FFF5954E  ; XREF OUT: 0xFFF5954E:loc_FFF5954E
  FFF5953A  FDC184            shll    #1, r8, r4
  FFF5953D  4BC4              add     r12, r4
  FFF5953F  5C45              movu.w  [r4], r5
  FFF59541  7705FFFF00        cmp     #0FFFFh, r5
  FFF59546  20EB              beq.b   loc_FFF59531  ; XREF OUT: 0xFFF59531:loc_FFF59531
  FFF59548  6015              sub     #1, r5
  FFF5954A  D345              mov.w   r5, [r4]
  FFF5954C  2EE5              bra.b   loc_FFF59531  ; XREF OUT: 0xFFF59531:loc_FFF59531
loc_FFF5954E:
  ; XREF IN: 0xFFF59538(Code_Near_Jump)
  FFF5954E  6109              cmp     #0, r9
  FFF59550  2020              beq.b   loc_FFF59570  ; XREF OUT: 0xFFF59570:loc_FFF59570
  FFF59552  71A502            add     #2, r10, r5
  FFF59555  FDC193            shll    #1, r9, r3
  FFF59558  475A              cmp     r5, r10
  FFF5955A  2A0A              bgt.b   loc_FFF59564  ; XREF OUT: 0xFFF59564:loc_FFF59564
  FFF5955C  EFA1              mov.l   r10, r1
  FFF5955E  EF52              mov.l   r5, r2
  FFF59560  7F8F              smovf
  FFF59562  2E0E              bra.b   loc_FFF59570  ; XREF OUT: 0xFFF59570:loc_FFF59570
loc_FFF59564:
  ; XREF IN: 0xFFF5955A(Code_Near_Jump)
  FFF59564  FF21A3            add     r10, r3, r1
  FFF59567  FF2253            add     r5, r3, r2
  FFF5956A  6011              sub     #1, r1
  FFF5956C  6012              sub     #1, r2
  FFF5956E  7F8B              smovb
loc_FFF59570:
  ; XREF IN: 0xFFF59550(Code_Near_Jump), 0xFFF59562(Code_Near_Jump)
  FFF59570  FB426C430000      mov.l   #byte_436C, r4  ; XREF OUT: 0x0000436C:byte_436C
  FFF59576  5C45              movu.w  [r4], r5
  FFF59578  ED0F05            mov.l   18h+var_4[sp], r15
  FFF5957B  6015              sub     #1, r5
  FFF5957D  6C19              shll    #1, r9
  FFF5957F  D345              mov.w   r5, [r4]
  FFF59581  FB4EFFFF00        mov.l   #byte_FFFF, r4  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF59586  5F55              movu.w  r5, r5
  FFF59588  6229              add     #2, r9
  FFF5958A  FE15F4            mov.w   r4, [r5, r15]
  FFF5958D  C306              mov.b   r6, 18h+var_18[sp]
  FFF5958F  3C0100            mov.b   #0, 18h+var_17[sp]
  FFF59592  3C0201            mov.b   #1, 18h+var_16[sp]
  FFF59595  3C0404            mov.b   #4, 18h+var_14[sp]
  FFF59598  D70B04            mov.w   r11, 18h+var_10[sp]
  FFF5959B  E70A03            mov.l   r10, 18h+var_C[sp]
  FFF5959E  D70908            mov.w   r9, 18h+var_8[sp]
  FFF595A1  EF01              mov.l   sp, r1
  FFF595A3  05C571FF          bsr.a   sub_FFF50768  ; XREF OUT: 0xFFF50768:sub_FFF50768
  FFF595A7  3F6C0D            rtsd    #34h, r6-r12
