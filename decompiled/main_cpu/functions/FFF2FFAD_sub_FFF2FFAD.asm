; ============================================================================
; Function: sub_FFF2FFAD
; Address:  0xFFF2FFAD - 0xFFF3006C (size=191 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF11627 (sub_FFF11420) [Code_Near_Call]
;   <- 0xFFF30691 (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF30DDD (sub_FFF30BDD) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF5CBFC (sub_FFF5CBFC) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EA44: '(--:--)'
; ============================================================================

sub_FFF2FFAD:
  ; XREF IN: 0xFFF11627(Code_Near_Call), 0xFFF30691(Code_Near_Call), 0xFFF30DDD(Code_Near_Call)
  FFF2FFAD  6E68              pushm   r6-r8
  FFF2FFAF  7100F0            add     #-10h, sp, sp
  FFF2FFB2  B0AD              movu.b  3[r2], r5
  FFF2FFB4  EF26              mov.l   r2, r6
  FFF2FFB6  EF18              mov.l   r1, r8
  FFF2FFB8  6607              mov.l   #0, r7
  FFF2FFBA  7555FF            cmp     #-1, r5
  FFF2FFBD  13                beq.s   loc_FFF2FFC0  ; XREF OUT: 0xFFF2FFC0:loc_FFF2FFC0
  FFF2FFBE  6617              mov.l   #1, r7
loc_FFF2FFC0:
  ; XREF IN: 0xFFF2FFBD(Code_Near_Jump)
  FFF2FFC0  F8090101          mov.w   #101h, 10h+var_10[sp]
  FFF2FFC4  3C0232            mov.b   #32h, 10h+var_E[sp] ; '2'
  FFF2FFC7  C5600103          mov.b   1[r6], 10h+var_D[sp]
  FFF2FFCB  C5600204          mov.b   2[r6], 10h+var_C[sp]
  FFF2FFCF  FB5238C30000      mov.l   #byte_C338, r5  ; XREF OUT: 0x0000C338:byte_C338
  FFF2FFD5  DC55              mov.w   [r5], r5
  FFF2FFD7  C5600305          mov.b   3[r6], 10h+var_B[sp]
  FFF2FFDB  6355              mul     #5, r5
  FFF2FFDD  6040              sub     #4, sp
  FFF2FFDF  D305              mov.w   r5, 14h+var_14[sp]
  FFF2FFE1  710407            add     #14h+var_D, sp, r4
  FFF2FFE4  710304            add     #14h+var_10, sp, r3
  FFF2FFE7  71020F            add     #14h+var_5, sp, r2
  FFF2FFEA  71010C            add     #14h+var_8, sp, r1
  FFF2FFED  050FCC02          bsr.a   sub_FFF5CBFC  ; XREF OUT: 0xFFF5CBFC:sub_FFF5CBFC
  FFF2FFF1  6240              add     #4, sp
  FFF2FFF3  B06D              movu.b  1[r6], r5
  FFF2FFF5  7555FF            cmp     #-1, r5
  FFF2FFF8  2065              beq.b   loc_FFF3005D  ; XREF OUT: 0xFFF3005D:loc_FFF3005D
  FFF2FFFA  B0E5              movu.b  2[r6], r5
  FFF2FFFC  7555FF            cmp     #-1, r5
  FFF2FFFF  205E              beq.b   loc_FFF3005D  ; XREF OUT: 0xFFF3005D:loc_FFF3005D
  FFF30001  718601            add     #1, r8, r6
  FFF30004  F88428            mov.b   #28h, [r8] ; '('
  FFF30007  71020B            add     #10h+var_5, sp, r2
  FFF3000A  6613              mov.l   #1, r3
  FFF3000C  EF61              mov.l   r6, r1
  FFF3000E  05C4ACFE          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF30012  5865              movu.b  [r6], r5
  FFF30014  755530            cmp     #30h, r5 ; '0'
  FFF30017  1F                bne.s   loc_FFF3001E  ; XREF OUT: 0xFFF3001E:loc_FFF3001E
  FFF30018  B06D              movu.b  1[r6], r5
  FFF3001A  FD2065            mov.b   r5, [r6+]
  FFF3001D  0B                bra.s   loc_FFF30020  ; XREF OUT: 0xFFF30020:loc_FFF30020
loc_FFF3001E:
  ; XREF IN: 0xFFF30017(Code_Near_Jump)
  FFF3001E  6226              add     #2, r6
loc_FFF30020:
  ; XREF IN: 0xFFF3001D(Code_Near_Jump)
  FFF30020  75453A            mov.l   #3Ah, r5 ; ':'
  FFF30023  FD2065            mov.b   r5, [r6+]
  FFF30026  71020C            add     #10h+var_4, sp, r2
  FFF30029  6613              mov.l   #1, r3
  FFF3002B  EF61              mov.l   r6, r1
  FFF3002D  05A5ACFE          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF30031  6226              add     #2, r6
  FFF30033  6107              cmp     #0, r7
  FFF30035  2015              beq.b   loc_FFF3004A  ; XREF OUT: 0xFFF3004A:loc_FFF3004A
  FFF30037  75453A            mov.l   #3Ah, r5 ; ':'
  FFF3003A  FD2065            mov.b   r5, [r6+]
  FFF3003D  71020D            add     #10h+var_3, sp, r2
  FFF30040  6613              mov.l   #1, r3
  FFF30042  EF61              mov.l   r6, r1
  FFF30044  058EACFE          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF30048  6226              add     #2, r6
loc_FFF3004A:
  ; XREF IN: 0xFFF30035(Code_Near_Jump)
  FFF3004A  F86429            mov.b   #29h, [r6] ; ')'
  FFF3004D  66F4              mov.l   #0Fh, r4
  FFF3004F  754330            mov.l   #30h, r3 ; '0'
  FFF30052  66A2              mov.l   #0Ah, r2
  FFF30054  EF81              mov.l   r8, r1
  FFF30056  05FD7FFF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF3005A  3F6807            rtsd    #1Ch, r6-r8
loc_FFF3005D:
  ; XREF IN: 0xFFF2FFF8(Code_Near_Jump), 0xFFF2FFFF(Code_Near_Jump)
  FFF3005D  FB2244EAF9FF      mov.l   #asc_FFF9EA44, r2; "(--:--)"  ; XREF OUT: 0xFFF9EA44:asc_FFF9EA44
  FFF30063  6673              mov.l   #7, r3
  FFF30065  EF81              mov.l   r8, r1
  FFF30067  7F8F              smovf
  FFF30069  3F6807            rtsd    #1Ch, r6-r8
