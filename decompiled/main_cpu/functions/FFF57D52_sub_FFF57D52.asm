; ============================================================================
; Function: sub_FFF57D52
; Address:  0xFFF57D52 - 0xFFF57E9A (size=328 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4304B (sub_FFF4303D) [Code_Near_Call]
; Callees (12):
;   -> 0xFFF57C8E (sub_FFF57C8E) [Code_Near_Call]
;   -> 0xFFF5A21E (sub_FFF5A21E) [Code_Near_Call]
;   -> 0xFFF5A396 (sub_FFF5A396) [Code_Near_Call]
;   -> 0xFFF5A4AD (sub_FFF5A4AD) [Code_Near_Call]
;   -> 0xFFF5AC75 (sub_FFF5AC75) [Code_Near_Call]
;   -> 0xFFF599DD (sub_FFF599DD) [Code_Near_Call]
;   -> 0xFFF5C4C1 (sub_FFF5C4C1) [Code_Near_Call]
;   -> 0xFFF58960 (sub_FFF58960) [Code_Near_Call]
;   -> 0xFFF589CC (sub_FFF589CC) [Code_Near_Call]
;   -> 0xFFF58A22 (sub_FFF58A22) [Code_Near_Call]
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Call]
; ============================================================================

sub_FFF57D52:
  ; XREF IN: 0xFFF4304B(Code_Near_Call)
  FFF57D52  6E69              pushm   r6-r9
  FFF57D54  FB927C120000      mov.l   #byte_127C, r9  ; XREF OUT: 0x0000127C:byte_127C
  FFF57D5A  599502            movu.b  2[r9], r5
  FFF57D5D  6105              cmp     #0, r5
  FFF57D5F  3B3501            bne.w   loc_FFF57E94  ; XREF OUT: 0xFFF57E94:loc_FFF57E94
  FFF57D62  599101            movu.b  1[r9], r1
  FFF57D65  4491              cmp     [r9], r1
  FFF57D67  3A3001            beq.w   loc_FFF57E97  ; XREF OUT: 0xFFF57E97:loc_FFF57E97
  FFF57D6A  3924FF            bsr.w   sub_FFF57C8E  ; XREF OUT: 0xFFF57C8E:sub_FFF57C8E
  FFF57D6D  EF15              mov.l   r1, r5
  FFF57D6F  FB62C40F0000      mov.l   #byte_FC4, r6  ; XREF OUT: 0x00000FC4:byte_FC4
  FFF57D75  751574            mul     #74h, r5 ; 't'
  FFF57D78  4B56              add     r5, r6
  FFF57D7A  5868              movu.b  [r6], r8
  FFF57D7C  EF17              mov.l   r1, r7
  FFF57D7E  6118              cmp     #1, r8
  FFF57D80  210E              bne.b   loc_FFF57D8E  ; XREF OUT: 0xFFF57D8E:loc_FFF57D8E
  FFF57D82  B16A              movu.b  5[r6], r2
  FFF57D84  716106            add     #6, r6, r1
  FFF57D87  05972400          bsr.a   sub_FFF5A21E  ; XREF OUT: 0xFFF5A21E:sub_FFF5A21E
  FFF57D8B  389800            bra.w   loc_FFF57E23  ; XREF OUT: 0xFFF57E23:loc_FFF57E23
loc_FFF57D8E:
  ; XREF IN: 0xFFF57D80(Code_Near_Jump)
  FFF57D8E  6128              cmp     #2, r8
  FFF57D90  210F              bne.b   loc_FFF57D9F  ; XREF OUT: 0xFFF57D9F:loc_FFF57D9F
  FFF57D92  716232            add     #32h, r6, r2 ; '2'
  FFF57D95  716104            add     #4, r6, r1
  FFF57D98  05FE2500          bsr.a   sub_FFF5A396  ; XREF OUT: 0xFFF5A396:sub_FFF5A396
  FFF57D9C  388700            bra.w   loc_FFF57E23  ; XREF OUT: 0xFFF57E23:loc_FFF57E23
