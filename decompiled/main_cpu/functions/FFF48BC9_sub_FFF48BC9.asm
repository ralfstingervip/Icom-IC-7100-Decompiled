; ============================================================================
; Function: sub_FFF48BC9
; Address:  0xFFF48BC9 - 0xFFF48C22 (size=89 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF48EB4 (sub_FFF48EA2) [Code_Near_Call]
;   <- 0xFFF48EF0 (sub_FFF48EDC) [Code_Near_Call]
;   <- 0xFFF48F75 (sub_FFF48F53) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF48AE3 (sub_FFF48AE3) [Code_Near_Call]
; ============================================================================

sub_FFF48BC9:
  ; XREF IN: 0xFFF48EB4(Code_Near_Call), 0xFFF48EF0(Code_Near_Call), 0xFFF48F75(Code_Near_Call)
  FFF48BC9  6E69              pushm   r6-r9
  FFF48BCB  60C0              sub     #0Ch, sp
  FFF48BCD  EF35              mov.l   r3, r5
  FFF48BCF  EF43              mov.l   r4, r3
  FFF48BD1  EF19              mov.l   r1, r9
  FFF48BD3  EF28              mov.l   r2, r8
  FFF48BD5  EF01              mov.l   sp, r1
  FFF48BD7  66A4              mov.l   #0Ah, r4
  FFF48BD9  EF52              mov.l   r5, r2
  FFF48BDB  5B33              movu.b  r3, r3
  FFF48BDD  590620            movu.b  0Ch+arg_0[sp], r6
  FFF48BE0  3903FF            bsr.w   sub_FFF48AE3  ; XREF OUT: 0xFFF48AE3:sub_FFF48AE3
  FFF48BE3  6607              mov.l   #0, r7
  FFF48BE5  7551FF            cmp     #-1, r1
  FFF48BE8  2037              beq.b   loc_FFF48C1F  ; XREF OUT: 0xFFF48C1F:loc_FFF48C1F
  FFF48BEA  6603              mov.l   #0, r3
  FFF48BEC  5B88              movu.b  r8, r8
  FFF48BEE  EF04              mov.l   sp, r4
  FFF48BF0  2E15              bra.b   loc_FFF48C05  ; XREF OUT: 0xFFF48C05:loc_FFF48C05
loc_FFF48BF2:
  ; XREF IN: 0xFFF48C07(Code_Near_Jump)
  FFF48BF2  4446              cmp     [r4], r6
  FFF48BF4  2015              beq.b   loc_FFF48C09  ; XREF OUT: 0xFFF48C09:loc_FFF48C09
  FFF48BF6  6217              add     #1, r7
  FFF48BF8  5B77              movu.b  r7, r7
  FFF48BFA  4787              cmp     r8, r7
  FFF48BFC  2B05              ble.b   loc_FFF48C01  ; XREF OUT: 0xFFF48C01:loc_FFF48C01
  FFF48BFE  EF87              mov.l   r8, r7
  FFF48C00  09                bra.s   loc_FFF48C09  ; XREF OUT: 0xFFF48C09:loc_FFF48C09
loc_FFF48C01:
  ; XREF IN: 0xFFF48BFC(Code_Near_Jump)
  FFF48C01  6213              add     #1, r3
  FFF48C03  6214              add     #1, r4
loc_FFF48C05:
  ; XREF IN: 0xFFF48BF0(Code_Near_Jump)
  FFF48C05  4713              cmp     r1, r3
  FFF48C07  29EB              blt.b   loc_FFF48BF2  ; XREF OUT: 0xFFF48BF2:loc_FFF48BF2
loc_FFF48C09:
  ; XREF IN: 0xFFF48BF4(Code_Near_Jump), 0xFFF48C00(Code_Near_Jump)
  FFF48C09  4378              sub     r7, r8
  FFF48C0B  5B86              movu.b  r8, r6
  FFF48C0D  EF63              mov.l   r6, r3
  FFF48C0F  EF91              mov.l   r9, r1
  FFF48C11  754230            mov.l   #30h, r2 ; '0'
  FFF48C14  7F88              sstr.b
  FFF48C16  FF2196            add     r9, r6, r1
  FFF48C19  EF02              mov.l   sp, r2
  FFF48C1B  5B73              movu.b  r7, r3
  FFF48C1D  7F8F              smovf
loc_FFF48C1F:
  ; XREF IN: 0xFFF48BE8(Code_Near_Jump)
  FFF48C1F  3F6907            rtsd    #1Ch, r6-r9
