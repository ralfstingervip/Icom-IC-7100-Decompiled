; ============================================================================
; Function: sub_FFF64ED7
; Address:  0xFFF64ED7 - 0xFFF64F4E (size=119 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF6D437 (sub_FFF6D3AB) [Code_Near_Call]
;   <- 0xFFF6E7A6 (sub_FFF6E71A) [Code_Near_Call]
;   <- 0xFFF6F893 (sub_FFF6F81B) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF665AA (sub_FFF665AA) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
; ============================================================================

sub_FFF64ED7:
  ; XREF IN: 0xFFF6D437(Code_Near_Call), 0xFFF6E7A6(Code_Near_Call), 0xFFF6F893(Code_Near_Call)
  FFF64ED7  6E67              pushm   r6-r7
  FFF64ED9  6080              sub     #8, sp
  FFF64EDB  EF16              mov.l   r1, r6
  FFF64EDD  EF01              mov.l   sp, r1
  FFF64EDF  EF27              mov.l   r2, r7
  FFF64EE1  05C91600          bsr.a   sub_FFF665AA  ; XREF OUT: 0xFFF665AA:sub_FFF665AA
  FFF64EE5  75455C            mov.l   #5Ch, r5 ; '\'
  FFF64EE8  FD2065            mov.b   r5, [r6+]
  FFF64EEB  754532            mov.l   #32h, r5 ; '2'
  FFF64EEE  FD2065            mov.b   r5, [r6+]
  FFF64EF1  754530            mov.l   #30h, r5 ; '0'
  FFF64EF4  FD2065            mov.b   r5, [r6+]
  FFF64EF7  EF02              mov.l   sp, r2
  FFF64EF9  6633              mov.l   #3, r3
  FFF64EFB  EF61              mov.l   r6, r1
  FFF64EFD  05D55DFB          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF64F01  6266              add     #6, r6
  FFF64F03  75455F            mov.l   #5Fh, r5 ; '_'
  FFF64F06  FD2065            mov.b   r5, [r6+]
  FFF64F09  710204            add     #8+var_4, sp, r2
  FFF64F0C  6633              mov.l   #3, r3
  FFF64F0E  EF61              mov.l   r6, r1
  FFF64F10  05C25DFB          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF64F14  3C6600            mov.b   #0, 6[r6]
  FFF64F17  5801              movu.b  8+var_8[sp], r1
  FFF64F19  053F5AFB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF64F1D  7211D007          add     #7D0h, r1, r1
  FFF64F21  90F9              mov.w   r1, 6[r7]
  FFF64F23  B009              movu.b  8+var_7[sp], r1
  FFF64F25  05335AFB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF64F29  8171              mov.b   r1, 4[r7]
  FFF64F2B  B081              movu.b  8+var_6[sp], r1
  FFF64F2D  052B5AFB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF64F31  80F9              mov.b   r1, 3[r7]
  FFF64F33  B101              movu.b  8+var_4[sp], r1
  FFF64F35  05235AFB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF64F39  80F1              mov.b   r1, 2[r7]
  FFF64F3B  B109              movu.b  8+var_3[sp], r1
  FFF64F3D  051B5AFB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF64F41  8079              mov.b   r1, 1[r7]
  FFF64F43  B181              movu.b  8+var_2[sp], r1
  FFF64F45  05135AFB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF64F49  C371              mov.b   r1, [r7]
  FFF64F4B  3F6704            rtsd    #10h, r6-r7