loc_FFF57D9F:
  ; XREF IN: 0xFFF57D90(Code_Near_Jump)
  FFF57D9F  6138              cmp     #3, r8
  FFF57DA1  210E              bne.b   loc_FFF57DAF  ; XREF OUT: 0xFFF57DAF:loc_FFF57DAF
  FFF57DA3  716232            add     #32h, r6, r2 ; '2'
  FFF57DA6  716104            add     #4, r6, r1
  FFF57DA9  05042700          bsr.a   sub_FFF5A4AD  ; XREF OUT: 0xFFF5A4AD:sub_FFF5A4AD
  FFF57DAD  2E76              bra.b   loc_FFF57E23  ; XREF OUT: 0xFFF57E23:loc_FFF57E23
loc_FFF57DAF:
  ; XREF IN: 0xFFF57DA1(Code_Near_Jump)
  FFF57DAF  6148              cmp     #4, r8
  FFF57DB1  210F              bne.b   loc_FFF57DC0  ; XREF OUT: 0xFFF57DC0:loc_FFF57DC0
  FFF57DB3  B76B              movu.b  1Dh[r6], r3
  FFF57DB5  B762              movu.b  1Ch[r6], r2
  FFF57DB7  716104            add     #4, r6, r1
  FFF57DBA  05BB2E00          bsr.a   sub_FFF5AC75  ; XREF OUT: 0xFFF5AC75:sub_FFF5AC75
  FFF57DBE  2E65              bra.b   loc_FFF57E23  ; XREF OUT: 0xFFF57E23:loc_FFF57E23
loc_FFF57DC0:
  ; XREF IN: 0xFFF57DB1(Code_Near_Jump)
  FFF57DC0  6158              cmp     #5, r8
  FFF57DC2  2110              bne.b   loc_FFF57DD2  ; XREF OUT: 0xFFF57DD2:loc_FFF57DD2
  FFF57DC4  596345            movu.b  45h[r6], r3
  FFF57DC7  B8E2              movu.w  4[r6], r2
  FFF57DC9  716106            add     #6, r6, r1
  FFF57DCC  05111C00          bsr.a   sub_FFF599DD  ; XREF OUT: 0xFFF599DD:sub_FFF599DD
  FFF57DD0  2E53              bra.b   loc_FFF57E23  ; XREF OUT: 0xFFF57E23:loc_FFF57E23
loc_FFF57DD2:
  ; XREF IN: 0xFFF57DC2(Code_Near_Jump)
  FFF57DD2  6168              cmp     #6, r8
  FFF57DD4  2112              bne.b   loc_FFF57DE6  ; XREF OUT: 0xFFF57DE6:loc_FFF57DE6
  FFF57DD6  596425            movu.b  25h[r6], r4
  FFF57DD9  B16B              movu.b  5[r6], r3
  FFF57DDB  B162              movu.b  4[r6], r2
  FFF57DDD  716106            add     #6, r6, r1
  FFF57DE0  05E14600          bsr.a   sub_FFF5C4C1  ; XREF OUT: 0xFFF5C4C1:sub_FFF5C4C1
  FFF57DE4  2E3F              bra.b   loc_FFF57E23  ; XREF OUT: 0xFFF57E23:loc_FFF57E23
loc_FFF57DE6:
  ; XREF IN: 0xFFF57DD4(Code_Near_Jump)
  FFF57DE6  61A8              cmp     #0Ah, r8
  FFF57DE8  2111              bne.b   loc_FFF57DF9  ; XREF OUT: 0xFFF57DF9:loc_FFF57DF9
  FFF57DEA  716314            add     #14h, r6, r3
  FFF57DED  71620C            add     #0Ch, r6, r2
  FFF57DF0  716104            add     #4, r6, r1
  FFF57DF3  056D0B00          bsr.a   sub_FFF58960  ; XREF OUT: 0xFFF58960:sub_FFF58960
  FFF57DF7  2E2C              bra.b   loc_FFF57E23  ; XREF OUT: 0xFFF57E23:loc_FFF57E23
