; ============================================================================
; Function: sub_FFF55E94
; Address:  0xFFF55E94 - 0xFFF55F00 (size=108 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF55FED (sub_FFF560FE) [Code_Near_Call]
;   <- 0xFFF56127 (sub_FFF56285) [Code_Near_Call]
;   <- 0xFFF562A9 (sub_FFF56295) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
; ============================================================================

sub_FFF55E94:
  ; XREF IN: 0xFFF55FED(Code_Near_Call), 0xFFF56127(Code_Near_Call), 0xFFF562A9(Code_Near_Call)
  FFF55E94  6E67              pushm   r6-r7
  FFF55E96  5825              movu.b  [r2], r5
  FFF55E98  EF16              mov.l   r1, r6
  FFF55E9A  6607              mov.l   #0, r7
  FFF55E9C  6105              cmp     #0, r5
  FFF55E9E  2059              beq.b   loc_FFF55EF7  ; XREF OUT: 0xFFF55EF7:loc_FFF55EF7
  FFF55EA0  FB16D0            mov.l   #-30h, r1
  FFF55EA3  FF2351            add     r5, r1, r3
  FFF55EA6  B02D              movu.b  1[r2], r5
  FFF55EA8  B0A4              movu.b  2[r2], r4
  FFF55EAA  4B15              add     r1, r5
  FFF55EAC  7613E803          mul     #3E8h, r3
  FFF55EB0  751564            mul     #64h, r5 ; 'd'
  FFF55EB3  4B14              add     r1, r4
  FFF55EB5  4B53              add     r5, r3
  FFF55EB7  63A4              mul     #0Ah, r4
  FFF55EB9  4B43              add     r4, r3
  FFF55EBB  B0AC              movu.b  3[r2], r4
  FFF55EBD  4B14              add     r1, r4
  FFF55EBF  4B34              add     r3, r4
  FFF55EC1  5F45              movu.w  r4, r5
  FFF55EC3  75153C            mul     #3Ch, r5 ; '<'
  FFF55EC6  FD78958813        divu    #1388h, r5
  FFF55ECB  5B55              movu.b  r5, r5
  FFF55ECD  FD8151            shlr    #1, r5, r1
  FFF55ED0  6415              and     #1, r5
  FFF55ED2  4B51              add     r5, r1
  FFF55ED4  5B11              movu.b  r1, r1
  FFF55ED6  75513B            cmp     #3Bh, r1 ; ';'
  FFF55ED9  2B0A              ble.b   loc_FFF55EE3  ; XREF OUT: 0xFFF55EE3:loc_FFF55EE3
  FFF55EDB  F8693030          mov.w   #3030h, [r6]
  FFF55EDF  6617              mov.l   #1, r7
  FFF55EE1  2E1A              bra.b   loc_FFF55EFB  ; XREF OUT: 0xFFF55EFB:loc_FFF55EFB
loc_FFF55EE3:
  ; XREF IN: 0xFFF55ED9(Code_Near_Jump)
  FFF55EE3  05E64AFC          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF55EE7  FD8415            shlr    #4, r1, r5
  FFF55EEA  715530            add     #30h, r5, r5 ; '0'
  FFF55EED  64F1              and     #0Fh, r1
  FFF55EEF  C365              mov.b   r5, [r6]
  FFF55EF1  711530            add     #30h, r1, r5 ; '0'
  FFF55EF4  806D              mov.b   r5, 1[r6]
  FFF55EF6  0D                bra.s   loc_FFF55EFB  ; XREF OUT: 0xFFF55EFB:loc_FFF55EFB
loc_FFF55EF7:
  ; XREF IN: 0xFFF55E9E(Code_Near_Jump)
  FFF55EF7  F8693030          mov.w   #3030h, [r6]
loc_FFF55EFB:
  ; XREF IN: 0xFFF55EE1(Code_Near_Jump), 0xFFF55EF6(Code_Near_Jump)
  FFF55EFB  EF71              mov.l   r7, r1
  FFF55EFD  3F6702            rtsd    #8, r6-r7
