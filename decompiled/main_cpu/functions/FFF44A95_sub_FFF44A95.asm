; ============================================================================
; Function: sub_FFF44A95
; Address:  0xFFF44A95 - 0xFFF44B1E (size=137 bytes, chunks=1)
; ============================================================================

sub_FFF44A95:
  FFF44A95  6E6C              pushm   r6-r12
  FFF44A97  660B              mov.l   #0, r11
  FFF44A99  EF29              mov.l   r2, r9
  FFF44A9B  EFB2              mov.l   r11, r2
  FFF44A9D  EFB7              mov.l   r11, r7
  FFF44A9F  EFBA              mov.l   r11, r10
  FFF44AA1  EFBF              mov.l   r11, r15
  FFF44AA3  EFBC              mov.l   r11, r12
  FFF44AA5  EFB5              mov.l   r11, r5
  FFF44AA7  EF18              mov.l   r1, r8
  FFF44AA9  5B34              movu.b  r3, r4
loc_FFF44AAB:
  ; XREF IN: 0xFFF44B11(Code_Near_Jump), 0xFFF44B15(Code_Near_Jump)
  FFF44AAB  6606              mov.l   #0, r6
  FFF44AAD  474C              cmp     r4, r12
  FFF44AAF  14                beq.s   loc_FFF44AB3  ; XREF OUT: 0xFFF44AB3:loc_FFF44AB3
  FFF44AB0  FD3896            movu.b  [r9+], r6
loc_FFF44AB3:
  ; XREF IN: 0xFFF44AAF(Code_Near_Jump), 0xFFF44B17(Code_Near_Jump)
  FFF44AB3  FDC173            shll    #1, r7, r3
  FFF44AB6  6145              cmp     #4, r5
  FFF44AB8  2907              blt.b   loc_FFF44ABF  ; XREF OUT: 0xFFF44ABF:loc_FFF44ABF
  FFF44ABA  7173FC            add     #-4, r7, r3
  FFF44ABD  6C13              shll    #1, r3
loc_FFF44ABF:
  ; XREF IN: 0xFFF44AB8(Code_Near_Jump)
  FFF44ABF  EF61              mov.l   r6, r1
  FFF44AC1  6411              and     #1, r1
  FFF44AC3  FC3712            xor     r1, r2
  FFF44AC6  5BBB              movu.b  r11, r11
  FFF44AC8  5B22              movu.b  r2, r2
  FFF44ACA  EFB5              mov.l   r11, r5
  FFF44ACC  FC3725            xor     r2, r5
  FFF44ACF  5B33              movu.b  r3, r3
  FFF44AD1  FD6235            shll    r3, r5
  FFF44AD4  4B5F              add     r5, r15
  FFF44AD6  713501            add     #1, r3, r5
  FFF44AD9  6217              add     #1, r7
  FFF44ADB  FD6252            shll    r5, r2
  FFF44ADE  5B66              movu.b  r6, r6
  FFF44AE0  5B77              movu.b  r7, r7
  FFF44AE2  4B2F              add     r2, r15
  FFF44AE4  EFB2              mov.l   r11, r2
  FFF44AE6  EF1B              mov.l   r1, r11
  FFF44AE8  6816              shlr    #1, r6
  FFF44AEA  EF75              mov.l   r7, r5
  FFF44AEC  6147              cmp     #4, r7
  FFF44AEE  2010              beq.b   loc_FFF44AFE  ; XREF OUT: 0xFFF44AFE:loc_FFF44AFE
  FFF44AF0  6185              cmp     #8, r5
  FFF44AF2  200C              beq.b   loc_FFF44AFE  ; XREF OUT: 0xFFF44AFE:loc_FFF44AFE
  FFF44AF4  6125              cmp     #2, r5
  FFF44AF6  211D              bne.b   loc_FFF44B13  ; XREF OUT: 0xFFF44B13:loc_FFF44B13
  FFF44AF8  474C              cmp     r4, r12
  FFF44AFA  201F              beq.b   loc_FFF44B19  ; XREF OUT: 0xFFF44B19:loc_FFF44B19
  FFF44AFC  2E17              bra.b   loc_FFF44B13  ; XREF OUT: 0xFFF44B13:loc_FFF44B13
loc_FFF44AFE:
  ; XREF IN: 0xFFF44AEE(Code_Near_Jump), 0xFFF44AF2(Code_Near_Jump)
  FFF44AFE  FD208F            mov.b   r15, [r8+]
  FFF44B01  660F              mov.l   #0, r15
  FFF44B03  6185              cmp     #8, r5
  FFF44B05  210E              bne.b   loc_FFF44B13  ; XREF OUT: 0xFFF44B13:loc_FFF44B13
  FFF44B07  621A              add     #1, r10
  FFF44B09  6607              mov.l   #0, r7
  FFF44B0B  5FAA              movu.w  r10, r10
  FFF44B0D  EFAC              mov.l   r10, r12
  FFF44B0F  EF75              mov.l   r7, r5
  FFF44B11  2E9A              bra.b   loc_FFF44AAB  ; XREF OUT: 0xFFF44AAB:loc_FFF44AAB
loc_FFF44B13:
  ; XREF IN: 0xFFF44AF6(Code_Near_Jump), 0xFFF44AFC(Code_Near_Jump), 0xFFF44B05(Code_Near_Jump)
  FFF44B13  6105              cmp     #0, r5
  FFF44B15  2096              beq.b   loc_FFF44AAB  ; XREF OUT: 0xFFF44AAB:loc_FFF44AAB
  FFF44B17  2E9C              bra.b   loc_FFF44AB3  ; XREF OUT: 0xFFF44AB3:loc_FFF44AB3
loc_FFF44B19:
  ; XREF IN: 0xFFF44AFA(Code_Near_Jump)
  FFF44B19  C38F              mov.b   r15, [r8]
  FFF44B1B  3F6C07            rtsd    #1Ch, r6-r12
