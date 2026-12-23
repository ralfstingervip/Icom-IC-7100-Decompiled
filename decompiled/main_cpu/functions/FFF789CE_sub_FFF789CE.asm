; ============================================================================
; Function: sub_FFF789CE
; Address:  0xFFF789CE - 0xFFF78A9E (size=208 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF78B57 (sub_FFF78A9E) [Code_Near_Call]
;   <- 0xFFF78CD7 (sub_FFF78C7E) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF78782 (sub_FFF78782) [Code_Near_Call]
;   -> 0xFFF7804D (sub_FFF7804D) [Code_Near_Call]
;   -> 0xFFF77628 (sub_FFF77628) [Code_Near_Call]
; ============================================================================

sub_FFF789CE:
  ; XREF IN: 0xFFF78B57(Code_Near_Call), 0xFFF78CD7(Code_Near_Call)
  FFF789CE  6E6A              pushm   r6-r10
  FFF789D0  7100F0            add     #-10h, sp, sp
  FFF789D3  710504            add     #10h+var_C, sp, r5
  FFF789D6  EF47              mov.l   r4, r7
  FFF789D8  EF39              mov.l   r3, r9
  FFF789DA  EF28              mov.l   r2, r8
  FFF789DC  E301              mov.l   r1, 10h+var_10[sp]
  FFF789DE  3E0300            mov.l   #0, 10h+var_4[sp]
  FFF789E1  7EA5              push.l  r5
  FFF789E3  AB03              mov.l   14h+arg_4[sp], r3
  FFF789E5  71040C            add     #14h+var_8, sp, r4
  FFF789E8  710104            add     #14h+var_10, sp, r1
  FFF789EB  6622              mov.l   #2, r2
  FFF789ED  3995FD            bsr.w   sub_FFF78782  ; XREF OUT: 0xFFF78782:sub_FFF78782
  FFF789F0  6240              add     #4, sp
  FFF789F2  711600            add     #0, r1, r6
  FFF789F5  3BA400            bne.w   loc_FFF78A99  ; XREF OUT: 0xFFF78A99:loc_FFF78A99
  FFF789F8  A884              mov.l   10h+var_8[sp], r4
  FFF789FA  EF0A              mov.l   sp, r10
  FFF789FC  A8C5              mov.l   8[r4], r5
  FFF789FE  6215              add     #1, r5
  FFF78A00  A0C5              mov.l   r5, 8[r4]
  FFF78A02  2E5B              bra.b   loc_FFF78A5D  ; XREF OUT: 0xFFF78A5D:loc_FFF78A5D
loc_FFF78A04:
  ; XREF IN: 0xFFF78A61(Code_Near_Jump)
  FFF78A04  A915              mov.l   10h[r1], r5
  FFF78A06  ED0E0D            mov.l   10h+arg_C[sp], r14
  FFF78A09  ED5F07            mov.l   1Ch[r5], r15
  FFF78A0C  7EAE              push.l  r14
  FFF78A0E  710E10            add     #14h+var_4, sp, r14
  FFF78A11  7EAE              push.l  r14
  FFF78A13  ED0E0C            mov.l   18h+arg_0[sp], r14
  FFF78A16  7EAE              push.l  r14
  FFF78A18  7EA7              push.l  r7
  FFF78A1A  7EA9              push.l  r9
  FFF78A1C  A982              mov.l   24h+var_C[sp], r2
  FFF78A1E  EF84              mov.l   r8, r4
  FFF78A20  EFA3              mov.l   r10, r3
  FFF78A22  7F1F              jsr     r15
  FFF78A24  710014            add     #14h, sp, sp
  FFF78A27  EF16              mov.l   r1, r6
  FFF78A29  6121              cmp     #2, r1
  FFF78A2B  2138              bne.b   loc_FFF78A63  ; XREF OUT: 0xFFF78A63:loc_FFF78A63
  FFF78A2D  A884              mov.l   10h+var_8[sp], r4
  FFF78A2F  A8C5              mov.l   8[r4], r5
  FFF78A31  6015              sub     #1, r5
  FFF78A33  A0C5              mov.l   r5, 8[r4]
  FFF78A35  A889              mov.l   10h+var_4[sp], r1
  FFF78A37  B81D              movu.w  2[r1], r5
  FFF78A39  7C45              btst    #4, r5
  FFF78A3B  2013              beq.b   loc_FFF78A4E  ; XREF OUT: 0xFFF78A4E:loc_FFF78A4E
  FFF78A3D  A884              mov.l   10h+var_8[sp], r4
  FFF78A3F  AB4D              mov.l   34h[r4], r5
  FFF78A41  A00D              mov.l   r5, 10h+var_C[sp]
  FFF78A43  AB5C              mov.l   34h[r5], r4
  FFF78A45  A084              mov.l   r4, 10h+var_8[sp]
  FFF78A47  A8C5              mov.l   8[r4], r5
  FFF78A49  6215              add     #1, r5
  FFF78A4B  A0C5              mov.l   r5, 8[r4]
  FFF78A4D  09                bra.s   loc_FFF78A56  ; XREF OUT: 0xFFF78A56:loc_FFF78A56
loc_FFF78A4E:
  ; XREF IN: 0xFFF78A3B(Code_Near_Jump)
  FFF78A4E  39FFF5            bsr.w   sub_FFF7804D  ; XREF OUT: 0xFFF7804D:sub_FFF7804D
  FFF78A51  A081              mov.l   r1, 10h+var_8[sp]
  FFF78A53  3E0100            mov.l   #0, 10h+var_C[sp]
loc_FFF78A56:
  ; XREF IN: 0xFFF78A4D(Code_Near_Jump)
  FFF78A56  A889              mov.l   10h+var_4[sp], r1
  FFF78A58  6622              mov.l   #2, r2
  FFF78A5A  39CEEB            bsr.w   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
loc_FFF78A5D:
  ; XREF IN: 0xFFF78A02(Code_Near_Jump)
  FFF78A5D  A881              mov.l   10h+var_8[sp], r1
  FFF78A5F  6101              cmp     #0, r1
  FFF78A61  21A3              bne.b   loc_FFF78A04  ; XREF OUT: 0xFFF78A04:loc_FFF78A04
loc_FFF78A63:
  ; XREF IN: 0xFFF78A2B(Code_Near_Jump)
  FFF78A63  A885              mov.l   10h+var_8[sp], r5
  FFF78A65  6105              cmp     #0, r5
  FFF78A67  1F                bne.s   loc_FFF78A6E  ; XREF OUT: 0xFFF78A6E:loc_FFF78A6E
  FFF78A68  FB6AFDB9          mov.l   #-4603h, r6
  FFF78A6C  2E22              bra.b   loc_FFF78A8E  ; XREF OUT: 0xFFF78A8E:loc_FFF78A8E
loc_FFF78A6E:
  ; XREF IN: 0xFFF78A67(Code_Near_Jump)
  FFF78A6E  6106              cmp     #0, r6
  FFF78A70  200E              beq.b   loc_FFF78A7E  ; XREF OUT: 0xFFF78A7E:loc_FFF78A7E
  FFF78A72  7606F6B9          cmp     #-460Ah, r6
  FFF78A76  2118              bne.b   loc_FFF78A8E  ; XREF OUT: 0xFFF78A8E:loc_FFF78A8E
  FFF78A78  A88D              mov.l   10h+var_4[sp], r5
  FFF78A7A  6105              cmp     #0, r5
  FFF78A7C  2012              beq.b   loc_FFF78A8E  ; XREF OUT: 0xFFF78A8E:loc_FFF78A8E
loc_FFF78A7E:
  ; XREF IN: 0xFFF78A70(Code_Near_Jump)
  FFF78A7E  AB05              mov.l   10h+arg_8[sp], r5
  FFF78A80  6105              cmp     #0, r5
  FFF78A82  15                beq.s   loc_FFF78A87  ; XREF OUT: 0xFFF78A87:loc_FFF78A87
  FFF78A83  E10503            mov.l   10h+var_4[sp], [r5]
  FFF78A86  08                bra.s   loc_FFF78A8E  ; XREF OUT: 0xFFF78A8E:loc_FFF78A8E
loc_FFF78A87:
  ; XREF IN: 0xFFF78A82(Code_Near_Jump)
  FFF78A87  A889              mov.l   10h+var_4[sp], r1
  FFF78A89  6622              mov.l   #2, r2
  FFF78A8B  399DEB            bsr.w   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
loc_FFF78A8E:
  ; XREF IN: 0xFFF78A6C(Code_Near_Jump), 0xFFF78A76(Code_Near_Jump), 0xFFF78A7C(Code_Near_Jump), 0xFFF78A86(Code_Near_Jump)
  FFF78A8E  A884              mov.l   10h+var_8[sp], r4
  FFF78A90  6104              cmp     #0, r4
  FFF78A92  17                beq.s   loc_FFF78A99  ; XREF OUT: 0xFFF78A99:loc_FFF78A99
  FFF78A93  A8C5              mov.l   8[r4], r5
  FFF78A95  6015              sub     #1, r5
  FFF78A97  A0C5              mov.l   r5, 8[r4]
loc_FFF78A99:
  ; XREF IN: 0xFFF789F5(Code_Near_Jump), 0xFFF78A92(Code_Near_Jump)
  FFF78A99  EF61              mov.l   r6, r1
  FFF78A9B  3F6A09            rtsd    #24h, r6-r10
