; ============================================================================
; Function: sub_FFF4D9CC
; Address:  0xFFF4D9CC - 0xFFF4DA2B (size=95 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4D932 (sub_FFF4D907) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF57451 (sub_FFF57451) [Code_Near_Call]
;   -> 0xFFF5AE91 (sub_FFF5AE91) [Code_Near_Call]
;   -> 0xFFF573DD (sub_FFF573DD) [Code_Near_Call]
;   -> 0xFFF1AD3A (sub_FFF1AD3A) [Code_Near_Call]
;   -> 0xFFF570FC (sub_FFF570FC) [Code_Near_Call]
;   -> 0xFFF5745D (sub_FFF5745D) [Code_Near_Call]
;   -> 0xFFF4D28F (sub_FFF4D28F) [Code_Near_Call]
; ============================================================================

sub_FFF4D9CC:
  ; XREF IN: 0xFFF4D932(Code_Near_Call)
  FFF4D9CC  6E6A              pushm   r6-r10
  FFF4D9CE  6080              sub     #8, sp
  FFF4D9D0  660A              mov.l   #0, r10
  FFF4D9D2  C30A              mov.b   r10, 8+var_8[sp]
  FFF4D9D4  5B19              movu.b  r1, r9
  FFF4D9D6  EF27              mov.l   r2, r7
  FFF4D9D8  05799A00          bsr.a   sub_FFF57451  ; XREF OUT: 0xFFF57451:sub_FFF57451
  FFF4D9DC  8101              mov.b   r1, 8+var_4[sp]
  FFF4D9DE  C301              mov.b   r1, 8+var_8[sp]
  FFF4D9E0  EFA1              mov.l   r10, r1
  FFF4D9E2  05AFD400          bsr.a   sub_FFF5AE91  ; XREF OUT: 0xFFF5AE91:sub_FFF5AE91
  FFF4D9E6  711600            add     #0, r1, r6
  FFF4D9E9  203D              beq.b   loc_FFF4DA26  ; XREF OUT: 0xFFF4DA26:loc_FFF4DA26
  FFF4D9EB  05F29900          bsr.a   sub_FFF573DD  ; XREF OUT: 0xFFF573DD:sub_FFF573DD
  FFF4D9EF  EF18              mov.l   r1, r8
  FFF4D9F1  6016              sub     #1, r6
  FFF4D9F3  2E12              bra.b   loc_FFF4DA05  ; XREF OUT: 0xFFF4DA05:loc_FFF4DA05
loc_FFF4D9F5:
  ; XREF IN: 0xFFF4DA09(Code_Near_Jump)
  FFF4D9F5  B101              movu.b  8+var_4[sp], r1
  FFF4D9F7  6602              mov.l   #0, r2
  FFF4D9F9  5B63              movu.b  r6, r3
  FFF4D9FB  EF94              mov.l   r9, r4
  FFF4D9FD  053DD3FC          bsr.a   sub_FFF1AD3A  ; XREF OUT: 0xFFF1AD3A:sub_FFF1AD3A
  FFF4DA01  8101              mov.b   r1, 8+var_4[sp]
  FFF4DA03  6017              sub     #1, r7
loc_FFF4DA05:
  ; XREF IN: 0xFFF4D9F3(Code_Near_Jump)
  FFF4DA05  5B77              movu.b  r7, r7
  FFF4DA07  6107              cmp     #0, r7
  FFF4DA09  21EC              bne.b   loc_FFF4D9F5  ; XREF OUT: 0xFFF4D9F5:loc_FFF4D9F5
  FFF4DA0B  EF02              mov.l   sp, r2
  FFF4DA0D  710104            add     #8+var_4, sp, r1
  FFF4DA10  EF94              mov.l   r9, r4
  FFF4DA12  EF83              mov.l   r8, r3
  FFF4DA14  05E89600          bsr.a   sub_FFF570FC  ; XREF OUT: 0xFFF570FC:sub_FFF570FC
  FFF4DA18  B101              movu.b  8+var_4[sp], r1
  FFF4DA1A  4401              cmp     8+var_8[sp], r1
  FFF4DA1C  12                beq.s   loc_FFF4DA26  ; XREF OUT: 0xFFF4DA26:loc_FFF4DA26
  FFF4DA1D  05409A00          bsr.a   sub_FFF5745D  ; XREF OUT: 0xFFF5745D:sub_FFF5745D
  FFF4DA21  396EF8            bsr.w   sub_FFF4D28F  ; XREF OUT: 0xFFF4D28F:sub_FFF4D28F
  FFF4DA24  661A              mov.l   #1, r10
loc_FFF4DA26:
  ; XREF IN: 0xFFF4D9E9(Code_Near_Jump), 0xFFF4DA1C(Code_Near_Jump)
  FFF4DA26  EFA1              mov.l   r10, r1
  FFF4DA28  3F6A07            rtsd    #1Ch, r6-r10
