; ============================================================================
; Function: sub_FFF76EA5
; Address:  0xFFF76EA5 - 0xFFF76F15 (size=112 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF7715A (sub_FFF7704D) [Code_Near_Call]
;   <- 0xFFF77390 (sub_FFF77385) [Code_Near_Call]
;   <- 0xFFF773C6 (sub_FFF773BB) [Code_Near_Call]
;   <- 0xFFF7740F (sub_FFF773E7) [Code_Near_Call]
;   <- 0xFFF77450 (sub_FFF7742C) [Code_Near_Call]
;   <- 0xFFF7748B (sub_FFF77479) [Code_Near_Call]
;   <- 0xFFF77793 (sub_FFF77733) [Code_Near_Call]
;   <- 0xFFF77C6E (sub_FFF77C4C) [Code_Near_Call]
;   <- 0xFFF77D2E (sub_FFF77D12) [Code_Near_Call]
;   <- 0xFFF78084 (sub_FFF78068) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF76D3E (sub_FFF76D3E) [Code_Near_Call]
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
;   -> 0xFFF7A535 (sub_FFF7A535) [Code_Near_Call]
;   -> 0xFFF76D76 (sub_FFF76D76) [Code_Near_Call]
;   -> 0xFFF7A551 (sub_FFF7A551) [Code_Near_Call]
;   -> 0xFFF7A5CA (sub_FFF7A5CA) [Code_Near_Call]
;   -> 0xFFF76E97 (sub_FFF76E97) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9F85D: 'GRP_FS: no task environment(%d)\n'
; ============================================================================

sub_FFF76EA5:
  ; XREF IN: 0xFFF7715A(Code_Near_Call), 0xFFF77390(Code_Near_Call), 0xFFF773C6(Code_Near_Call), 0xFFF7740F(Code_Near_Call), 0xFFF77450(Code_Near_Call), 0xFFF7748B(Code_Near_Call), 0xFFF77793(Code_Near_Call), 0xFFF77C6E(Code_Near_Call), ... (+2)
  FFF76EA5  6E67              pushm   r6-r7
  FFF76EA7  6040              sub     #4, sp
  FFF76EA9  FB52EC2B0000      mov.l   #byte_2BEC, r5  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF76EAF  EF16              mov.l   r1, r6
  FFF76EB1  EC57              mov.l   [r5], r7
  FFF76EB3  398BFE            bsr.w   sub_FFF76D3E  ; XREF OUT: 0xFFF76D3E:sub_FFF76D3E
  FFF76EB6  E301              mov.l   r1, 4+var_4[sp]
  FFF76EB8  6101              cmp     #0, r1
  FFF76EBA  201B              beq.b   loc_FFF76ED5  ; XREF OUT: 0xFFF76ED5:loc_FFF76ED5
  FFF76EBC  A096              mov.l   r6, 8[r1]
  FFF76EBE  EC71              mov.l   [r7], r1
  FFF76EC0  058B3600          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
  FFF76EC4  EC05              mov.l   4+var_4[sp], r5
  FFF76EC6  A859              mov.l   4[r5], r1
  FFF76EC8  056D3600          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF76ECC  EC71              mov.l   [r7], r1
  FFF76ECE  05673600          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF76ED2  3F6703            rtsd    #0Ch, r6-r7
loc_FFF76ED5:
  ; XREF IN: 0xFFF76EBA(Code_Near_Jump)
  FFF76ED5  EF01              mov.l   sp, r1
  FFF76ED7  399FFE            bsr.w   sub_FFF76D76  ; XREF OUT: 0xFFF76D76:sub_FFF76D76
  FFF76EDA  6101              cmp     #0, r1
  FFF76EDC  2019              beq.b   loc_FFF76EF5  ; XREF OUT: 0xFFF76EF5:loc_FFF76EF5
  FFF76EDE  05733600          bsr.a   sub_FFF7A551  ; XREF OUT: 0xFFF7A551:sub_FFF7A551
  FFF76EE2  7EA1              push.l  r1
  FFF76EE4  FB525DF8F9FF      mov.l   #aGrpFsNoTaskEnv, r5; "GRP_FS: no task environment(%d)\n"  ; XREF OUT: 0xFFF9F85D:aGrpFsNoTaskEnv
  FFF76EEA  7EA5              push.l  r5
  FFF76EEC  05DE3600          bsr.a   sub_FFF7A5CA  ; XREF OUT: 0xFFF7A5CA:sub_FFF7A5CA
  FFF76EF0  6280              add     #8, sp
  FFF76EF2  3F6703            rtsd    #0Ch, r6-r7
loc_FFF76EF5:
  ; XREF IN: 0xFFF76EDC(Code_Near_Jump)
  FFF76EF5  EC05              mov.l   4+var_4[sp], r5
  FFF76EF7  A0D6              mov.l   r6, 8[r5]
  FFF76EF9  EC71              mov.l   [r7], r1
  FFF76EFB  05503600          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
  FFF76EFF  EC05              mov.l   4+var_4[sp], r5
  FFF76F01  A859              mov.l   4[r5], r1
  FFF76F03  05323600          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF76F07  EC71              mov.l   [r7], r1
  FFF76F09  052C3600          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF76F0D  EC01              mov.l   4+var_4[sp], r1
  FFF76F0F  3988FF            bsr.w   sub_FFF76E97  ; XREF OUT: 0xFFF76E97:sub_FFF76E97
  FFF76F12  3F6703            rtsd    #0Ch, r6-r7