loc_FFF57DF9:
  ; XREF IN: 0xFFF57DE8(Code_Near_Jump)
  FFF57DF9  61B8              cmp     #0Bh, r8
  FFF57DFB  210D              bne.b   loc_FFF57E08  ; XREF OUT: 0xFFF57E08:loc_FFF57E08
  FFF57DFD  B161              movu.b  4[r6], r1
  FFF57DFF  716205            add     #5, r6, r2
  FFF57E02  05CA0B00          bsr.a   sub_FFF589CC  ; XREF OUT: 0xFFF589CC:sub_FFF589CC
  FFF57E06  2E1D              bra.b   loc_FFF57E23  ; XREF OUT: 0xFFF57E23:loc_FFF57E23
loc_FFF57E08:
  ; XREF IN: 0xFFF57DFB(Code_Near_Jump)
  FFF57E08  61C8              cmp     #0Ch, r8
  FFF57E0A  2119              bne.b   loc_FFF57E23  ; XREF OUT: 0xFFF57E23:loc_FFF57E23
  FFF57E0C  71641D            add     #1Dh, r6, r4
  FFF57E0F  716315            add     #15h, r6, r3
  FFF57E12  71620D            add     #0Dh, r6, r2
  FFF57E15  716105            add     #5, r6, r1
  FFF57E18  6040              sub     #4, sp
  FFF57E1A  C16004            mov.b   4[r6], 4+var_4[sp]
  FFF57E1D  05050C00          bsr.a   sub_FFF58A22  ; XREF OUT: 0xFFF58A22:sub_FFF58A22
  FFF57E21  6240              add     #4, sp
loc_FFF57E23:
  ; XREF IN: 0xFFF57D8B(Code_Near_Jump), 0xFFF57D9C(Code_Near_Jump), 0xFFF57DAD(Code_Near_Jump), 0xFFF57DBE(Code_Near_Jump), 0xFFF57DD0(Code_Near_Jump), 0xFFF57DE4(Code_Near_Jump), 0xFFF57DF7(Code_Near_Jump), 0xFFF57E06(Code_Near_Jump), ... (+1)
  FFF57E23  05D4DEFD          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF57E27  F86400            mov.b   #0, [r6]
  FFF57E2A  C79701            mov.b   r7, 1[r9]
  FFF57E2D  6118              cmp     #1, r8
  FFF57E2F  15                beq.s   loc_FFF57E34  ; XREF OUT: 0xFFF57E34:loc_FFF57E34
  FFF57E30  6128              cmp     #2, r8
  FFF57E32  210D              bne.b   loc_FFF57E3F  ; XREF OUT: 0xFFF57E3F:loc_FFF57E3F
loc_FFF57E34:
  ; XREF IN: 0xFFF57E2F(Code_Near_Jump)
  FFF57E34  FB4215F70000      mov.l   #byte_F715, r4  ; XREF OUT: 0x0000F715:byte_F715
  FFF57E3A  F84401            mov.b   #1, [r4]
  FFF57E3D  2E50              bra.b   loc_FFF57E8D  ; XREF OUT: 0xFFF57E8D:loc_FFF57E8D
loc_FFF57E3F:
  ; XREF IN: 0xFFF57E32(Code_Near_Jump)
  FFF57E3F  6138              cmp     #3, r8
  FFF57E41  210D              bne.b   loc_FFF57E4E  ; XREF OUT: 0xFFF57E4E:loc_FFF57E4E
  FFF57E43  FB4216F70000      mov.l   #byte_F716, r4  ; XREF OUT: 0x0000F716:byte_F716
  FFF57E49  F84401            mov.b   #1, [r4]
  FFF57E4C  2E41              bra.b   loc_FFF57E8D  ; XREF OUT: 0xFFF57E8D:loc_FFF57E8D
