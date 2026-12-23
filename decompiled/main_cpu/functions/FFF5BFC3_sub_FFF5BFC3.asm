; ============================================================================
; Function: sub_FFF5BFC3
; Address:  0xFFF5BFC3 - 0xFFF5C02F (size=108 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5B9C9 (sub_FFF5B9B9) [Code_Near_Call]
;   <- 0xFFF5BA94 (sub_FFF5BA86) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
; ============================================================================

sub_FFF5BFC3:
  ; XREF IN: 0xFFF5B9C9(Code_Near_Call), 0xFFF5BA94(Code_Near_Call)
  FFF5BFC3  6E67              pushm   r6-r7
  FFF5BFC5  5825              movu.b  [r2], r5
  FFF5BFC7  EF16              mov.l   r1, r6
  FFF5BFC9  6607              mov.l   #0, r7
  FFF5BFCB  6105              cmp     #0, r5
  FFF5BFCD  2059              beq.b   loc_FFF5C026  ; XREF OUT: 0xFFF5C026:loc_FFF5C026
  FFF5BFCF  FB16D0            mov.l   #-30h, r1
  FFF5BFD2  FF2351            add     r5, r1, r3
  FFF5BFD5  B02D              movu.b  1[r2], r5
  FFF5BFD7  B0A4              movu.b  2[r2], r4
  FFF5BFD9  4B15              add     r1, r5
  FFF5BFDB  7613E803          mul     #3E8h, r3
  FFF5BFDF  751564            mul     #64h, r5 ; 'd'
  FFF5BFE2  4B14              add     r1, r4
  FFF5BFE4  4B53              add     r5, r3
  FFF5BFE6  63A4              mul     #0Ah, r4
  FFF5BFE8  4B43              add     r4, r3
  FFF5BFEA  B0AC              movu.b  3[r2], r4
  FFF5BFEC  4B14              add     r1, r4
  FFF5BFEE  4B34              add     r3, r4
  FFF5BFF0  5F45              movu.w  r4, r5
  FFF5BFF2  75153C            mul     #3Ch, r5 ; '<'
  FFF5BFF5  FD78958813        divu    #1388h, r5
  FFF5BFFA  5B55              movu.b  r5, r5
  FFF5BFFC  FD8151            shlr    #1, r5, r1
  FFF5BFFF  6415              and     #1, r5
  FFF5C001  4B51              add     r5, r1
  FFF5C003  5B11              movu.b  r1, r1
  FFF5C005  75513B            cmp     #3Bh, r1 ; ';'
  FFF5C008  2B0A              ble.b   loc_FFF5C012  ; XREF OUT: 0xFFF5C012:loc_FFF5C012
  FFF5C00A  F8693030          mov.w   #3030h, [r6]
  FFF5C00E  6617              mov.l   #1, r7
  FFF5C010  2E1A              bra.b   loc_FFF5C02A  ; XREF OUT: 0xFFF5C02A:loc_FFF5C02A
loc_FFF5C012:
  ; XREF IN: 0xFFF5C008(Code_Near_Jump)
  FFF5C012  05B7E9FB          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF5C016  FD8415            shlr    #4, r1, r5
  FFF5C019  715530            add     #30h, r5, r5 ; '0'
  FFF5C01C  64F1              and     #0Fh, r1
  FFF5C01E  C365              mov.b   r5, [r6]
  FFF5C020  711530            add     #30h, r1, r5 ; '0'
  FFF5C023  806D              mov.b   r5, 1[r6]
  FFF5C025  0D                bra.s   loc_FFF5C02A  ; XREF OUT: 0xFFF5C02A:loc_FFF5C02A
loc_FFF5C026:
  ; XREF IN: 0xFFF5BFCD(Code_Near_Jump)
  FFF5C026  F8693030          mov.w   #3030h, [r6]
loc_FFF5C02A:
  ; XREF IN: 0xFFF5C010(Code_Near_Jump), 0xFFF5C025(Code_Near_Jump)
  FFF5C02A  EF71              mov.l   r7, r1
  FFF5C02C  3F6702            rtsd    #8, r6-r7
