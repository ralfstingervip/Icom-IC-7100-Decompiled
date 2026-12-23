; ============================================================================
; Function: sub_FFF31A79
; Address:  0xFFF31A79 - 0xFFF31B04 (size=139 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF31B15 (sub_FFF31B15) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF2F9C5 (sub_FFF2F9C5) [Code_Near_Call]
;   -> 0xFFF2FA3C (sub_FFF2FA3C) [Code_Near_Call]
;   -> 0xFFF2FE66 (sub_FFF2FE66) [Code_Near_Call]
; ============================================================================

sub_FFF31A79:
  ; XREF IN: 0xFFF31B15(Code_Near_Call)
  FFF31A79  6E68              pushm   r6-r8
  FFF31A7B  6080              sub     #8, sp
  FFF31A7D  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF31A83  B94D              movu.w  0Ah[r4], r5
  FFF31A85  FB627CAF0000      mov.l   #byte_AF7C, r6  ; XREF OUT: 0x0000AF7C:byte_AF7C
  FFF31A8B  7555AA            cmp     #-56h, r5
  FFF31A8E  1F                bne.s   loc_FFF31A95  ; XREF OUT: 0xFFF31A95:loc_FFF31A95
  FFF31A8F  FB627BD10000      mov.l   #byte_D17B, r6  ; XREF OUT: 0x0000D17B:byte_D17B
loc_FFF31A95:
  ; XREF IN: 0xFFF31A8E(Code_Near_Jump)
  FFF31A95  FB72A5090000      mov.l   #byte_9A5, r7  ; XREF OUT: 0x000009A5:byte_9A5
  FFF31A9B  EF71              mov.l   r7, r1
  FFF31A9D  75432C            mov.l   #2Ch, r3 ; ','
  FFF31AA0  754220            mov.l   #20h, r2 ; ' '
  FFF31AA3  7F88              sstr.b
  FFF31AA5  FB824DC30000      mov.l   #byte_C34D, r8  ; XREF OUT: 0x0000C34D:byte_C34D
  FFF31AAB  5883              movu.b  [r8], r3
  FFF31AAD  F87404            mov.b   #4, [r7]
  FFF31AB0  EF62              mov.l   r6, r2
  FFF31AB2  717101            add     #1, r7, r1
  FFF31AB5  3910DF            bsr.w   sub_FFF2F9C5  ; XREF OUT: 0xFFF2F9C5:sub_FFF2F9C5
  FFF31AB8  5883              movu.b  [r8], r3
  FFF31ABA  716204            add     #4, r6, r2
  FFF31ABD  71710B            add     #0Bh, r7, r1
  FFF31AC0  397CDF            bsr.w   sub_FFF2FA3C  ; XREF OUT: 0xFFF2FA3C:sub_FFF2FA3C
  FFF31AC3  A8E2              mov.l   8[r6], r2
  FFF31AC5  598301            movu.b  1[r8], r3
  FFF31AC8  EF01              mov.l   sp, r1
  FFF31ACA  6614              mov.l   #1, r4
  FFF31ACC  399AE3            bsr.w   sub_FFF2FE66  ; XREF OUT: 0xFFF2FE66:sub_FFF2FE66
  FFF31ACF  A8E5              mov.l   8[r6], r5
  FFF31AD1  6105              cmp     #0, r5
  FFF31AD3  290A              blt.b   loc_FFF31ADD  ; XREF OUT: 0xFFF31ADD:loc_FFF31ADD
  FFF31AD5  7405FFFFFF7F      cmp     #7FFFFFFFh, r5
  FFF31ADB  2111              bne.b   loc_FFF31AEC  ; XREF OUT: 0xFFF31AEC:loc_FFF31AEC
loc_FFF31ADD:
  ; XREF IN: 0xFFF31AD3(Code_Near_Jump)
  FFF31ADD  FB12D1090000      mov.l   #byte_9D1, r1  ; XREF OUT: 0x000009D1:byte_9D1
  FFF31AE3  EF02              mov.l   sp, r2
  FFF31AE5  6683              mov.l   #8, r3
  FFF31AE7  7F8F              smovf
  FFF31AE9  3F6805            rtsd    #14h, r6-r8
loc_FFF31AEC:
  ; XREF IN: 0xFFF31ADB(Code_Near_Jump)
  FFF31AEC  FB12D2090000      mov.l   #byte_9D2, r1  ; XREF OUT: 0x000009D2:byte_9D2
  FFF31AF2  EF02              mov.l   sp, r2
  FFF31AF4  6673              mov.l   #7, r3
  FFF31AF6  7F8F              smovf
  FFF31AF8  FB52D1090000      mov.l   #byte_9D1, r5  ; XREF OUT: 0x000009D1:byte_9D1
  FFF31AFE  F85404            mov.b   #4, [r5]
  FFF31B01  3F6805            rtsd    #14h, r6-r8
