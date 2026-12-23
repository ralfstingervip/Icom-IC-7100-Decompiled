; ============================================================================
; Function: sub_FFF7A898
; Address:  0xFFF7A898 - 0xFFF7A909 (size=113 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7A5B1 (sub_FFF7A5B1) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF665AA (sub_FFF665AA) [Code_Near_Call]
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
;   -> 0xFFF7A9FF (sub_FFF7A9FF) [Code_Near_Call]
; ============================================================================

sub_FFF7A898:
  ; XREF IN: 0xFFF7A5B1(Code_Near_Call)
  FFF7A898  7EA6              push.l  r6
  FFF7A89A  7100F0            add     #-10h, sp, sp
  FFF7A89D  EF16              mov.l   r1, r6
  FFF7A89F  EF01              mov.l   sp, r1
  FFF7A8A1  0509BDFE          bsr.a   sub_FFF665AA  ; XREF OUT: 0xFFF665AA:sub_FFF665AA
  FFF7A8A5  5801              movu.b  10h+var_10[sp], r1
  FFF7A8A7  05B100FA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF7A8AB  C301              mov.b   r1, 10h+var_10[sp]
  FFF7A8AD  B009              movu.b  10h+var_F[sp], r1
  FFF7A8AF  05A900FA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF7A8B3  8009              mov.b   r1, 10h+var_F[sp]
  FFF7A8B5  B081              movu.b  10h+var_E[sp], r1
  FFF7A8B7  05A100FA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF7A8BB  8081              mov.b   r1, 10h+var_E[sp]
  FFF7A8BD  B101              movu.b  10h+var_C[sp], r1
  FFF7A8BF  059900FA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF7A8C3  8101              mov.b   r1, 10h+var_C[sp]
  FFF7A8C5  B109              movu.b  10h+var_B[sp], r1
  FFF7A8C7  059100FA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF7A8CB  8109              mov.b   r1, 10h+var_B[sp]
  FFF7A8CD  B181              movu.b  10h+var_A[sp], r1
  FFF7A8CF  058900FA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF7A8D3  8181              mov.b   r1, 10h+var_A[sp]
  FFF7A8D5  5805              movu.b  10h+var_10[sp], r5
  FFF7A8D7  DF55              mov.w   r5, r5
  FFF7A8D9  7254D007          add     #7D0h, r5, r4
  FFF7A8DD  755546            cmp     #46h, r5 ; 'F'
  FFF7A8E0  2906              blt.b   loc_FFF7A8E6  ; XREF OUT: 0xFFF7A8E6:loc_FFF7A8E6
  FFF7A8E2  72546C07          add     #76Ch, r5, r4
loc_FFF7A8E6:
  ; XREF IN: 0xFFF7A8E0(Code_Near_Jump)
  FFF7A8E6  C500010C          mov.b   10h+var_F[sp], 10h+var_4[sp]
  FFF7A8EA  C500020B          mov.b   10h+var_E[sp], 10h+var_5[sp]
  FFF7A8EE  C500040A          mov.b   10h+var_C[sp], 10h+var_6[sp]
  FFF7A8F2  C5000509          mov.b   10h+var_B[sp], 10h+var_7[sp]
  FFF7A8F6  918C              mov.w   r4, 10h+var_2[sp]
  FFF7A8F8  8201              mov.b   r1, 10h+var_8[sp]
  FFF7A8FA  710108            add     #10h+var_8, sp, r1
  FFF7A8FD  05020100          bsr.a   sub_FFF7A9FF  ; XREF OUT: 0xFFF7A9FF:sub_FFF7A9FF
  FFF7A901  6106              cmp     #0, r6
  FFF7A903  13                beq.s   loc_FFF7A906  ; XREF OUT: 0xFFF7A906:loc_FFF7A906
  FFF7A904  E361              mov.l   r1, [r6]
loc_FFF7A906:
  ; XREF IN: 0xFFF7A903(Code_Near_Jump)
  FFF7A906  3F6605            rtsd    #14h, r6-r6
