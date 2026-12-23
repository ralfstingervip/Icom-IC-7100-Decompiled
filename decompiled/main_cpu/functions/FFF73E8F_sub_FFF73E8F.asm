; ============================================================================
; Function: sub_FFF73E8F
; Address:  0xFFF73E8F - 0xFFF73EED (size=94 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF73F24 (sub_FFF73EED) [Code_Near_Call]
;   <- 0xFFF73FBA (sub_FFF73FA3) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF72771 (sub_FFF72771) [Code_Near_Call]
;   -> 0xFFF720B5 (sub_FFF720B5) [Code_Near_Call]
; ============================================================================

sub_FFF73E8F:
  ; XREF IN: 0xFFF73F24(Code_Near_Call), 0xFFF73FBA(Code_Near_Call)
  FFF73E8F  6E68              pushm   r6-r8
  FFF73E91  6040              sub     #4, sp
  FFF73E93  AB1D              mov.l   34h[r1], r5
  FFF73E95  EF2F              mov.l   r2, r15
  FFF73E97  AFD2              mov.l   78h[r5], r2
  FFF73E99  EF38              mov.l   r3, r8
  FFF73E9B  ED2522            mov.l   88h[r2], r5
  FFF73E9E  EF17              mov.l   r1, r7
  FFF73EA0  6015              sub     #1, r5
  FFF73EA2  6604              mov.l   #0, r4
  FFF73EA4  FF465F            and     r5, r15, r6
  FFF73EA7  16                beq.s   loc_FFF73EAD  ; XREF OUT: 0xFFF73EAD:loc_FFF73EAD
  FFF73EA8  ED8402            mov.l   8[r8], r4
  FFF73EAB  4364              sub     r6, r4
loc_FFF73EAD:
  ; XREF IN: 0xFFF73EA7(Code_Near_Jump)
  FFF73EAD  EF45              mov.l   r4, r5
  FFF73EAF  755420            cmp     #20h, r4 ; ' '
  FFF73EB2  2836              bge.b   loc_FFF73EE8  ; XREF OUT: 0xFFF73EE8:loc_FFF73EE8
  FFF73EB4  AFA5              mov.l   78h[r2], r5
  FFF73EB6  EF03              mov.l   sp, r3
  FFF73EB8  FD605F            shlr    r5, r15
  FFF73EBB  EFF2              mov.l   r15, r2
  FFF73EBD  EF71              mov.l   r7, r1
  FFF73EBF  39B2E8            bsr.w   sub_FFF72771  ; XREF OUT: 0xFFF72771:sub_FFF72771
  FFF73EC2  6101              cmp     #0, r1
  FFF73EC4  2926              blt.b   loc_FFF73EEA  ; XREF OUT: 0xFFF73EEA:loc_FFF73EEA
  FFF73EC6  EC02              mov.l   4+var_4[sp], r2
  FFF73EC8  7502FF            cmp     #-1, r2
  FFF73ECB  2018              beq.b   loc_FFF73EE3  ; XREF OUT: 0xFFF73EE3:loc_FFF73EE3
  FFF73ECD  AB79              mov.l   34h[r7], r1
  FFF73ECF  6623              mov.l   #2, r3
  FFF73ED1  EF84              mov.l   r8, r4
  FFF73ED3  39E2E1            bsr.w   sub_FFF720B5  ; XREF OUT: 0xFFF720B5:sub_FFF720B5
  FFF73ED6  6101              cmp     #0, r1
  FFF73ED8  2912              blt.b   loc_FFF73EEA  ; XREF OUT: 0xFFF73EEA:loc_FFF73EEA
  FFF73EDA  ED8502            mov.l   8[r8], r5
  FFF73EDD  4365              sub     r6, r5
  FFF73EDF  6105              cmp     #0, r5
  FFF73EE1  2A07              bgt.b   loc_FFF73EE8  ; XREF OUT: 0xFFF73EE8:loc_FFF73EE8
loc_FFF73EE3:
  ; XREF IN: 0xFFF73ECB(Code_Near_Jump)
  FFF73EE3  6601              mov.l   #0, r1
  FFF73EE5  3F6804            rtsd    #10h, r6-r8
loc_FFF73EE8:
  ; XREF IN: 0xFFF73EB2(Code_Near_Jump), 0xFFF73EE1(Code_Near_Jump)
  FFF73EE8  EF51              mov.l   r5, r1
loc_FFF73EEA:
  ; XREF IN: 0xFFF73EC4(Code_Near_Jump), 0xFFF73ED8(Code_Near_Jump)
  FFF73EEA  3F6804            rtsd    #10h, r6-r8
