; ============================================================================
; Function: sub_FFF5C13E
; Address:  0xFFF5C13E - 0xFFF5C180 (size=66 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF5BE1D (sub_FFF5BCDC) [Code_Near_Call]
;   <- 0xFFF5C518 (sub_FFF5C4C1) [Code_Near_Call]
;   <- 0xFFF5C5B5 (sub_FFF5C4C1) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF57BD6 (sub_FFF57BD6) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Jump]
; ============================================================================

sub_FFF5C13E:
  ; XREF IN: 0xFFF5BE1D(Code_Near_Call), 0xFFF5C518(Code_Near_Call), 0xFFF5C5B5(Code_Near_Call)
  FFF5C13E  7EA6              push.l  r6
  FFF5C140  5B16              movu.b  r1, r6
  FFF5C142  05B59BFD          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF5C146  EF65              mov.l   r6, r5
  FFF5C148  FB429AFC0000      mov.l   #byte_FC9A, r4  ; XREF OUT: 0x0000FC9A:byte_FC9A
  FFF5C14E  6365              mul     #6, r5
  FFF5C150  4B54              add     r5, r4
  FFF5C152  B205              movu.b  arg_0[sp], r5
  FFF5C154  B38B              movu.b  arg_7[sp], r3
  FFF5C156  C345              mov.b   r5, [r4]
  FFF5C158  B20D              movu.b  arg_1[sp], r5
  FFF5C15A  EF62              mov.l   r6, r2
  FFF5C15C  804D              mov.b   r5, 1[r4]
  FFF5C15E  B285              movu.b  arg_2[sp], r5
  FFF5C160  FB12F2FE0000      mov.l   #byte_FEF2, r1  ; XREF OUT: 0x0000FEF2:byte_FEF2
  FFF5C166  80C5              mov.b   r5, 2[r4]
  FFF5C168  B305              movu.b  arg_4[sp], r5
  FFF5C16A  80CD              mov.b   r5, 3[r4]
  FFF5C16C  B30D              movu.b  arg_5[sp], r5
  FFF5C16E  8145              mov.b   r5, 4[r4]
  FFF5C170  B385              movu.b  arg_6[sp], r5
  FFF5C172  814D              mov.b   r5, 5[r4]
  FFF5C174  B28C              movu.b  arg_3[sp], r4
  FFF5C176  0560BAFF          bsr.a   sub_FFF57BD6  ; XREF OUT: 0xFFF57BD6:sub_FFF57BD6
  FFF5C17A  7EB6              pop     r6
  FFF5C17C  04989BFD          bra.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
