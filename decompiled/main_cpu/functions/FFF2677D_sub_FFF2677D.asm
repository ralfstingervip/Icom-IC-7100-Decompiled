; ============================================================================
; Function: sub_FFF2677D
; Address:  0xFFF2677D - 0xFFF26811 (size=148 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF27986 (sub_FFF27959) [Code_Near_Call]
;   <- 0xFFF2799C (sub_FFF27959) [Code_Near_Call]
;   <- 0xFFF27AD6 (sub_FFF27A65) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
;   -> 0xFFF2507E (sub_FFF2507E) [Code_Near_Call]
;   -> 0xFFF25044 (sub_FFF25044) [Code_Near_Call]
; ============================================================================

sub_FFF2677D:
  ; XREF IN: 0xFFF27986(Code_Near_Call), 0xFFF2799C(Code_Near_Call), 0xFFF27AD6(Code_Near_Call)
  FFF2677D  6E67              pushm   r6-r7
  FFF2677F  6040              sub     #4, sp
  FFF26781  5B33              movu.b  r3, r3
  FFF26783  EF27              mov.l   r2, r7
  FFF26785  EF16              mov.l   r1, r6
  FFF26787  6103              cmp     #0, r3
  FFF26789  201C              beq.b   loc_FFF267A5  ; XREF OUT: 0xFFF267A5:loc_FFF267A5
  FFF2678B  6106              cmp     #0, r6
  FFF2678D  2012              beq.b   loc_FFF2679F  ; XREF OUT: 0xFFF2679F:loc_FFF2679F
  FFF2678F  6106              cmp     #0, r6
  FFF26791  2808              bge.b   loc_FFF26799  ; XREF OUT: 0xFFF26799:loc_FFF26799
  FFF26793  75452D            mov.l   #2Dh, r5 ; '-'
  FFF26796  7E16              neg     r6
  FFF26798  0A                bra.s   loc_FFF267A2  ; XREF OUT: 0xFFF267A2:loc_FFF267A2
loc_FFF26799:
  ; XREF IN: 0xFFF26791(Code_Near_Jump)
  FFF26799  75452B            mov.l   #2Bh, r5 ; '+'
  FFF2679C  6123              cmp     #2, r3
  FFF2679E  14                beq.s   loc_FFF267A2  ; XREF OUT: 0xFFF267A2:loc_FFF267A2
loc_FFF2679F:
  ; XREF IN: 0xFFF2678D(Code_Near_Jump)
  FFF2679F  754520            mov.l   #20h, r5 ; ' '
loc_FFF267A2:
  ; XREF IN: 0xFFF26798(Code_Near_Jump), 0xFFF2679E(Code_Near_Jump)
  FFF267A2  FD2075            mov.b   r5, [r7+]
loc_FFF267A5:
  ; XREF IN: 0xFFF26789(Code_Near_Jump)
  FFF267A5  7606E803          cmp     #3E8h, r6
  FFF267A9  2823              bge.b   loc_FFF267CC  ; XREF OUT: 0xFFF267CC:loc_FFF267CC
  FFF267AB  EF01              mov.l   sp, r1
  FFF267AD  5F62              movu.w  r6, r2
  FFF267AF  053342FF          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF267B3  6040              sub     #4, sp
  FFF267B5  F8090601          mov.w   #106h, 8+var_8[sp]
  FFF267B9  710104            add     #8+var_4, sp, r1
  FFF267BC  6634              mov.l   #3, r4
  FFF267BE  6603              mov.l   #0, r3
  FFF267C0  EF72              mov.l   r7, r2
  FFF267C2  39BCE8            bsr.w   sub_FFF2507E  ; XREF OUT: 0xFFF2507E:sub_FFF2507E
  FFF267C5  6240              add     #4, sp
  FFF267C7  754520            mov.l   #20h, r5 ; ' '
  FFF267CA  2E42              bra.b   loc_FFF2680C  ; XREF OUT: 0xFFF2680C:loc_FFF2680C
loc_FFF267CC:
  ; XREF IN: 0xFFF267A9(Code_Near_Jump)
  FFF267CC  EF62              mov.l   r6, r2
  FFF267CE  FD749264          divu    #64h, r2 ; 'd'
  FFF267D2  EF01              mov.l   sp, r1
  FFF267D4  5F22              movu.w  r2, r2
  FFF267D6  050C42FF          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF267DA  6040              sub     #4, sp
  FFF267DC  76061027          cmp     #2710h, r6
  FFF267E0  2817              bge.b   loc_FFF267F7  ; XREF OUT: 0xFFF267F7:loc_FFF267F7
  FFF267E2  6614              mov.l   #1, r4
  FFF267E4  3C0206            mov.b   #6, 8+var_6[sp]
  FFF267E7  F8090101          mov.w   #101h, 8+var_8[sp]
  FFF267EB  710105            add     #8+var_3, sp, r1
  FFF267EE  EF43              mov.l   r4, r3
  FFF267F0  EF72              mov.l   r7, r2
  FFF267F2  3952E8            bsr.w   sub_FFF25044  ; XREF OUT: 0xFFF25044:sub_FFF25044
  FFF267F5  2E12              bra.b   loc_FFF26807  ; XREF OUT: 0xFFF26807:loc_FFF26807
loc_FFF267F7:
  ; XREF IN: 0xFFF267E0(Code_Near_Jump)
  FFF267F7  F8090601          mov.w   #106h, 8+var_8[sp]
  FFF267FB  710104            add     #8+var_4, sp, r1
  FFF267FE  6634              mov.l   #3, r4
  FFF26800  6613              mov.l   #1, r3
  FFF26802  EF72              mov.l   r7, r2
  FFF26804  397AE8            bsr.w   sub_FFF2507E  ; XREF OUT: 0xFFF2507E:sub_FFF2507E
loc_FFF26807:
  ; XREF IN: 0xFFF267F5(Code_Near_Jump)
  FFF26807  6240              add     #4, sp
  FFF26809  75456B            mov.l   #6Bh, r5 ; 'k'
loc_FFF2680C:
  ; XREF IN: 0xFFF267CA(Code_Near_Jump)
  FFF2680C  80FD              mov.b   r5, 3[r7]
  FFF2680E  3F6703            rtsd    #0Ch, r6-r7
