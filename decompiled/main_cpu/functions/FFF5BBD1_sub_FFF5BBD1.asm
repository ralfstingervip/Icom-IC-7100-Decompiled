; ============================================================================
; Function: sub_FFF5BBD1
; Address:  0xFFF5BBD1 - 0xFFF5BC09 (size=56 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF30E77 (sub_FFF30DE9) [Code_Near_Call]
;   <- 0xFFF30EDE (sub_FFF30DE9) [Code_Near_Call]
;   <- 0xFFF30F22 (sub_FFF30F0D) [Code_Near_Call]
;   <- 0xFFF55E15 (sub_FFF55E08) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5C02F (sub_FFF5C02F) [Code_Near_Call]
; ============================================================================

sub_FFF5BBD1:
  ; XREF IN: 0xFFF30E77(Code_Near_Call), 0xFFF30EDE(Code_Near_Call), 0xFFF30F22(Code_Near_Call), 0xFFF55E15(Code_Near_Call)
  FFF5BBD1  6E67              pushm   r6-r7
  FFF5BBD3  5B26              movu.b  r2, r6
  FFF5BBD5  EF17              mov.l   r1, r7
  FFF5BBD7  75561B            cmp     #1Bh, r6
  FFF5BBDA  222C              bgeu.b  loc_FFF5BC06  ; XREF OUT: 0xFFF5BC06:loc_FFF5BC06
  FFF5BBDC  FB4260D10000      mov.l   #byte_D160, r4  ; XREF OUT: 0x0000D160:byte_D160
  FFF5BBE2  FEC645            movu.b  [r6, r4], r5
  FFF5BBE5  FB221EFF0000      mov.l   #byte_FF1E, r2  ; XREF OUT: 0x0000FF1E:byte_FF1E
  FFF5BBEB  45250D            cmp     0Dh[r2], r5
  FFF5BBEE  2818              bge.b   loc_FFF5BC06  ; XREF OUT: 0xFFF5BC06:loc_FFF5BC06
  FFF5BBF0  5B33              movu.b  r3, r3
  FFF5BBF2  FB42FCD00000      mov.l   #byte_D0FC, r4  ; XREF OUT: 0x0000D0FC:byte_D0FC
  FFF5BBF8  4B35              add     r3, r5
  FFF5BBFA  FEC542            movu.b  [r5, r4], r2
  FFF5BBFD  EF71              mov.l   r7, r1
  FFF5BBFF  6603              mov.l   #0, r3
  FFF5BC01  392E04            bsr.w   sub_FFF5C02F  ; XREF OUT: 0xFFF5C02F:sub_FFF5C02F
  FFF5BC04  87F6              mov.b   r6, 1Eh[r7]
loc_FFF5BC06:
  ; XREF IN: 0xFFF5BBDA(Code_Near_Jump), 0xFFF5BBEE(Code_Near_Jump)
  FFF5BC06  3F6702            rtsd    #8, r6-r7
