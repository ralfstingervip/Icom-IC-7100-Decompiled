; ============================================================================
; Function: sub_FFF48A73
; Address:  0xFFF48A73 - 0xFFF48AE3 (size=112 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF48C4D (sub_FFF48C22) [Code_Near_Call]
;   <- 0xFFF48C97 (sub_FFF48C65) [Code_Near_Call]
;   <- 0xFFF48CBB (sub_FFF48C65) [Code_Near_Call]
;   <- 0xFFF48CDF (sub_FFF48C65) [Code_Near_Call]
;   <- 0xFFF48D0C (sub_FFF48C65) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4866B (sub_FFF4866B) [Code_Near_Call]
;   -> 0xFFF1AF11 (sub_FFF1AF11) [Code_Near_Call]
; ============================================================================

sub_FFF48A73:
  ; XREF IN: 0xFFF48C4D(Code_Near_Call), 0xFFF48C97(Code_Near_Call), 0xFFF48CBB(Code_Near_Call), 0xFFF48CDF(Code_Near_Call), 0xFFF48D0C(Code_Near_Call)
  FFF48A73  6E69              pushm   r6-r9
  FFF48A75  6080              sub     #8, sp
  FFF48A77  EF26              mov.l   r2, r6
  FFF48A79  EF19              mov.l   r1, r9
  FFF48A7B  EF38              mov.l   r3, r8
  FFF48A7D  EF01              mov.l   sp, r1
  FFF48A7F  6643              mov.l   #4, r3
  FFF48A81  754230            mov.l   #30h, r2 ; '0'
  FFF48A84  7F88              sstr.b
  FFF48A86  66D4              mov.l   #0Dh, r4
  FFF48A88  75432A            mov.l   #2Ah, r3 ; '*'
  FFF48A8B  75422C            mov.l   #2Ch, r2 ; ','
  FFF48A8E  EF61              mov.l   r6, r1
  FFF48A90  39DBFB            bsr.w   sub_FFF4866B  ; XREF OUT: 0xFFF4866B:sub_FFF4866B
  FFF48A93  EF17              mov.l   r1, r7
  FFF48A95  6131              cmp     #3, r1
  FFF48A97  2010              beq.b   loc_FFF48AA7  ; XREF OUT: 0xFFF48AA7:loc_FFF48AA7
  FFF48A99  6121              cmp     #2, r1
  FFF48A9B  2011              beq.b   loc_FFF48AAC  ; XREF OUT: 0xFFF48AAC:loc_FFF48AAC
  FFF48A9D  6111              cmp     #1, r1
  FFF48A9F  2012              beq.b   loc_FFF48AB1  ; XREF OUT: 0xFFF48AB1:loc_FFF48AB1
  FFF48AA1  6101              cmp     #0, r1
  FFF48AA3  2011              beq.b   loc_FFF48AB4  ; XREF OUT: 0xFFF48AB4:loc_FFF48AB4
  FFF48AA5  2E34              bra.b   loc_FFF48AD9  ; XREF OUT: 0xFFF48AD9:loc_FFF48AD9
loc_FFF48AA7:
  ; XREF IN: 0xFFF48A97(Code_Near_Jump)
  FFF48AA7  FD3865            movu.b  [r6+], r5
  FFF48AAA  800D              mov.b   r5, 8+var_7[sp]
loc_FFF48AAC:
  ; XREF IN: 0xFFF48A9B(Code_Near_Jump)
  FFF48AAC  FD3865            movu.b  [r6+], r5
  FFF48AAF  8085              mov.b   r5, 8+var_6[sp]
loc_FFF48AB1:
  ; XREF IN: 0xFFF48A9F(Code_Near_Jump)
  FFF48AB1  C46003            mov.b   [r6], 8+var_5[sp]
loc_FFF48AB4:
  ; XREF IN: 0xFFF48AA3(Code_Near_Jump)
  FFF48AB4  EF02              mov.l   sp, r2
  FFF48AB6  710104            add     #8+var_4, sp, r1
  FFF48AB9  6643              mov.l   #4, r3
  FFF48ABB  055624FD          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF48ABF  6101              cmp     #0, r1
  FFF48AC1  2118              bne.b   loc_FFF48AD9  ; XREF OUT: 0xFFF48AD9:loc_FFF48AD9
  FFF48AC3  B103              movu.b  8+var_4[sp], r3
  FFF48AC5  B10D              movu.b  8+var_3[sp], r5
  FFF48AC7  751364            mul     #64h, r3 ; 'd'
  FFF48ACA  4B35              add     r3, r5
  FFF48ACC  D395              mov.w   r5, [r9]
  FFF48ACE  5F84              movu.w  r8, r4
  FFF48AD0  5F55              movu.w  r5, r5
  FFF48AD2  717101            add     #1, r7, r1
  FFF48AD5  4754              cmp     r5, r4
  FFF48AD7  2807              bge.b   loc_FFF48ADE  ; XREF OUT: 0xFFF48ADE:loc_FFF48ADE
loc_FFF48AD9:
  ; XREF IN: 0xFFF48AA5(Code_Near_Jump), 0xFFF48AC1(Code_Near_Jump)
  FFF48AD9  FB1EFFFF00        mov.l   #byte_FFFF, r1  ; XREF OUT: 0x0000FFFF:byte_FFFF
loc_FFF48ADE:
  ; XREF IN: 0xFFF48AD7(Code_Near_Jump)
  FFF48ADE  5F11              movu.w  r1, r1
  FFF48AE0  3F6906            rtsd    #18h, r6-r9
