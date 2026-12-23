; ============================================================================
; Function: sub_FFF36FF1
; Address:  0xFFF36FF1 - 0xFFF370FC (size=267 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0FD8F (sub_FFF0FD73) [Code_Near_Call]
;   <- 0xFFF3732D (sub_FFF372A8) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF36EFA (sub_FFF36EFA) [Code_Near_Call]
;   -> 0xFFF1B47B (sub_FFF1B47B) [Code_Near_Call]
;   -> 0xFFF36F2F (sub_FFF36F2F) [Code_Near_Call]
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Call]
; ============================================================================

sub_FFF36FF1:
  ; XREF IN: 0xFFF0FD8F(Code_Near_Call), 0xFFF3732D(Code_Near_Call)
  FFF36FF1  6E6C              pushm   r6-r12
  FFF36FF3  6040              sub     #4, sp
  FFF36FF5  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF36FFB  5845              movu.b  [r4], r5
  FFF36FFD  FB8204FEF7FF      mov.l   #unk_FFF7FE04, r8  ; XREF OUT: 0xFFF7FE04:unk_FFF7FE04
  FFF37003  751530            mul     #30h, r5 ; '0'
  FFF37006  4B58              add     r5, r8
  FFF37008  ED8508            mov.l   20h[r8], r5
  FFF3700B  5B17              movu.b  r1, r7
  FFF3700D  6609              mov.l   #0, r9
  FFF3700F  6105              cmp     #0, r5
  FFF37011  3AE600            beq.w   loc_FFF370F7  ; XREF OUT: 0xFFF370F7:loc_FFF370F7
  FFF37014  585A              movu.b  [r5], r10
  FFF37016  FBC2AC070000      mov.l   #byte_7AC, r12  ; XREF OUT: 0x000007AC:byte_7AC
  FFF3701C  59C102            movu.b  2[r12], r1
  FFF3701F  C30A              mov.b   r10, 4+var_4[sp]
  FFF37021  39D9FE            bsr.w   sub_FFF36EFA  ; XREF OUT: 0xFFF36EFA:sub_FFF36EFA
  FFF37024  FD748104          div     #4, r1
  FFF37028  EF16              mov.l   r1, r6
  FFF3702A  5801              movu.b  4+var_4[sp], r1
  FFF3702C  5B6B              movu.b  r6, r11
  FFF3702E  39CCFE            bsr.w   sub_FFF36EFA  ; XREF OUT: 0xFFF36EFA:sub_FFF36EFA
  FFF37031  FD748104          div     #4, r1
  FFF37035  5B11              movu.b  r1, r1
  FFF37037  471B              cmp     r1, r11
  FFF37039  2040              beq.b   loc_FFF37079  ; XREF OUT: 0xFFF37079:loc_FFF37079
  FFF3703B  C1C002            mov.b   2[r12], 4+var_4[sp]
  FFF3703E  6107              cmp     #0, r7
  FFF37040  2150              bne.b   loc_FFF37090  ; XREF OUT: 0xFFF37090:loc_FFF37090
  FFF37042  EF06              mov.l   sp, r6
  FFF37044  598301            movu.b  1[r8], r3
loc_FFF37047:
  ; XREF IN: 0xFFF37075(Code_Near_Jump)
  FFF37047  6040              sub     #4, sp
  FFF37049  5882              movu.b  [r8], r2
  FFF3704B  F80400            mov.b   #0, 8+var_8[sp]
  FFF3704E  6614              mov.l   #1, r4
  FFF37050  EF61              mov.l   r6, r1
  FFF37052  052944FE          bsr.a   sub_FFF1B47B  ; XREF OUT: 0xFFF1B47B:sub_FFF1B47B
  FFF37056  6240              add     #4, sp
  FFF37058  EF17              mov.l   r1, r7
  FFF3705A  5801              movu.b  4+var_4[sp], r1
  FFF3705C  399EFE            bsr.w   sub_FFF36EFA  ; XREF OUT: 0xFFF36EFA:sub_FFF36EFA
  FFF3705F  FD748104          div     #4, r1
  FFF37063  5B15              movu.b  r1, r5
  FFF37065  475B              cmp     r5, r11
  FFF37067  11                beq.s   loc_FFF37070  ; XREF OUT: 0xFFF37070:loc_FFF37070
  FFF37068  5805              movu.b  4+var_4[sp], r5
  FFF3706A  6015              sub     #1, r5
  FFF3706C  C305              mov.b   r5, 4+var_4[sp]
  FFF3706E  2E22              bra.b   loc_FFF37090  ; XREF OUT: 0xFFF37090:loc_FFF37090
loc_FFF37070:
  ; XREF IN: 0xFFF37067(Code_Near_Jump)
  FFF37070  598301            movu.b  1[r8], r3
  FFF37073  4403              cmp     4+var_4[sp], r3
  FFF37075  21D2              bne.b   loc_FFF37047  ; XREF OUT: 0xFFF37047:loc_FFF37047
  FFF37077  2E19              bra.b   loc_FFF37090  ; XREF OUT: 0xFFF37090:loc_FFF37090
