; ============================================================================
; Function: sub_FFF04A69
; Address:  0xFFF04A69 - 0xFFF04AF0 (size=135 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0397F (sub_FFF047FC) [Code_Near_Call]
;   <- 0xFFF1B84E (sub_FFF1B771) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Call]
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
;   -> 0xFFF1AC14 (sub_FFF1AC14) [Code_Near_Call]
; ============================================================================

sub_FFF04A69:
  ; XREF IN: 0xFFF0397F(Code_Near_Call), 0xFFF1B84E(Code_Near_Call)
  FFF04A69  6E6A              pushm   r6-r10
  FFF04A6B  7100D8            add     #-28h, sp, sp
  FFF04A6E  5B11              movu.b  r1, r1
  FFF04A70  6609              mov.l   #0, r9
  FFF04A72  6101              cmp     #0, r1
  FFF04A74  201B              beq.b   loc_FFF04A8F  ; XREF OUT: 0xFFF04A8F:loc_FFF04A8F
  FFF04A76  6605              mov.l   #0, r5
  FFF04A78  735100FC01        add     #1FC00h, r5, r1
  FFF04A7D  FB2255D40000      mov.l   #byte_D455, r2  ; XREF OUT: 0x0000D455:byte_D455
  FFF04A83  4391              sub     r9, r1
  FFF04A85  7543F8            mov.l   #-8, r3
  FFF04A88  05C52A01          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
  FFF04A8C  3F6A0F            rtsd    #3Ch, r6-r10 ; '<'
loc_FFF04A8F:
  ; XREF IN: 0xFFF04A74(Code_Near_Jump)
  FFF04A8F  6608              mov.l   #0, r8
  FFF04A91  738700FC01        add     #1FC00h, r8, r7
  FFF04A96  FBA255D40000      mov.l   #byte_D455, r10  ; XREF OUT: 0x0000D455:byte_D455
loc_FFF04A9C:
  ; XREF IN: 0xFFF04AEB(Code_Near_Jump)
  FFF04A9C  7546F8            mov.l   #-8, r6
  FFF04A9F  FF24A8            add     r10, r8, r4
  FFF04AA2  4386              sub     r8, r6
  FFF04AA4  A20C              mov.l   r4, 28h+var_4[sp]
  FFF04AA6  A200              mov.l   sp, 28h+var_8[sp]
  FFF04AA8  755620            cmp     #20h, r6 ; ' '
  FFF04AAB  2505              bleu.b  loc_FFF04AB0  ; XREF OUT: 0xFFF04AB0:loc_FFF04AB0
  FFF04AAD  754620            mov.l   #20h, r6 ; ' '
loc_FFF04AB0:
  ; XREF IN: 0xFFF04AAB(Code_Near_Jump)
  FFF04AB0  FF0197            sub     r9, r7, r1
  FFF04AB3  43A4              sub     r10, r4
  FFF04AB5  4B41              add     r4, r1
  FFF04AB7  EF02              mov.l   sp, r2
  FFF04AB9  EF63              mov.l   r6, r3
  FFF04ABB  05F32A01          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF04ABF  EF63              mov.l   r6, r3
  FFF04AC1  710220            add     #28h+var_8, sp, r2
  FFF04AC4  710124            add     #28h+var_4, sp, r1
  FFF04AC7  054D6101          bsr.a   sub_FFF1AC14  ; XREF OUT: 0xFFF1AC14:sub_FFF1AC14
  FFF04ACB  4B68              add     r6, r8
  FFF04ACD  711300            add     #0, r1, r3
  FFF04AD0  2016              beq.b   loc_FFF04AE6  ; XREF OUT: 0xFFF04AE6:loc_FFF04AE6
  FFF04AD2  6605              mov.l   #0, r5
  FFF04AD4  AA0A              mov.l   28h+var_4[sp], r2
  FFF04AD6  735100FC01        add     #1FC00h, r5, r1
  FFF04ADB  4391              sub     r9, r1
  FFF04ADD  FF05A2            sub     r10, r2, r5
  FFF04AE0  4B51              add     r5, r1
  FFF04AE2  056B2A01          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
loc_FFF04AE6:
  ; XREF IN: 0xFFF04AD0(Code_Near_Jump)
  FFF04AE6  5F88              movu.w  r8, r8
  FFF04AE8  7558F8            cmp     #-8, r8
  FFF04AEB  23B1              bltu.b  loc_FFF04A9C  ; XREF OUT: 0xFFF04A9C:loc_FFF04A9C
  FFF04AED  3F6A0F            rtsd    #3Ch, r6-r10