loc_FFF57E4E:
  ; XREF IN: 0xFFF57E41(Code_Near_Jump)
  FFF57E4E  6148              cmp     #4, r8
  FFF57E50  210D              bne.b   loc_FFF57E5D  ; XREF OUT: 0xFFF57E5D:loc_FFF57E5D
  FFF57E52  FB4217F70000      mov.l   #byte_F717, r4  ; XREF OUT: 0x0000F717:byte_F717
  FFF57E58  F84401            mov.b   #1, [r4]
  FFF57E5B  2E32              bra.b   loc_FFF57E8D  ; XREF OUT: 0xFFF57E8D:loc_FFF57E8D
loc_FFF57E5D:
  ; XREF IN: 0xFFF57E50(Code_Near_Jump)
  FFF57E5D  6158              cmp     #5, r8
  FFF57E5F  210D              bne.b   loc_FFF57E6C  ; XREF OUT: 0xFFF57E6C:loc_FFF57E6C
  FFF57E61  FB4214F70000      mov.l   #byte_F714, r4  ; XREF OUT: 0x0000F714:byte_F714
  FFF57E67  F84401            mov.b   #1, [r4]
  FFF57E6A  2E23              bra.b   loc_FFF57E8D  ; XREF OUT: 0xFFF57E8D:loc_FFF57E8D
loc_FFF57E6C:
  ; XREF IN: 0xFFF57E5F(Code_Near_Jump)
  FFF57E6C  6168              cmp     #6, r8
  FFF57E6E  210D              bne.b   loc_FFF57E7B  ; XREF OUT: 0xFFF57E7B:loc_FFF57E7B
  FFF57E70  FB4218F70000      mov.l   #byte_F718, r4  ; XREF OUT: 0x0000F718:byte_F718
  FFF57E76  F84401            mov.b   #1, [r4]
  FFF57E79  2E14              bra.b   loc_FFF57E8D  ; XREF OUT: 0xFFF57E8D:loc_FFF57E8D
loc_FFF57E7B:
  ; XREF IN: 0xFFF57E6E(Code_Near_Jump)
  FFF57E7B  61A8              cmp     #0Ah, r8
  FFF57E7D  17                beq.s   loc_FFF57E84  ; XREF OUT: 0xFFF57E84:loc_FFF57E84
  FFF57E7E  61B8              cmp     #0Bh, r8
  FFF57E80  14                beq.s   loc_FFF57E84  ; XREF OUT: 0xFFF57E84:loc_FFF57E84
  FFF57E81  61C8              cmp     #0Ch, r8
  FFF57E83  1A                bne.s   loc_FFF57E8D  ; XREF OUT: 0xFFF57E8D:loc_FFF57E8D
loc_FFF57E84:
  ; XREF IN: 0xFFF57E7D(Code_Near_Jump), 0xFFF57E80(Code_Near_Jump)
  FFF57E84  FB4219F70000      mov.l   #byte_F719, r4  ; XREF OUT: 0x0000F719:byte_F719
  FFF57E8A  F84401            mov.b   #1, [r4]
loc_FFF57E8D:
  ; XREF IN: 0xFFF57E3D(Code_Near_Jump), 0xFFF57E4C(Code_Near_Jump), 0xFFF57E5B(Code_Near_Jump), 0xFFF57E6A(Code_Near_Jump), 0xFFF57E79(Code_Near_Jump), 0xFFF57E83(Code_Near_Jump)
  FFF57E8D  0587DEFD          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF57E91  3F6904            rtsd    #10h, r6-r9
loc_FFF57E94:
  ; XREF IN: 0xFFF57D5F(Code_Near_Jump)
  FFF57E94  C49901            mov.b   [r9], 1[r9]
loc_FFF57E97:
  ; XREF IN: 0xFFF57D67(Code_Near_Jump)
  FFF57E97  3F6904            rtsd    #10h, r6-r9
