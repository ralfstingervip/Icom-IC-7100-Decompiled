; ============================================================================
; Function: sub_FFF66CAF
; Address:  0xFFF66CAF - 0xFFF66D89 (size=218 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF66E4E (sub_FFF66E20) [Code_Near_Call]
; Callees (10):
;   -> 0xFFF66AF0 (sub_FFF66AF0) [Code_Near_Call]
;   -> 0xFFF66C85 (sub_FFF66C85) [Code_Near_Call]
;   -> 0xFFF669EB (sub_FFF669EB) [Code_Near_Call]
;   -> 0xFFF34FD5 (sub_FFF34FD5) [Code_Near_Call]
;   -> 0xFFF667B6 (sub_FFF667B6) [Code_Near_Call]
;   -> 0xFFF4A55E (sub_FFF4A55E) [Code_Near_Call]
;   -> 0xFFF65EB8 (sub_FFF65EB8) [Code_Near_Call]
;   -> 0xFFF65EFC (sub_FFF65EFC) [Code_Near_Call]
;   -> 0xFFF65F18 (sub_FFF65F18) [Code_Near_Call]
;   -> 0xFFF3508A (sub_FFF3508A) [Code_Near_Call]
; ============================================================================

sub_FFF66CAF:
  ; XREF IN: 0xFFF66E4E(Code_Near_Call)
  FFF66CAF  6E69              pushm   r6-r9
  FFF66CB1  6040              sub     #4, sp
  FFF66CB3  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF66CB9  5A592D01          movu.b  12Dh[r5], r9
  FFF66CBD  5A582E01          movu.b  12Eh[r5], r8
  FFF66CC1  FBF21B1C0100      mov.l   #byte_11C1B, r15  ; XREF OUT: 0x00011C1B:byte_11C1B
  FFF66CC7  58F1              movu.b  [r15], r1
  FFF66CC9  5A572C01          movu.b  12Ch[r5], r7
  FFF66CCD  F80600            mov.l   #0, 4+var_4[sp]
  FFF66CD0  EF02              mov.l   sp, r2
  FFF66CD2  EF94              mov.l   r9, r4
  FFF66CD4  EF83              mov.l   r8, r3
  FFF66CD6  391AFE            bsr.w   sub_FFF66AF0  ; XREF OUT: 0xFFF66AF0:sub_FFF66AF0
  FFF66CD9  EF16              mov.l   r1, r6
  FFF66CDB  EF01              mov.l   sp, r1
  FFF66CDD  EF72              mov.l   r7, r2
  FFF66CDF  39A6FF            bsr.w   sub_FFF66C85  ; XREF OUT: 0xFFF66C85:sub_FFF66C85
  FFF66CE2  711700            add     #0, r1, r7
  FFF66CE5  3A8100            beq.w   loc_FFF66D66  ; XREF OUT: 0xFFF66D66:loc_FFF66D66
  FFF66CE8  6106              cmp     #0, r6
  FFF66CEA  2150              bne.b   loc_FFF66D3A  ; XREF OUT: 0xFFF66D3A:loc_FFF66D3A
  FFF66CEC  6108              cmp     #0, r8
  FFF66CEE  2115              bne.b   loc_FFF66D03  ; XREF OUT: 0xFFF66D03:loc_FFF66D03
  FFF66CF0  FB42D01A0100      mov.l   #byte_11AD0, r4  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF66CF6  B049              movu.b  1[r4], r1
  FFF66CF8  39F3FC            bsr.w   sub_FFF669EB  ; XREF OUT: 0xFFF669EB:sub_FFF669EB
  FFF66CFB  6101              cmp     #0, r1
  FFF66CFD  16                beq.s   loc_FFF66D03  ; XREF OUT: 0xFFF66D03:loc_FFF66D03
  FFF66CFE  3C1201            mov.b   #1, 2[r1]
  FFF66D01  2E65              bra.b   loc_FFF66D66  ; XREF OUT: 0xFFF66D66:loc_FFF66D66
loc_FFF66D03:
  ; XREF IN: 0xFFF66CEE(Code_Near_Jump), 0xFFF66CFD(Code_Near_Jump)
  FFF66D03  6611              mov.l   #1, r1
  FFF66D05  05D0E2FC          bsr.a   sub_FFF34FD5  ; XREF OUT: 0xFFF34FD5:sub_FFF34FD5
  FFF66D09  FB42D01A0100      mov.l   #byte_11AD0, r4  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF66D0F  B049              movu.b  1[r4], r1
  FFF66D11  6602              mov.l   #0, r2
  FFF66D13  39A3FA            bsr.w   sub_FFF667B6  ; XREF OUT: 0xFFF667B6:sub_FFF667B6
  FFF66D16  5805              movu.b  4+var_4[sp], r5
  FFF66D18  6105              cmp     #0, r5
  FFF66D1A  2118              bne.b   loc_FFF66D32  ; XREF OUT: 0xFFF66D32:loc_FFF66D32
  FFF66D1C  6108              cmp     #0, r8
  FFF66D1E  2014              beq.b   loc_FFF66D32  ; XREF OUT: 0xFFF66D32:loc_FFF66D32
  FFF66D20  6109              cmp     #0, r9
  FFF66D22  2010              beq.b   loc_FFF66D32  ; XREF OUT: 0xFFF66D32:loc_FFF66D32
  FFF66D24  FB42D01A0100      mov.l   #byte_11AD0, r4  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF66D2A  B049              movu.b  1[r4], r1
  FFF66D2C  39BFFC            bsr.w   sub_FFF669EB  ; XREF OUT: 0xFFF669EB:sub_FFF669EB
  FFF66D2F  3C1200            mov.b   #0, 2[r1]
loc_FFF66D32:
  ; XREF IN: 0xFFF66D1A(Code_Near_Jump), 0xFFF66D1E(Code_Near_Jump), 0xFFF66D22(Code_Near_Jump)
  FFF66D32  6611              mov.l   #1, r1
  FFF66D34  052A38FE          bsr.a   sub_FFF4A55E  ; XREF OUT: 0xFFF4A55E:sub_FFF4A55E
  FFF66D38  2E2E              bra.b   loc_FFF66D66  ; XREF OUT: 0xFFF66D66:loc_FFF66D66
loc_FFF66D3A:
  ; XREF IN: 0xFFF66CEA(Code_Near_Jump)
  FFF66D3A  FB42D01A0100      mov.l   #byte_11AD0, r4  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF66D40  B049              movu.b  1[r4], r1
  FFF66D42  39A9FC            bsr.w   sub_FFF669EB  ; XREF OUT: 0xFFF669EB:sub_FFF669EB
  FFF66D45  6101              cmp     #0, r1
  FFF66D47  2016              beq.b   loc_FFF66D5D  ; XREF OUT: 0xFFF66D5D:loc_FFF66D5D
  FFF66D49  71160C            add     #0Ch, r1, r6
  FFF66D4C  B082              movu.b  4+var_2[sp], r2
  FFF66D4E  EF61              mov.l   r6, r1
  FFF66D50  3968F1            bsr.w   sub_FFF65EB8  ; XREF OUT: 0xFFF65EB8:sub_FFF65EB8
  FFF66D53  EF61              mov.l   r6, r1
  FFF66D55  39A7F1            bsr.w   sub_FFF65EFC  ; XREF OUT: 0xFFF65EFC:sub_FFF65EFC
  FFF66D58  EF61              mov.l   r6, r1
  FFF66D5A  39BEF1            bsr.w   sub_FFF65F18  ; XREF OUT: 0xFFF65F18:sub_FFF65F18
loc_FFF66D5D:
  ; XREF IN: 0xFFF66D47(Code_Near_Jump)
  FFF66D5D  B00D              movu.b  4+var_3[sp], r5
  FFF66D5F  6105              cmp     #0, r5
  FFF66D61  15                beq.s   loc_FFF66D66  ; XREF OUT: 0xFFF66D66:loc_FFF66D66
  FFF66D62  0528E3FC          bsr.a   sub_FFF3508A  ; XREF OUT: 0xFFF3508A:sub_FFF3508A
loc_FFF66D66:
  ; XREF IN: 0xFFF66CE5(Code_Near_Jump), 0xFFF66D01(Code_Near_Jump), 0xFFF66D38(Code_Near_Jump), 0xFFF66D61(Code_Near_Jump)
  FFF66D66  FB42141C0100      mov.l   #byte_11C14, r4  ; XREF OUT: 0x00011C14:byte_11C14
  FFF66D6C  6107              cmp     #0, r7
  FFF66D6E  FCDB51            scne.l  r5
  FFF66D71  FBF21B1C0100      mov.l   #byte_11C1B, r15  ; XREF OUT: 0x00011C1B:byte_11C1B
  FFF66D77  C004              mov.b   4+var_4[sp], [r4]
  FFF66D79  FB42151C0100      mov.l   #byte_11C15, r4  ; XREF OUT: 0x00011C15:byte_11C15
  FFF66D7F  C3F5              mov.b   r5, [r15]
  FFF66D81  C10402            mov.b   4+var_2[sp], [r4]
  FFF66D84  EF71              mov.l   r7, r1
  FFF66D86  3F6905            rtsd    #14h, r6-r9
