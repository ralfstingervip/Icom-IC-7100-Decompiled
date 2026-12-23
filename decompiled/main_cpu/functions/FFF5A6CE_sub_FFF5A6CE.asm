; ============================================================================
; Function: sub_FFF5A6CE
; Address:  0xFFF5A6CE - 0xFFF5A820 (size=338 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF56D7B (sub_FFF56CE8) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF5A646 (sub_FFF5A646) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CDE1: '        '
; ============================================================================

sub_FFF5A6CE:
  ; XREF IN: 0xFFF56D7B(Code_Near_Call)
  FFF5A6CE  6E6D              pushm   r6-r13
  FFF5A6D0  6080              sub     #8, sp
  FFF5A6D2  EF29              mov.l   r2, r9
  FFF5A6D4  FBD2E1CDF9FF      mov.l   #asc_FFF9CDE1, r13; "        "  ; XREF OUT: 0xFFF9CDE1:asc_FFF9CDE1
  FFF5A6DA  A00B              mov.l   r3, 8+var_4[sp]
  FFF5A6DC  E301              mov.l   r1, 8+var_8[sp]
  FFF5A6DE  EFD2              mov.l   r13, r2
  FFF5A6E0  6683              mov.l   #8, r3
  FFF5A6E2  EF91              mov.l   r9, r1
  FFF5A6E4  EF4B              mov.l   r4, r11
  FFF5A6E6  BD86              movu.w  8+arg_0[sp], r6
  FFF5A6E8  590A2E            movu.b  8+arg_2[sp], r10
  FFF5A6EB  660C              mov.l   #0, r12
  FFF5A6ED  050E0F02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF5A6F1  EFC7              mov.l   r12, r7
  FFF5A6F3  EFC8              mov.l   r12, r8
  FFF5A6F5  6101              cmp     #0, r1
  FFF5A6F7  2117              bne.b   loc_FFF5A70E  ; XREF OUT: 0xFFF5A70E:loc_FFF5A70E
  FFF5A6F9  A80A              mov.l   8+var_4[sp], r2
  FFF5A6FB  6683              mov.l   #8, r3
  FFF5A6FD  EF91              mov.l   r9, r1
  FFF5A6FF  7F8F              smovf
  FFF5A701  599507            movu.b  7[r9], r5
  FFF5A704  755547            cmp     #47h, r5 ; 'G'
  FFF5A707  1D                bne.s   loc_FFF5A70C  ; XREF OUT: 0xFFF5A70C:loc_FFF5A70C
  FFF5A708  F9940720          mov.b   #20h, 7[r9] ; ' '
loc_FFF5A70C:
  ; XREF IN: 0xFFF5A707(Code_Near_Jump)
  FFF5A70C  EF6B              mov.l   r6, r11
loc_FFF5A70E:
  ; XREF IN: 0xFFF5A6F7(Code_Near_Jump)
  FFF5A70E  599507            movu.b  7[r9], r5
  FFF5A711  755547            cmp     #47h, r5 ; 'G'
  FFF5A714  200C              beq.b   loc_FFF5A720  ; XREF OUT: 0xFFF5A720:loc_FFF5A720
  FFF5A716  ED0F01            mov.l   8+var_4[sp], r15
  FFF5A719  59F507            movu.b  7[r15], r5
  FFF5A71C  755547            cmp     #47h, r5 ; 'G'
  FFF5A71F  1B                bne.s   loc_FFF5A722  ; XREF OUT: 0xFFF5A722:loc_FFF5A722
loc_FFF5A720:
  ; XREF IN: 0xFFF5A714(Code_Near_Jump)
  FFF5A720  661C              mov.l   #1, r12
loc_FFF5A722:
  ; XREF IN: 0xFFF5A71F(Code_Near_Jump)
  FFF5A722  610A              cmp     #0, r10
  FFF5A724  201D              beq.b   loc_FFF5A741  ; XREF OUT: 0xFFF5A741:loc_FFF5A741
  FFF5A726  EFD2              mov.l   r13, r2
  FFF5A728  6683              mov.l   #8, r3
  FFF5A72A  EF91              mov.l   r9, r1
  FFF5A72C  05CF0E02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF5A730  6101              cmp     #0, r1
  FFF5A732  2111              bne.b   loc_FFF5A743  ; XREF OUT: 0xFFF5A743:loc_FFF5A743
  FFF5A734  A809              mov.l   8+var_4[sp], r1
  FFF5A736  EFD2              mov.l   r13, r2
  FFF5A738  6683              mov.l   #8, r3
  FFF5A73A  05C10E02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF5A73E  6101              cmp     #0, r1
  FFF5A740  1B                bne.s   loc_FFF5A743  ; XREF OUT: 0xFFF5A743:loc_FFF5A743
loc_FFF5A741:
  ; XREF IN: 0xFFF5A724(Code_Near_Jump)
  FFF5A741  6617              mov.l   #1, r7
loc_FFF5A743:
  ; XREF IN: 0xFFF5A732(Code_Near_Jump), 0xFFF5A740(Code_Near_Jump)
  FFF5A743  ED0A0E            mov.l   8+arg_C[sp], r10
  FFF5A746  6673              mov.l   #7, r3
  FFF5A748  EF91              mov.l   r9, r1
  FFF5A74A  EFA2              mov.l   r10, r2
  FFF5A74C  05AF0E02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF5A750  6101              cmp     #0, r1
  FFF5A752  2123              bne.b   loc_FFF5A775  ; XREF OUT: 0xFFF5A775:loc_FFF5A775
  FFF5A754  599507            movu.b  7[r9], r5
  FFF5A757  59A407            movu.b  7[r10], r4
  FFF5A75A  4754              cmp     r5, r4
  FFF5A75C  2017              beq.b   loc_FFF5A773  ; XREF OUT: 0xFFF5A773:loc_FFF5A773
  FFF5A75E  755420            cmp     #20h, r4 ; ' '
  FFF5A761  16                beq.s   loc_FFF5A767  ; XREF OUT: 0xFFF5A767:loc_FFF5A767
  FFF5A762  755441            cmp     #41h, r4 ; 'A'
  FFF5A765  2110              bne.b   loc_FFF5A775  ; XREF OUT: 0xFFF5A775:loc_FFF5A775
loc_FFF5A767:
  ; XREF IN: 0xFFF5A761(Code_Near_Jump)
  FFF5A767  755520            cmp     #20h, r5 ; ' '
  FFF5A76A  11                beq.s   loc_FFF5A773  ; XREF OUT: 0xFFF5A773:loc_FFF5A773
  FFF5A76B  755541            cmp     #41h, r5 ; 'A'
  FFF5A76E  15                beq.s   loc_FFF5A773  ; XREF OUT: 0xFFF5A773:loc_FFF5A773
  FFF5A76F  755547            cmp     #47h, r5 ; 'G'
  FFF5A772  1B                bne.s   loc_FFF5A775  ; XREF OUT: 0xFFF5A775:loc_FFF5A775
loc_FFF5A773:
  ; XREF IN: 0xFFF5A75C(Code_Near_Jump), 0xFFF5A76A(Code_Near_Jump), 0xFFF5A76E(Code_Near_Jump)
  FFF5A773  6618              mov.l   #1, r8
loc_FFF5A775:
  ; XREF IN: 0xFFF5A752(Code_Near_Jump), 0xFFF5A765(Code_Near_Jump), 0xFFF5A772(Code_Near_Jump)
  FFF5A775  590E3E            movu.b  8+arg_12[sp], r14
  FFF5A778  6606              mov.l   #0, r6
  FFF5A77A  610E              cmp     #0, r14
  FFF5A77C  204F              beq.b   loc_FFF5A7CB  ; XREF OUT: 0xFFF5A7CB:loc_FFF5A7CB
  FFF5A77E  6107              cmp     #0, r7
  FFF5A780  203C              beq.b   loc_FFF5A7BC  ; XREF OUT: 0xFFF5A7BC:loc_FFF5A7BC
  FFF5A782  590E3F            movu.b  8+arg_13[sp], r14
  FFF5A785  610E              cmp     #0, r14
  FFF5A787  15                beq.s   loc_FFF5A78C  ; XREF OUT: 0xFFF5A78C:loc_FFF5A78C
  FFF5A788  6656              mov.l   #5, r6
  FFF5A78A  2E7C              bra.b   loc_FFF5A806  ; XREF OUT: 0xFFF5A806:loc_FFF5A806
loc_FFF5A78C:
  ; XREF IN: 0xFFF5A787(Code_Near_Jump)
  FFF5A78C  AB09              mov.l   8+arg_8[sp], r1
  FFF5A78E  EFD2              mov.l   r13, r2
  FFF5A790  6683              mov.l   #8, r3
  FFF5A792  05690E02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF5A796  6101              cmp     #0, r1
  FFF5A798  2110              bne.b   loc_FFF5A7A8  ; XREF OUT: 0xFFF5A7A8:loc_FFF5A7A8
  FFF5A79A  EFD2              mov.l   r13, r2
  FFF5A79C  6683              mov.l   #8, r3
  FFF5A79E  EFA1              mov.l   r10, r1
  FFF5A7A0  055B0E02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF5A7A4  6101              cmp     #0, r1
  FFF5A7A6  2060              beq.b   loc_FFF5A806  ; XREF OUT: 0xFFF5A806:loc_FFF5A806
loc_FFF5A7A8:
  ; XREF IN: 0xFFF5A798(Code_Near_Jump)
  FFF5A7A8  6108              cmp     #0, r8
  FFF5A7AA  215C              bne.b   loc_FFF5A806  ; XREF OUT: 0xFFF5A806:loc_FFF5A806
  FFF5A7AC  AB0C              mov.l   8+arg_8[sp], r4
  FFF5A7AE  B1CD              movu.b  7[r4], r5
  FFF5A7B0  755547            cmp     #47h, r5 ; 'G'
  FFF5A7B3  2053              beq.b   loc_FFF5A806  ; XREF OUT: 0xFFF5A806:loc_FFF5A806
  FFF5A7B5  6666              mov.l   #6, r6
  FFF5A7B7  5D0B1E            movu.w  8+arg_10[sp], r11
  FFF5A7BA  2E4C              bra.b   loc_FFF5A806  ; XREF OUT: 0xFFF5A806:loc_FFF5A806
loc_FFF5A7BC:
  ; XREF IN: 0xFFF5A780(Code_Near_Jump)
  FFF5A7BC  6108              cmp     #0, r8
  FFF5A7BE  2041              beq.b   loc_FFF5A7FF  ; XREF OUT: 0xFFF5A7FF:loc_FFF5A7FF
  FFF5A7C0  590E40            movu.b  8+arg_14[sp], r14
  FFF5A7C3  6646              mov.l   #4, r6
  FFF5A7C5  610E              cmp     #0, r14
  FFF5A7C7  213F              bne.b   loc_FFF5A806  ; XREF OUT: 0xFFF5A806:loc_FFF5A806
  FFF5A7C9  2E36              bra.b   loc_FFF5A7FF  ; XREF OUT: 0xFFF5A7FF:loc_FFF5A7FF
loc_FFF5A7CB:
  ; XREF IN: 0xFFF5A77C(Code_Near_Jump)
  FFF5A7CB  6107              cmp     #0, r7
  FFF5A7CD  200D              beq.b   loc_FFF5A7DA  ; XREF OUT: 0xFFF5A7DA:loc_FFF5A7DA
  FFF5A7CF  590E3F            movu.b  8+arg_13[sp], r14
  FFF5A7D2  610E              cmp     #0, r14
  FFF5A7D4  2032              beq.b   loc_FFF5A806  ; XREF OUT: 0xFFF5A806:loc_FFF5A806
  FFF5A7D6  6616              mov.l   #1, r6
  FFF5A7D8  2E2E              bra.b   loc_FFF5A806  ; XREF OUT: 0xFFF5A806:loc_FFF5A806
loc_FFF5A7DA:
  ; XREF IN: 0xFFF5A7CD(Code_Near_Jump)
  FFF5A7DA  590E3F            movu.b  8+arg_13[sp], r14
  FFF5A7DD  610E              cmp     #0, r14
  FFF5A7DF  2120              bne.b   loc_FFF5A7FF  ; XREF OUT: 0xFFF5A7FF:loc_FFF5A7FF
  FFF5A7E1  AB09              mov.l   8+arg_8[sp], r1
  FFF5A7E3  EFD2              mov.l   r13, r2
  FFF5A7E5  6683              mov.l   #8, r3
  FFF5A7E7  05140E02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF5A7EB  6101              cmp     #0, r1
  FFF5A7ED  210F              bne.b   loc_FFF5A7FC  ; XREF OUT: 0xFFF5A7FC:loc_FFF5A7FC
  FFF5A7EF  EFD2              mov.l   r13, r2
  FFF5A7F1  6683              mov.l   #8, r3
  FFF5A7F3  EFA1              mov.l   r10, r1
  FFF5A7F5  05060E02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF5A7F9  6101              cmp     #0, r1
  FFF5A7FB  14                beq.s   loc_FFF5A7FF  ; XREF OUT: 0xFFF5A7FF:loc_FFF5A7FF
loc_FFF5A7FC:
  ; XREF IN: 0xFFF5A7ED(Code_Near_Jump)
  FFF5A7FC  6118              cmp     #1, r8
  FFF5A7FE  10                beq.s   loc_FFF5A806  ; XREF OUT: 0xFFF5A806:loc_FFF5A806
loc_FFF5A7FF:
  ; XREF IN: 0xFFF5A7BE(Code_Near_Jump), 0xFFF5A7C9(Code_Near_Jump), 0xFFF5A7DF(Code_Near_Jump), 0xFFF5A7FB(Code_Near_Jump)
  FFF5A7FF  6626              mov.l   #2, r6
  FFF5A801  610C              cmp     #0, r12
  FFF5A803  13                beq.s   loc_FFF5A806  ; XREF OUT: 0xFFF5A806:loc_FFF5A806
  FFF5A804  6636              mov.l   #3, r6
loc_FFF5A806:
  ; XREF IN: 0xFFF5A78A(Code_Near_Jump), 0xFFF5A7A6(Code_Near_Jump), 0xFFF5A7AA(Code_Near_Jump), 0xFFF5A7B3(Code_Near_Jump), 0xFFF5A7BA(Code_Near_Jump), 0xFFF5A7C7(Code_Near_Jump), 0xFFF5A7D4(Code_Near_Jump), 0xFFF5A7D8(Code_Near_Jump), ... (+2)
  FFF5A806  7EA6              push.l  r6
  FFF5A808  7EAA              push.l  r10
  FFF5A80A  AB8C              mov.l   10h+arg_8[sp], r4
  FFF5A80C  7EA4              push.l  r4
  FFF5A80E  AB8D              mov.l   14h+arg_4[sp], r5
  FFF5A810  7EA5              push.l  r5
  FFF5A812  A901              mov.l   18h+var_8[sp], r1
  FFF5A814  A90B              mov.l   18h+var_4[sp], r3
  FFF5A816  EF92              mov.l   r9, r2
  FFF5A818  5FB4              movu.w  r11, r4
  FFF5A81A  392CFE            bsr.w   sub_FFF5A646  ; XREF OUT: 0xFFF5A646:sub_FFF5A646
  FFF5A81D  3F6D0E            rtsd    #38h, r6-r13