loc_FFF37079:
  ; XREF IN: 0xFFF37039(Code_Near_Jump)
  FFF37079  6040              sub     #4, sp
  FFF3707B  598301            movu.b  1[r8], r3
  FFF3707E  5882              movu.b  [r8], r2
  FFF37080  F80400            mov.b   #0, 8+var_8[sp]
  FFF37083  710104            add     #8+var_4, sp, r1
  FFF37086  EF74              mov.l   r7, r4
  FFF37088  05F343FE          bsr.a   sub_FFF1B47B  ; XREF OUT: 0xFFF1B47B:sub_FFF1B47B
  FFF3708C  6240              add     #4, sp
  FFF3708E  EF17              mov.l   r1, r7
loc_FFF37090:
  ; XREF IN: 0xFFF37040(Code_Near_Jump), 0xFFF3706E(Code_Near_Jump), 0xFFF37077(Code_Near_Jump)
  FFF37090  EF06              mov.l   sp, r6
  FFF37092  2E18              bra.b   loc_FFF370AA  ; XREF OUT: 0xFFF370AA:loc_FFF370AA
loc_FFF37094:
  ; XREF IN: 0xFFF370B3(Code_Near_Jump)
  FFF37094  6040              sub     #4, sp
  FFF37096  598301            movu.b  1[r8], r3
  FFF37099  5882              movu.b  [r8], r2
  FFF3709B  F80400            mov.b   #0, 8+var_8[sp]
  FFF3709E  EF74              mov.l   r7, r4
  FFF370A0  EF61              mov.l   r6, r1
  FFF370A2  05D943FE          bsr.a   sub_FFF1B47B  ; XREF OUT: 0xFFF1B47B:sub_FFF1B47B
  FFF370A6  6240              add     #4, sp
  FFF370A8  EF17              mov.l   r1, r7
loc_FFF370AA:
  ; XREF IN: 0xFFF37092(Code_Near_Jump)
  FFF370AA  ED8505            mov.l   14h[r8], r5
  FFF370AD  5801              movu.b  4+var_4[sp], r1
  FFF370AF  7F15              jsr     r5
  FFF370B1  6101              cmp     #0, r1
  FFF370B3  21E1              bne.b   loc_FFF37094  ; XREF OUT: 0xFFF37094:loc_FFF37094
  FFF370B5  5803              movu.b  4+var_4[sp], r3
  FFF370B7  47A3              cmp     r10, r3
  FFF370B9  203E              beq.b   loc_FFF370F7  ; XREF OUT: 0xFFF370F7:loc_FFF370F7
  FFF370BB  ED8508            mov.l   20h[r8], r5
  FFF370BE  C353              mov.b   r3, [r5]
  FFF370C0  ED8409            mov.l   24h[r8], r4
  FFF370C3  6104              cmp     #0, r4
  FFF370C5  16                beq.s   loc_FFF370CB  ; XREF OUT: 0xFFF370CB:loc_FFF370CB
  FFF370C6  ED8508            mov.l   20h[r8], r5
  FFF370C9  C054              mov.b   [r5], [r4]
loc_FFF370CB:
  ; XREF IN: 0xFFF370C5(Code_Near_Jump)
  FFF370CB  5801              movu.b  4+var_4[sp], r1
  FFF370CD  392DFE            bsr.w   sub_FFF36EFA  ; XREF OUT: 0xFFF36EFA:sub_FFF36EFA
  FFF370D0  FD748104          div     #4, r1
  FFF370D4  5B15              movu.b  r1, r5
  FFF370D6  475B              cmp     r5, r11
  FFF370D8  2010              beq.b   loc_FFF370E8  ; XREF OUT: 0xFFF370E8:loc_FFF370E8
  FFF370DA  5801              movu.b  4+var_4[sp], r1
  FFF370DC  3953FE            bsr.w   sub_FFF36F2F  ; XREF OUT: 0xFFF36F2F:sub_FFF36F2F
  FFF370DF  C7C102            mov.b   r1, 2[r12]
  FFF370E2  6621              mov.l   #2, r1
  FFF370E4  057516FF          bsr.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
loc_FFF370E8:
  ; XREF IN: 0xFFF370D8(Code_Near_Jump)
  FFF370E8  ED8504            mov.l   10h[r8], r5
  FFF370EB  6619              mov.l   #1, r9
  FFF370ED  7F15              jsr     r5
  FFF370EF  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF370F5  F054              bset    #4, [r5].b
loc_FFF370F7:
  ; XREF IN: 0xFFF37011(Code_Near_Jump), 0xFFF370B9(Code_Near_Jump)
  FFF370F7  EF91              mov.l   r9, r1
  FFF370F9  3F6C08            rtsd    #20h, r6-r12
