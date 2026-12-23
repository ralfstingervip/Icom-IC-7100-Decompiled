; ============================================================================
; Function: sub_FFF5FFF0
; Address:  0xFFF5FFF0 - 0xFFF600ED (size=253 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF60871 (sub_FFF60775) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF665AA (sub_FFF665AA) [Code_Near_Call]
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
;   -> 0xFFF7AA96 (sub_FFF7AA96) [Code_Near_Call]
; ============================================================================

sub_FFF5FFF0:
  ; XREF IN: 0xFFF60871(Code_Near_Call)
  FFF5FFF0  6E69              pushm   r6-r9
  FFF5FFF2  7100F0            add     #-10h, sp, sp
  FFF5FFF5  EF16              mov.l   r1, r6
  FFF5FFF7  EF01              mov.l   sp, r1
  FFF5FFF9  EF49              mov.l   r4, r9
  FFF5FFFB  EF38              mov.l   r3, r8
  FFF5FFFD  EF27              mov.l   r2, r7
  FFF5FFFF  05AB6500          bsr.a   sub_FFF665AA  ; XREF OUT: 0xFFF665AA:sub_FFF665AA
  FFF60003  AC0B              mov.l   10h+arg_20[sp], r3
  FFF60005  5835              movu.b  [r3], r5
  FFF60007  6135              cmp     #3, r5
  FFF60009  2037              beq.b   loc_FFF60040  ; XREF OUT: 0xFFF60040:loc_FFF60040
  FFF6000B  6155              cmp     #5, r5
  FFF6000D  2033              beq.b   loc_FFF60040  ; XREF OUT: 0xFFF60040:loc_FFF60040
  FFF6000F  6165              cmp     #6, r5
  FFF60011  202F              beq.b   loc_FFF60040  ; XREF OUT: 0xFFF60040:loc_FFF60040
  FFF60013  6175              cmp     #7, r5
  FFF60015  202B              beq.b   loc_FFF60040  ; XREF OUT: 0xFFF60040:loc_FFF60040
  FFF60017  6185              cmp     #8, r5
  FFF60019  2027              beq.b   loc_FFF60040  ; XREF OUT: 0xFFF60040:loc_FFF60040
  FFF6001B  6115              cmp     #1, r5
  FFF6001D  2166              bne.b   loc_FFF60083  ; XREF OUT: 0xFFF60083:loc_FFF60083
  FFF6001F  AC82              mov.l   10h+arg_24[sp], r2
  FFF60021  5824              movu.b  [r2], r4
  FFF60023  6114              cmp     #1, r4
  FFF60025  215E              bne.b   loc_FFF60083  ; XREF OUT: 0xFFF60083:loc_FFF60083
  FFF60027  5805              movu.b  10h+var_10[sp], r5
  FFF60029  B00C              movu.b  10h+var_F[sp], r4
  FFF6002B  6D05              shll    #10h, r5
  FFF6002D  6C84              shll    #8, r4
  FFF6002F  4B45              add     r4, r5
  FFF60031  705500000020      add     #20000000h, r5, r5
  FFF60037  490502            add     10h+var_E[sp], r5
  FFF6003A  AC04              mov.l   10h+arg_1C[sp], r4
  FFF6003C  E345              mov.l   r5, [r4]
  FFF6003E  2E43              bra.b   loc_FFF60081  ; XREF OUT: 0xFFF60081:loc_FFF60081
loc_FFF60040:
  ; XREF IN: 0xFFF60009(Code_Near_Jump), 0xFFF6000D(Code_Near_Jump), 0xFFF60011(Code_Near_Jump), 0xFFF60015(Code_Near_Jump), 0xFFF60019(Code_Near_Jump)
  FFF60040  5801              movu.b  10h+var_10[sp], r1
  FFF60042  0516A9FB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF60046  7215D007          add     #7D0h, r1, r5
  FFF6004A  B009              movu.b  10h+var_F[sp], r1
  FFF6004C  918D              mov.w   r5, 10h+var_2[sp]
  FFF6004E  050AA9FB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF60052  8301              mov.b   r1, 10h+var_4[sp]
  FFF60054  B081              movu.b  10h+var_E[sp], r1
  FFF60056  0502A9FB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6005A  8289              mov.b   r1, 10h+var_5[sp]
  FFF6005C  B101              movu.b  10h+var_C[sp], r1
  FFF6005E  05FAA8FB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF60062  8281              mov.b   r1, 10h+var_6[sp]
  FFF60064  B109              movu.b  10h+var_B[sp], r1
  FFF60066  05F2A8FB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6006A  8209              mov.b   r1, 10h+var_7[sp]
  FFF6006C  B181              movu.b  10h+var_A[sp], r1
  FFF6006E  05EAA8FB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF60072  8201              mov.b   r1, 10h+var_8[sp]
  FFF60074  710108            add     #10h+var_8, sp, r1
  FFF60077  051FAA01          bsr.a   sub_FFF7AA96  ; XREF OUT: 0xFFF7AA96:sub_FFF7AA96
  FFF6007B  AB8D              mov.l   10h+arg_18[sp], r5
  FFF6007D  AC0B              mov.l   10h+arg_20[sp], r3
  FFF6007F  E351              mov.l   r1, [r5]
loc_FFF60081:
  ; XREF IN: 0xFFF6003E(Code_Near_Jump)
  FFF60081  5835              movu.b  [r3], r5
loc_FFF60083:
  ; XREF IN: 0xFFF6001D(Code_Near_Jump), 0xFFF60025(Code_Near_Jump)
  FFF60083  6135              cmp     #3, r5
  FFF60085  2112              bne.b   loc_FFF60097  ; XREF OUT: 0xFFF60097:loc_FFF60097
  FFF60087  F96601FF          mov.l   #-1, 4[r6]
  FFF6008B  EF71              mov.l   r7, r1
  FFF6008D  6643              mov.l   #4, r3
  FFF6008F  7542FF            mov.l   #-1, r2
  FFF60092  7F88              sstr.b
  FFF60094  3F6908            rtsd    #20h, r6-r9 ; ' '
loc_FFF60097:
  ; XREF IN: 0xFFF60085(Code_Near_Jump)
  FFF60097  6155              cmp     #5, r5
  FFF60099  2114              bne.b   loc_FFF600AD  ; XREF OUT: 0xFFF600AD:loc_FFF600AD
  FFF6009B  AA0D              mov.l   10h+arg_0[sp], r5
  FFF6009D  AA81              mov.l   10h+arg_4[sp], r1
  FFF6009F  F95601FF          mov.l   #-1, 4[r5]
  FFF600A3  6643              mov.l   #4, r3
  FFF600A5  7542FF            mov.l   #-1, r2
  FFF600A8  7F88              sstr.b
  FFF600AA  3F6908            rtsd    #20h, r6-r9 ; ' '
loc_FFF600AD:
  ; XREF IN: 0xFFF60099(Code_Near_Jump)
  FFF600AD  6165              cmp     #6, r5
  FFF600AF  2112              bne.b   loc_FFF600C1  ; XREF OUT: 0xFFF600C1:loc_FFF600C1
  FFF600B1  F98601FF          mov.l   #-1, 4[r8]
  FFF600B5  EF91              mov.l   r9, r1
  FFF600B7  6643              mov.l   #4, r3
  FFF600B9  7542FF            mov.l   #-1, r2
  FFF600BC  7F88              sstr.b
  FFF600BE  3F6908            rtsd    #20h, r6-r9 ; ' '
loc_FFF600C1:
  ; XREF IN: 0xFFF600AF(Code_Near_Jump)
  FFF600C1  6185              cmp     #8, r5
  FFF600C3  2114              bne.b   loc_FFF600D7  ; XREF OUT: 0xFFF600D7:loc_FFF600D7
  FFF600C5  AA8D              mov.l   10h+arg_8[sp], r5
  FFF600C7  AB01              mov.l   10h+arg_C[sp], r1
  FFF600C9  F95601FF          mov.l   #-1, 4[r5]
  FFF600CD  6643              mov.l   #4, r3
  FFF600CF  7542FF            mov.l   #-1, r2
  FFF600D2  7F88              sstr.b
  FFF600D4  3F6908            rtsd    #20h, r6-r9 ; ' '
loc_FFF600D7:
  ; XREF IN: 0xFFF600C3(Code_Near_Jump)
  FFF600D7  6175              cmp     #7, r5
  FFF600D9  2111              bne.b   loc_FFF600EA  ; XREF OUT: 0xFFF600EA:loc_FFF600EA
  FFF600DB  AB0D              mov.l   10h+arg_10[sp], r5
  FFF600DD  AB81              mov.l   10h+arg_14[sp], r1
  FFF600DF  F95601FF          mov.l   #-1, 4[r5]
  FFF600E3  6643              mov.l   #4, r3
  FFF600E5  7542FF            mov.l   #-1, r2
  FFF600E8  7F88              sstr.b
loc_FFF600EA:
  ; XREF IN: 0xFFF600D9(Code_Near_Jump)
  FFF600EA  3F6908            rtsd    #20h, r6-r9
