; ============================================================================
; Function: sub_FFF66AF0
; Address:  0xFFF66AF0 - 0xFFF66C85 (size=405 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF66CD6 (sub_FFF66CAF) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF65155 (sub_FFF65155) [Code_Near_Call]
;   -> 0xFFF68513 (sub_FFF68513) [Code_Near_Call]
;   -> 0xFFF669EB (sub_FFF669EB) [Code_Near_Call]
; ============================================================================

sub_FFF66AF0:
  ; XREF IN: 0xFFF66CD6(Code_Near_Call)
  FFF66AF0  6E69              pushm   r6-r9
  FFF66AF2  EF26              mov.l   r2, r6
  FFF66AF4  EF17              mov.l   r1, r7
  FFF66AF6  5B38              movu.b  r3, r8
  FFF66AF8  5B49              movu.b  r4, r9
  FFF66AFA  055BE6FF          bsr.a   sub_FFF65155  ; XREF OUT: 0xFFF65155:sub_FFF65155
  FFF66AFE  C361              mov.b   r1, [r6]
  FFF66B00  39131A            bsr.w   sub_FFF68513  ; XREF OUT: 0xFFF68513:sub_FFF68513
  FFF66B03  80E1              mov.b   r1, 2[r6]
  FFF66B05  FB52141C0100      mov.l   #byte_11C14, r5  ; XREF OUT: 0x00011C14:byte_11C14
  FFF66B0B  5862              movu.b  [r6], r2
  FFF66B0D  5854              movu.b  [r5], r4
  FFF66B0F  4724              cmp     r2, r4
  FFF66B11  1E                bne.s   loc_FFF66B17  ; XREF OUT: 0xFFF66B17:loc_FFF66B17
  FFF66B12  7554FF            cmp     #-1, r4
  FFF66B15  213A              bne.b   loc_FFF66B4F  ; XREF OUT: 0xFFF66B4F:loc_FFF66B4F
loc_FFF66B17:
  ; XREF IN: 0xFFF66B11(Code_Near_Jump)
  FFF66B17  5B77              movu.b  r7, r7
  FFF66B19  6107              cmp     #0, r7
  FFF66B1B  1E                bne.s   loc_FFF66B21  ; XREF OUT: 0xFFF66B21:loc_FFF66B21
  FFF66B1C  7554FF            cmp     #-1, r4
  FFF66B1F  211A              bne.b   loc_FFF66B39  ; XREF OUT: 0xFFF66B39:loc_FFF66B39
loc_FFF66B21:
  ; XREF IN: 0xFFF66B1B(Code_Near_Jump)
  FFF66B21  6108              cmp     #0, r8
  FFF66B23  1E                bne.s   loc_FFF66B29  ; XREF OUT: 0xFFF66B29:loc_FFF66B29
  FFF66B24  7554FF            cmp     #-1, r4
  FFF66B27  2112              bne.b   loc_FFF66B39  ; XREF OUT: 0xFFF66B39:loc_FFF66B39
loc_FFF66B29:
  ; XREF IN: 0xFFF66B23(Code_Near_Jump)
  FFF66B29  FB32D01A0100      mov.l   #byte_11AD0, r3  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF66B2F  B03D              movu.b  1[r3], r5
  FFF66B31  6607              mov.l   #0, r7
  FFF66B33  6215              add     #1, r5
  FFF66B35  803D              mov.b   r5, 1[r3]
  FFF66B37  5862              movu.b  [r6], r2
loc_FFF66B39:
  ; XREF IN: 0xFFF66B1F(Code_Near_Jump), 0xFFF66B27(Code_Near_Jump)
  FFF66B39  6102              cmp     #0, r2
  FFF66B3B  2114              bne.b   loc_FFF66B4F  ; XREF OUT: 0xFFF66B4F:loc_FFF66B4F
  FFF66B3D  FB32F8360000      mov.l   #byte_36F8, r3  ; XREF OUT: 0x000036F8:byte_36F8
  FFF66B43  FB2213DA0000      mov.l   #byte_DA13, r2  ; XREF OUT: 0x0000DA13:byte_DA13
  FFF66B49  F83500            mov.w   #0, [r3]
  FFF66B4C  F824E6            mov.b   #-1Ah, [r2]
loc_FFF66B4F:
  ; XREF IN: 0xFFF66B15(Code_Near_Jump), 0xFFF66B3B(Code_Near_Jump)
  FFF66B4F  FB52151C0100      mov.l   #byte_11C15, r5  ; XREF OUT: 0x00011C15:byte_11C15
  FFF66B55  5854              movu.b  [r5], r4
  FFF66B57  4714              cmp     r1, r4
  FFF66B59  1E                bne.s   loc_FFF66B5F  ; XREF OUT: 0xFFF66B5F:loc_FFF66B5F
  FFF66B5A  7554FF            cmp     #-1, r4
  FFF66B5D  211A              bne.b   loc_FFF66B77  ; XREF OUT: 0xFFF66B77:loc_FFF66B77
loc_FFF66B5F:
  ; XREF IN: 0xFFF66B59(Code_Near_Jump)
  FFF66B5F  FB32F8360000      mov.l   #byte_36F8, r3  ; XREF OUT: 0x000036F8:byte_36F8
  FFF66B65  5C35              movu.w  [r3], r5
  FFF66B67  6105              cmp     #0, r5
  FFF66B69  210E              bne.b   loc_FFF66B77  ; XREF OUT: 0xFFF66B77:loc_FFF66B77
  FFF66B6B  6101              cmp     #0, r1
  FFF66B6D  12                beq.s   loc_FFF66B77  ; XREF OUT: 0xFFF66B77:loc_FFF66B77
  FFF66B6E  FB2213DA0000      mov.l   #byte_DA13, r2  ; XREF OUT: 0x0000DA13:byte_DA13
  FFF66B74  F824E6            mov.b   #-1Ah, [r2]
loc_FFF66B77:
  ; XREF IN: 0xFFF66B5D(Code_Near_Jump), 0xFFF66B69(Code_Near_Jump), 0xFFF66B6D(Code_Near_Jump)
  FFF66B77  5865              movu.b  [r6], r5
  FFF66B79  6105              cmp     #0, r5
  FFF66B7B  2013              beq.b   loc_FFF66B8E  ; XREF OUT: 0xFFF66B8E:loc_FFF66B8E
  FFF66B7D  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF66B83  F454              btst    #4, [r5].b
  FFF66B85  3AB500            beq.w   loc_FFF66C3A  ; XREF OUT: 0xFFF66C3A:loc_FFF66C3A
  FFF66B88  3C6101            mov.b   #1, 1[r6]
  FFF66B8B  38AF00            bra.w   loc_FFF66C3A  ; XREF OUT: 0xFFF66C3A:loc_FFF66C3A
loc_FFF66B8E:
  ; XREF IN: 0xFFF66B7B(Code_Near_Jump)
  FFF66B8E  80E9              mov.b   r1, 3[r6]
  FFF66B90  B0E5              movu.b  2[r6], r5
  FFF66B92  6105              cmp     #0, r5
  FFF66B94  200E              beq.b   loc_FFF66BA2  ; XREF OUT: 0xFFF66BA2:loc_FFF66BA2
  FFF66B96  FB32F8360000      mov.l   #byte_36F8, r3  ; XREF OUT: 0x000036F8:byte_36F8
  FFF66B9C  F839F401          mov.w   #1F4h, [r3]
  FFF66BA0  2E40              bra.b   loc_FFF66BE0  ; XREF OUT: 0xFFF66BE0:loc_FFF66BE0
loc_FFF66BA2:
  ; XREF IN: 0xFFF66B94(Code_Near_Jump)
  FFF66BA2  6109              cmp     #0, r9
  FFF66BA4  2033              beq.b   loc_FFF66BD7  ; XREF OUT: 0xFFF66BD7:loc_FFF66BD7
  FFF66BA6  6108              cmp     #0, r8
  FFF66BA8  202F              beq.b   loc_FFF66BD7  ; XREF OUT: 0xFFF66BD7:loc_FFF66BD7
  FFF66BAA  FB2213DA0000      mov.l   #byte_DA13, r2  ; XREF OUT: 0x0000DA13:byte_DA13
  FFF66BB0  5825              movu.b  [r2], r5
  FFF66BB2  6105              cmp     #0, r5
  FFF66BB4  2023              beq.b   loc_FFF66BD7  ; XREF OUT: 0xFFF66BD7:loc_FFF66BD7
  FFF66BB6  5B77              movu.b  r7, r7
  FFF66BB8  6107              cmp     #0, r7
  FFF66BBA  2010              beq.b   loc_FFF66BCA  ; XREF OUT: 0xFFF66BCA:loc_FFF66BCA
  FFF66BBC  FB32D01A0100      mov.l   #byte_11AD0, r3  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF66BC2  B03D              movu.b  1[r3], r5
  FFF66BC4  6607              mov.l   #0, r7
  FFF66BC6  6215              add     #1, r5
  FFF66BC8  803D              mov.b   r5, 1[r3]
loc_FFF66BCA:
  ; XREF IN: 0xFFF66BBA(Code_Near_Jump)
  FFF66BCA  6605              mov.l   #0, r5
  FFF66BCC  FB32F8360000      mov.l   #byte_36F8, r3  ; XREF OUT: 0x000036F8:byte_36F8
  FFF66BD2  C325              mov.b   r5, [r2]
  FFF66BD4  D335              mov.w   r5, [r3]
  FFF66BD6  0A                bra.s   loc_FFF66BE0  ; XREF OUT: 0xFFF66BE0:loc_FFF66BE0
loc_FFF66BD7:
  ; XREF IN: 0xFFF66BA4(Code_Near_Jump), 0xFFF66BA8(Code_Near_Jump), 0xFFF66BB4(Code_Near_Jump)
  FFF66BD7  FB2213DA0000      mov.l   #byte_DA13, r2  ; XREF OUT: 0x0000DA13:byte_DA13
  FFF66BDD  F82400            mov.b   #0, [r2]
loc_FFF66BE0:
  ; XREF IN: 0xFFF66BA0(Code_Near_Jump), 0xFFF66BD6(Code_Near_Jump)
  FFF66BE0  6109              cmp     #0, r9
  FFF66BE2  210E              bne.b   loc_FFF66BF0  ; XREF OUT: 0xFFF66BF0:loc_FFF66BF0
  FFF66BE4  FB2213DA0000      mov.l   #byte_DA13, r2  ; XREF OUT: 0x0000DA13:byte_DA13
  FFF66BEA  F82400            mov.b   #0, [r2]
  FFF66BED  3C6301            mov.b   #1, 3[r6]
loc_FFF66BF0:
  ; XREF IN: 0xFFF66BE2(Code_Near_Jump)
  FFF66BF0  5B77              movu.b  r7, r7
  FFF66BF2  6107              cmp     #0, r7
  FFF66BF4  201C              beq.b   loc_FFF66C10  ; XREF OUT: 0xFFF66C10:loc_FFF66C10
  FFF66BF6  FB2213DA0000      mov.l   #byte_DA13, r2  ; XREF OUT: 0x0000DA13:byte_DA13
  FFF66BFC  5825              movu.b  [r2], r5
  FFF66BFE  6105              cmp     #0, r5
  FFF66C00  2110              bne.b   loc_FFF66C10  ; XREF OUT: 0xFFF66C10:loc_FFF66C10
  FFF66C02  FB32D01A0100      mov.l   #byte_11AD0, r3  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF66C08  B039              movu.b  1[r3], r1
  FFF66C0A  39E1FD            bsr.w   sub_FFF669EB  ; XREF OUT: 0xFFF669EB:sub_FFF669EB
  FFF66C0D  3C1201            mov.b   #1, 2[r1]
loc_FFF66C10:
  ; XREF IN: 0xFFF66BF4(Code_Near_Jump), 0xFFF66C00(Code_Near_Jump)
  FFF66C10  FB32F8360000      mov.l   #byte_36F8, r3  ; XREF OUT: 0x000036F8:byte_36F8
  FFF66C16  5C35              movu.w  [r3], r5
  FFF66C18  6105              cmp     #0, r5
  FFF66C1A  14                beq.s   loc_FFF66C1E  ; XREF OUT: 0xFFF66C1E:loc_FFF66C1E
  FFF66C1B  3C6301            mov.b   #1, 3[r6]
loc_FFF66C1E:
  ; XREF IN: 0xFFF66C1A(Code_Near_Jump)
  FFF66C1E  B0ED              movu.b  3[r6], r5
  FFF66C20  6105              cmp     #0, r5
  FFF66C22  2118              bne.b   loc_FFF66C3A  ; XREF OUT: 0xFFF66C3A:loc_FFF66C3A
  FFF66C24  6107              cmp     #0, r7
  FFF66C26  2014              beq.b   loc_FFF66C3A  ; XREF OUT: 0xFFF66C3A:loc_FFF66C3A
  FFF66C28  6108              cmp     #0, r8
  FFF66C2A  2010              beq.b   loc_FFF66C3A  ; XREF OUT: 0xFFF66C3A:loc_FFF66C3A
  FFF66C2C  FB32D01A0100      mov.l   #byte_11AD0, r3  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF66C32  B03D              movu.b  1[r3], r5
  FFF66C34  6607              mov.l   #0, r7
  FFF66C36  6215              add     #1, r5
  FFF66C38  803D              mov.b   r5, 1[r3]
loc_FFF66C3A:
  ; XREF IN: 0xFFF66B85(Code_Near_Jump), 0xFFF66B8B(Code_Near_Jump), 0xFFF66C22(Code_Near_Jump), 0xFFF66C26(Code_Near_Jump), 0xFFF66C2A(Code_Near_Jump)
  FFF66C3A  FB421D1C0100      mov.l   #byte_11C1D, r4  ; XREF OUT: 0x00011C1D:byte_11C1D
  FFF66C40  5845              movu.b  [r4], r5
  FFF66C42  6105              cmp     #0, r5
  FFF66C44  203C              beq.b   loc_FFF66C80  ; XREF OUT: 0xFFF66C80:loc_FFF66C80
  FFF66C46  6606              mov.l   #0, r6
  FFF66C48  6109              cmp     #0, r9
  FFF66C4A  2016              beq.b   loc_FFF66C60  ; XREF OUT: 0xFFF66C60:loc_FFF66C60
  FFF66C4C  6108              cmp     #0, r8
  FFF66C4E  2112              bne.b   loc_FFF66C60  ; XREF OUT: 0xFFF66C60:loc_FFF66C60
  FFF66C50  FB32D01A0100      mov.l   #byte_11AD0, r3  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF66C56  B039              movu.b  1[r3], r1
  FFF66C58  3993FD            bsr.w   sub_FFF669EB  ; XREF OUT: 0xFFF669EB:sub_FFF669EB
  FFF66C5B  6101              cmp     #0, r1
  FFF66C5D  13                beq.s   loc_FFF66C60  ; XREF OUT: 0xFFF66C60:loc_FFF66C60
  FFF66C5E  6616              mov.l   #1, r6
loc_FFF66C60:
  ; XREF IN: 0xFFF66C4A(Code_Near_Jump), 0xFFF66C4E(Code_Near_Jump), 0xFFF66C5D(Code_Near_Jump)
  FFF66C60  5B77              movu.b  r7, r7
  FFF66C62  6107              cmp     #0, r7
  FFF66C64  1D                bne.s   loc_FFF66C69  ; XREF OUT: 0xFFF66C69:loc_FFF66C69
  FFF66C65  6106              cmp     #0, r6
  FFF66C67  2010              beq.b   loc_FFF66C77  ; XREF OUT: 0xFFF66C77:loc_FFF66C77
loc_FFF66C69:
  ; XREF IN: 0xFFF66C64(Code_Near_Jump)
  FFF66C69  FB32D01A0100      mov.l   #byte_11AD0, r3  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF66C6F  B03D              movu.b  1[r3], r5
  FFF66C71  6607              mov.l   #0, r7
  FFF66C73  6215              add     #1, r5
  FFF66C75  803D              mov.b   r5, 1[r3]
loc_FFF66C77:
  ; XREF IN: 0xFFF66C67(Code_Near_Jump)
  FFF66C77  FB421D1C0100      mov.l   #byte_11C1D, r4  ; XREF OUT: 0x00011C1D:byte_11C1D
  FFF66C7D  F84400            mov.b   #0, [r4]
loc_FFF66C80:
  ; XREF IN: 0xFFF66C44(Code_Near_Jump)
  FFF66C80  5B71              movu.b  r7, r1
  FFF66C82  3F6904            rtsd    #10h, r6-r9
