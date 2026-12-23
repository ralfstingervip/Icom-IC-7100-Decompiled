; ============================================================================
; Function: sub_FFF59B9F
; Address:  0xFFF59B9F - 0xFFF59C15 (size=118 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF59F22 (sub_FFF59EF6) [Code_Near_Call]
;   <- 0xFFF5A307 (sub_FFF5A21E) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF57B0A (sub_FFF57B0A) [Code_Near_Call]
;   -> 0xFFF59D35 (sub_FFF59D35) [Code_Near_Call]
;   -> 0xFFF5A149 (sub_FFF5A149) [Code_Near_Call]
; ============================================================================

sub_FFF59B9F:
  ; XREF IN: 0xFFF59F22(Code_Near_Call), 0xFFF5A307(Code_Near_Call)
  FFF59B9F  6E67              pushm   r6-r7
  FFF59BA1  6080              sub     #8, sp
  FFF59BA3  5B17              movu.b  r1, r7
  FFF59BA5  6377              mul     #7, r7
  FFF59BA7  FB123BF70000      mov.l   #byte_F73B, r1  ; XREF OUT: 0x0000F73B:byte_F73B
  FFF59BAD  EF26              mov.l   r2, r6
  FFF59BAF  4B71              add     r7, r1
  FFF59BB1  0559DFFF          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF59BB5  71621C            add     #1Ch, r6, r2
  FFF59BB8  FB1299F80000      mov.l   #byte_F899, r1  ; XREF OUT: 0x0000F899:byte_F899
  FFF59BBE  054CDFFF          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF59BC2  FB120CD00000      mov.l   #byte_D00C, r1  ; XREF OUT: 0x0000D00C:byte_D00C
  FFF59BC8  6613              mov.l   #1, r3
  FFF59BCA  754232            mov.l   #32h, r2 ; '2'
  FFF59BCD  396801            bsr.w   sub_FFF59D35  ; XREF OUT: 0xFFF59D35:sub_FFF59D35
  FFF59BD0  711200            add     #0, r1, r2
  FFF59BD3  210C              bne.b   loc_FFF59BDF  ; XREF OUT: 0xFFF59BDF:loc_FFF59BDF
  FFF59BD5  EF01              mov.l   sp, r1
  FFF59BD7  6683              mov.l   #8, r3
  FFF59BD9  754220            mov.l   #20h, r2 ; ' '
  FFF59BDC  7F88              sstr.b
  FFF59BDE  0A                bra.s   loc_FFF59BE8  ; XREF OUT: 0xFFF59BE8:loc_FFF59BE8
loc_FFF59BDF:
  ; XREF IN: 0xFFF59BD3(Code_Near_Jump)
  FFF59BDF  EF01              mov.l   sp, r1
  FFF59BE1  6674              mov.l   #7, r4
  FFF59BE3  6643              mov.l   #4, r3
  FFF59BE5  396405            bsr.w   sub_FFF5A149  ; XREF OUT: 0xFFF5A149:sub_FFF5A149
loc_FFF59BE8:
  ; XREF IN: 0xFFF59BDE(Code_Near_Jump)
  FFF59BE8  EF02              mov.l   sp, r2
  FFF59BEA  FB12A0F80000      mov.l   #byte_F8A0, r1  ; XREF OUT: 0x0000F8A0:byte_F8A0
  FFF59BF0  051ADFFF          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF59BF4  FB12A7F80000      mov.l   #byte_F8A7, r1  ; XREF OUT: 0x0000F8A7:byte_F8A7
  FFF59BFA  71620C            add     #0Ch, r6, r2
  FFF59BFD  4B71              add     r7, r1
  FFF59BFF  050BDFFF          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF59C03  FB1205FA0000      mov.l   #byte_FA05, r1  ; XREF OUT: 0x0000FA05:byte_FA05
  FFF59C09  716214            add     #14h, r6, r2
  FFF59C0C  4B71              add     r7, r1
  FFF59C0E  05FCDEFF          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF59C12  3F6704            rtsd    #10h, r6-r7
