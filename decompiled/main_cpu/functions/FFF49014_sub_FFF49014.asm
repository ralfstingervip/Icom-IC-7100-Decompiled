; ============================================================================
; Function: sub_FFF49014
; Address:  0xFFF49014 - 0xFFF490CD (size=185 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF49110 (sub_FFF46DA1) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF480C4 (sub_FFF480C4) [Code_Near_Call]
;   -> 0xFFF48AE3 (sub_FFF48AE3) [Code_Near_Call]
;   -> 0xFFF4846B (sub_FFF4846B) [Code_Near_Call]
;   -> 0xFFF48551 (sub_FFF48551) [Code_Near_Call]
;   -> 0xFFF48938 (sub_FFF48938) [Code_Near_Call]
;   -> 0xFFF48926 (sub_FFF48926) [Code_Near_Call]
; ============================================================================

sub_FFF49014:
  ; XREF IN: 0xFFF49110(Code_Near_Call)
  FFF49014  6E68              pushm   r6-r8
  FFF49016  7100E8            add     #-18h, sp, sp
  FFF49019  5B28              movu.b  r2, r8
  FFF4901B  EF82              mov.l   r8, r2
  FFF4901D  EF16              mov.l   r1, r6
  FFF4901F  39A5F0            bsr.w   sub_FFF480C4  ; XREF OUT: 0xFFF480C4:sub_FFF480C4
  FFF49022  6617              mov.l   #1, r7
  FFF49024  6111              cmp     #1, r1
  FFF49026  3AA200            beq.w   loc_FFF490C8  ; XREF OUT: 0xFFF490C8:loc_FFF490C8
  FFF49029  6624              mov.l   #2, r4
  FFF4902B  EF01              mov.l   sp, r1
  FFF4902D  EF43              mov.l   r4, r3
  FFF4902F  EF62              mov.l   r6, r2
  FFF49031  39B2FA            bsr.w   sub_FFF48AE3  ; XREF OUT: 0xFFF48AE3:sub_FFF48AE3
  FFF49034  710104            add     #18h+var_14, sp, r1
  FFF49037  6624              mov.l   #2, r4
  FFF49039  6633              mov.l   #3, r3
  FFF4903B  EF62              mov.l   r6, r2
  FFF4903D  39A6FA            bsr.w   sub_FFF48AE3  ; XREF OUT: 0xFFF48AE3:sub_FFF48AE3
  FFF49040  6644              mov.l   #4, r4
  FFF49042  710108            add     #18h+var_10, sp, r1
  FFF49045  EF43              mov.l   r4, r3
  FFF49047  EF62              mov.l   r6, r2
  FFF49049  399AFA            bsr.w   sub_FFF48AE3  ; XREF OUT: 0xFFF48AE3:sub_FFF48AE3
  FFF4904C  71030C            add     #18h+var_C, sp, r3
  FFF4904F  6612              mov.l   #1, r2
  FFF49051  EF61              mov.l   r6, r1
  FFF49053  3918F4            bsr.w   sub_FFF4846B  ; XREF OUT: 0xFFF4846B:sub_FFF4846B
  FFF49056  6101              cmp     #0, r1
  FFF49058  2170              bne.b   loc_FFF490C8  ; XREF OUT: 0xFFF490C8:loc_FFF490C8
  FFF4905A  EF03              mov.l   sp, r3
  FFF4905C  710204            add     #18h+var_14, sp, r2
  FFF4905F  710108            add     #18h+var_10, sp, r1
  FFF49062  39EFF4            bsr.w   sub_FFF48551  ; XREF OUT: 0xFFF48551:sub_FFF48551
  FFF49065  6101              cmp     #0, r1
  FFF49067  2161              bne.b   loc_FFF490C8  ; XREF OUT: 0xFFF490C8:loc_FFF490C8
  FFF49069  FB52140B0000      mov.l   #byte_B14, r5  ; XREF OUT: 0x00000B14:byte_B14
  FFF4906F  C005              mov.b   18h+var_18[sp], [r5]
  FFF49071  C5050101          mov.b   18h+var_17[sp], 1[r5]
  FFF49075  C5050402          mov.b   18h+var_14[sp], 2[r5]
  FFF49079  C5050503          mov.b   18h+var_13[sp], 3[r5]
  FFF4907D  C5050A04          mov.b   18h+var_E[sp], 4[r5]
  FFF49081  C5050B05          mov.b   18h+var_D[sp], 5[r5]
  FFF49085  FB121A0B0000      mov.l   #byte_B1A, r1  ; XREF OUT: 0x00000B1A:byte_B1A
  FFF4908B  71020C            add     #18h+var_C, sp, r2
  FFF4908E  6663              mov.l   #6, r3
  FFF49090  7F8F              smovf
  FFF49092  71020C            add     #18h+var_C, sp, r2
  FFF49095  FB12140B0000      mov.l   #byte_B14, r1  ; XREF OUT: 0x00000B14:byte_B14
  FFF4909B  6604              mov.l   #0, r4
  FFF4909D  EF83              mov.l   r8, r3
  FFF4909F  3999F8            bsr.w   sub_FFF48938  ; XREF OUT: 0xFFF48938:sub_FFF48938
  FFF490A2  3984F8            bsr.w   sub_FFF48926  ; XREF OUT: 0xFFF48926:sub_FFF48926
  FFF490A5  FB4237E40000      mov.l   #byte_E437, r4  ; XREF OUT: 0x0000E437:byte_E437
  FFF490AB  FB32AE390000      mov.l   #byte_39AE, r3  ; XREF OUT: 0x000039AE:byte_39AE
  FFF490B1  F84400            mov.b   #0, [r4]
  FFF490B4  B4B4              movu.b  12h[r3], r4
  FFF490B6  FDDB45            shll    #1Bh, r4, r5
  FFF490B9  69E5              shlr    #1Eh, r5
  FFF490BB  5B55              movu.b  r5, r5
  FFF490BD  6125              cmp     #2, r5
  FFF490BF  1F                bne.s   loc_FFF490C6  ; XREF OUT: 0xFFF490C6:loc_FFF490C6
  FFF490C0  7624E700          and     #0E7h, r4
  FFF490C4  84B4              mov.b   r4, 12h[r3]
loc_FFF490C6:
  ; XREF IN: 0xFFF490BF(Code_Near_Jump)
  FFF490C6  6607              mov.l   #0, r7
loc_FFF490C8:
  ; XREF IN: 0xFFF49026(Code_Near_Jump), 0xFFF49058(Code_Near_Jump), 0xFFF49067(Code_Near_Jump)
  FFF490C8  EF71              mov.l   r7, r1
  FFF490CA  3F6809            rtsd    #24h, r6-r8
