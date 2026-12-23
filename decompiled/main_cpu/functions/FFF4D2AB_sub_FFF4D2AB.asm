; ============================================================================
; Function: sub_FFF4D2AB
; Address:  0xFFF4D2AB - 0xFFF4D2B3 (size=120 bytes, chunks=2)
; Callers (3):
;   <- 0xFFF53735 (sub_FFF53710) [Code_Near_Call]
;   <- 0xFFF538B0 (sub_FFF537EE) [Code_Near_Call]
;   <- 0xFFF53A9F (sub_FFF53A1D) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF57451 (sub_FFF57451) [Code_Near_Call]
;   -> 0xFFF5AE91 (sub_FFF5AE91) [Code_Near_Call]
;   -> 0xFFF573DD (sub_FFF573DD) [Code_Near_Call]
;   -> 0xFFF570FC (sub_FFF570FC) [Code_Near_Call]
;   -> 0xFFF5745D (sub_FFF5745D) [Code_Near_Call]
;   -> 0xFFF57405 (sub_FFF57405) [Code_Near_Call]
;   -> 0xFFF57411 (sub_FFF57411) [Code_Near_Call]
;   -> 0xFFF57469 (sub_FFF57469) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF4D2AB..0xFFF4D2B3 ---
sub_FFF4D2AB:
  ; XREF IN: 0xFFF53735(Code_Near_Call), 0xFFF538B0(Code_Near_Call), 0xFFF53A9F(Code_Near_Call)
  FFF4D2AB  5B11              movu.b  r1, r1
  FFF4D2AD  5B22              movu.b  r2, r2
  FFF4D2AF  04C3A400          bra.a   loc_FFF57772  ; XREF OUT: 0xFFF57772:loc_FFF57772
; --- Chunk 0xFFF57772..0xFFF577E2 ---
loc_FFF57772:
  ; XREF IN: 0xFFF4D2AF(Code_Near_Jump)
  FFF57772  6E68              pushm   r6-r8
  FFF57774  6080              sub     #8, sp
  FFF57776  EF17              mov.l   r1, r7
  FFF57778  5B28              movu.b  r2, r8
  FFF5777A  39D7FC            bsr.w   sub_FFF57451  ; XREF OUT: 0xFFF57451:sub_FFF57451
  FFF5777D  8101              mov.b   r1, 14h+var_10[sp]
  FFF5777F  EF16              mov.l   r1, r6
  FFF57781  6601              mov.l   #0, r1
  FFF57783  050E3700          bsr.a   sub_FFF5AE91  ; XREF OUT: 0xFFF5AE91:sub_FFF5AE91
  FFF57787  4716              cmp     r1, r6
  FFF57789  2856              bge.b   loc_FFF577DF  ; XREF OUT: 0xFFF577DF:loc_FFF577DF
  FFF5778B  B101              movu.b  14h+var_10[sp], r1
  FFF5778D  5B77              movu.b  r7, r7
  FFF5778F  4717              cmp     r1, r7
  FFF57791  2131              bne.b   loc_FFF577C2  ; XREF OUT: 0xFFF577C2:loc_FFF577C2
  FFF57793  C70804            mov.b   r8, 14h+var_10[sp]
  FFF57796  C308              mov.b   r8, 14h+var_14[sp]
  FFF57798  3945FC            bsr.w   sub_FFF573DD  ; XREF OUT: 0xFFF573DD:sub_FFF573DD
  FFF5779B  EF13              mov.l   r1, r3
  FFF5779D  EF02              mov.l   sp, r2
  FFF5779F  710104            add     #14h+var_10, sp, r1
  FFF577A2  6614              mov.l   #1, r4
  FFF577A4  3958F9            bsr.w   sub_FFF570FC  ; XREF OUT: 0xFFF570FC:sub_FFF570FC
  FFF577A7  6111              cmp     #1, r1
  FFF577A9  18                bne.s   loc_FFF577B1  ; XREF OUT: 0xFFF577B1:loc_FFF577B1
  FFF577AA  B101              movu.b  14h+var_10[sp], r1
  FFF577AC  39B1FC            bsr.w   sub_FFF5745D  ; XREF OUT: 0xFFF5745D:sub_FFF5745D
  FFF577AF  2E0D              bra.b   loc_FFF577BC  ; XREF OUT: 0xFFF577BC:loc_FFF577BC
loc_FFF577B1:
  ; XREF IN: 0xFFF577A9(Code_Near_Jump)
  FFF577B1  3954FC            bsr.w   sub_FFF57405  ; XREF OUT: 0xFFF57405:sub_FFF57405
  FFF577B4  6121              cmp     #2, r1
  FFF577B6  1E                bne.s   loc_FFF577BC  ; XREF OUT: 0xFFF577BC:loc_FFF577BC
  FFF577B7  6601              mov.l   #0, r1
  FFF577B9  3958FC            bsr.w   sub_FFF57411  ; XREF OUT: 0xFFF57411:sub_FFF57411
loc_FFF577BC:
  ; XREF IN: 0xFFF577AF(Code_Near_Jump), 0xFFF577B6(Code_Near_Jump)
  FFF577BC  39ADFC            bsr.w   sub_FFF57469  ; XREF OUT: 0xFFF57469:sub_FFF57469
  FFF577BF  3F6805            rtsd    #14h, r6-r8
loc_FFF577C2:
  ; XREF IN: 0xFFF57791(Code_Near_Jump)
  FFF577C2  4771              cmp     r7, r1
  FFF577C4  280A              bge.b   loc_FFF577CE  ; XREF OUT: 0xFFF577CE:loc_FFF577CE
  FFF577C6  4718              cmp     r1, r8
  FFF577C8  2A06              bgt.b   loc_FFF577CE  ; XREF OUT: 0xFFF577CE:loc_FFF577CE
  FFF577CA  6211              add     #1, r1
  FFF577CC  2E0C              bra.b   loc_FFF577D8  ; XREF OUT: 0xFFF577D8:loc_FFF577D8
loc_FFF577CE:
  ; XREF IN: 0xFFF577C4(Code_Near_Jump), 0xFFF577C8(Code_Near_Jump)
  FFF577CE  4717              cmp     r1, r7
  FFF577D0  280F              bge.b   loc_FFF577DF  ; XREF OUT: 0xFFF577DF:loc_FFF577DF
  FFF577D2  4781              cmp     r8, r1
  FFF577D4  2A0B              bgt.b   loc_FFF577DF  ; XREF OUT: 0xFFF577DF:loc_FFF577DF
  FFF577D6  6011              sub     #1, r1
loc_FFF577D8:
  ; XREF IN: 0xFFF577CC(Code_Near_Jump)
  FFF577D8  8101              mov.b   r1, 14h+var_10[sp]
  FFF577DA  5B11              movu.b  r1, r1
  FFF577DC  3981FC            bsr.w   sub_FFF5745D  ; XREF OUT: 0xFFF5745D:sub_FFF5745D
loc_FFF577DF:
  ; XREF IN: 0xFFF57789(Code_Near_Jump), 0xFFF577D0(Code_Near_Jump), 0xFFF577D4(Code_Near_Jump)
  FFF577DF  3F6805            rtsd    #14h, r6-r8
