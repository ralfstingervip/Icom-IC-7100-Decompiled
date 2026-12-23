; ============================================================================
; Function: sub_FFF15F59
; Address:  0xFFF15F59 - 0xFFF15FD6 (size=125 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF15C23 (sub_FFF15BE8) [Code_Near_Call]
;   <- 0xFFF15D1E (sub_FFF15C65) [Code_Near_Call]
;   <- 0xFFF160DF (sub_FFF160AD) [Code_Near_Call]
;   <- 0xFFF16103 (sub_FFF160AD) [Code_Near_Call]
;   <- 0xFFF164A6 (sub_FFF1647D) [Code_Near_Call]
;   <- 0xFFF16709 (sub_FFF166C2) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1B3E2 (sub_FFF1B3E2) [Code_Near_Call]
; ============================================================================

sub_FFF15F59:
  ; XREF IN: 0xFFF15C23(Code_Near_Call), 0xFFF15D1E(Code_Near_Call), 0xFFF160DF(Code_Near_Call), 0xFFF16103(Code_Near_Call), 0xFFF164A6(Code_Near_Call), 0xFFF16709(Code_Near_Call)
  FFF15F59  6E69              pushm   r6-r9
  FFF15F5B  FBF2E0050000      mov.l   #byte_5E0, r15  ; XREF OUT: 0x000005E0:byte_5E0
  FFF15F61  ECF6              mov.l   [r15], r6
  FFF15F63  EF18              mov.l   r1, r8
  FFF15F65  49F604            add     4[r15], r6
  FFF15F68  EF29              mov.l   r2, r9
  FFF15F6A  05785400          bsr.a   sub_FFF1B3E2  ; XREF OUT: 0xFFF1B3E2:sub_FFF1B3E2
  FFF15F6E  6617              mov.l   #1, r7
  FFF15F70  FD3C65            movu.b  [-r6], r5
  FFF15F73  6101              cmp     #0, r1
  FFF15F75  1A                bne.s   loc_FFF15F7F  ; XREF OUT: 0xFFF15F7F:loc_FFF15F7F
  FFF15F76  755520            cmp     #20h, r5 ; ' '
  FFF15F79  2158              bne.b   loc_FFF15FD1  ; XREF OUT: 0xFFF15FD1:loc_FFF15FD1
  FFF15F7B  6612              mov.l   #1, r2
  FFF15F7D  2E13              bra.b   loc_FFF15F90  ; XREF OUT: 0xFFF15F90:loc_FFF15F90
loc_FFF15F7F:
  ; XREF IN: 0xFFF15F75(Code_Near_Jump)
  FFF15F7F  755520            cmp     #20h, r5 ; ' '
  FFF15F82  214F              bne.b   loc_FFF15FD1  ; XREF OUT: 0xFFF15FD1:loc_FFF15FD1
  FFF15F84  7165FF            add     #-1, r6, r5
  FFF15F87  5854              movu.b  [r5], r4
  FFF15F89  755420            cmp     #20h, r4 ; ' '
  FFF15F8C  2145              bne.b   loc_FFF15FD1  ; XREF OUT: 0xFFF15FD1:loc_FFF15FD1
  FFF15F8E  6622              mov.l   #2, r2
loc_FFF15F90:
  ; XREF IN: 0xFFF15F7D(Code_Near_Jump)
  FFF15F90  6607              mov.l   #0, r7
  FFF15F92  2E2A              bra.b   loc_FFF15FBC  ; XREF OUT: 0xFFF15FBC:loc_FFF15FBC
loc_FFF15F94:
  ; XREF IN: 0xFFF15FC0(Code_Near_Jump)
  FFF15F94  FBF2E0050000      mov.l   #byte_5E0, r15  ; XREF OUT: 0x000005E0:byte_5E0
  FFF15F9A  59F304            movu.b  4[r15], r3
  FFF15F9D  ECF4              mov.l   [r15], r4
  FFF15F9F  FF2643            add     r4, r3, r6
  FFF15FA2  7134FF            add     #-1, r3, r4
  FFF15FA5  41F405            sub     5[r15], r4
  FFF15FA8  6016              sub     #1, r6
  FFF15FAA  0A                bra.s   loc_FFF15FB4  ; XREF OUT: 0xFFF15FB4:loc_FFF15FB4
loc_FFF15FAB:
  ; XREF IN: 0xFFF15FB8(Code_Near_Jump)
  FFF15FAB  7165FF            add     #-1, r6, r5
  FFF15FAE  C056              mov.b   [r5], [r6]
  FFF15FB0  6016              sub     #1, r6
  FFF15FB2  6014              sub     #1, r4
loc_FFF15FB4:
  ; XREF IN: 0xFFF15FAA(Code_Near_Jump)
  FFF15FB4  5B44              movu.b  r4, r4
  FFF15FB6  6104              cmp     #0, r4
  FFF15FB8  21F3              bne.b   loc_FFF15FAB  ; XREF OUT: 0xFFF15FAB:loc_FFF15FAB
  FFF15FBA  6012              sub     #1, r2
loc_FFF15FBC:
  ; XREF IN: 0xFFF15F92(Code_Near_Jump)
  FFF15FBC  5B22              movu.b  r2, r2
  FFF15FBE  6102              cmp     #0, r2
  FFF15FC0  21D4              bne.b   loc_FFF15F94  ; XREF OUT: 0xFFF15F94:loc_FFF15F94
  FFF15FC2  5B99              movu.b  r9, r9
  FFF15FC4  6613              mov.l   #1, r3
  FFF15FC6  6109              cmp     #0, r9
  FFF15FC8  13                beq.s   loc_FFF15FCB  ; XREF OUT: 0xFFF15FCB:loc_FFF15FCB
  FFF15FC9  6623              mov.l   #2, r3
loc_FFF15FCB:
  ; XREF IN: 0xFFF15FC8(Code_Near_Jump)
  FFF15FCB  EF82              mov.l   r8, r2
  FFF15FCD  EF61              mov.l   r6, r1
  FFF15FCF  7F8F              smovf
loc_FFF15FD1:
  ; XREF IN: 0xFFF15F79(Code_Near_Jump), 0xFFF15F82(Code_Near_Jump), 0xFFF15F8C(Code_Near_Jump)
  FFF15FD1  EF71              mov.l   r7, r1
  FFF15FD3  3F6904            rtsd    #10h, r6-r9
