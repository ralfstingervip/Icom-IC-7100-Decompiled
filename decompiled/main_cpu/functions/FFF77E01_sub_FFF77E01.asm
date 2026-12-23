; ============================================================================
; Function: sub_FFF77E01
; Address:  0xFFF77E01 - 0xFFF77EA6 (size=165 bytes, chunks=1)
; Callers (14):
;   <- 0xFFF60E8F (sub_FFF60E76) [Code_Near_Call]
;   <- 0xFFF61170 (sub_FFF610AE) [Code_Near_Call]
;   <- 0xFFF765A7 (sub_FFF76584) [Code_Near_Call]
;   <- 0xFFF7689A (sub_FFF76841) [Code_Near_Call]
;   <- 0xFFF783C5 (sub_FFF78395) [Code_Near_Call]
;   <- 0xFFF78661 (sub_FFF78653) [Code_Near_Call]
;   <- 0xFFF796C9 (sub_FFF796BD) [Code_Near_Call]
;   <- 0xFFF79706 (sub_FFF796FC) [Code_Near_Call]
;   <- 0xFFF797CD (sub_FFF797BA) [Code_Near_Call]
;   <- 0xFFF79898 (sub_FFF79885) [Code_Near_Call]
;   <- 0xFFF79B27 (sub_FFF79B1D) [Code_Near_Call]
;   <- 0xFFF7A26C (sub_FFF7A265) [Code_Near_Call]
;   <- 0xFFF7A31E (sub_FFF7A315) [Code_Near_Call]
;   <- 0xFFF7A689 (sub_FFF7A680) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7A588 (sub_FFF7A588) [Code_Near_Call]
; ============================================================================

sub_FFF77E01:
  ; XREF IN: 0xFFF60E8F(Code_Near_Call), 0xFFF61170(Code_Near_Call), 0xFFF765A7(Code_Near_Call), 0xFFF7689A(Code_Near_Call), 0xFFF783C5(Code_Near_Call), 0xFFF78661(Code_Near_Call), 0xFFF796C9(Code_Near_Call), 0xFFF79706(Code_Near_Call), ... (+6)
  FFF77E01  6E6A              pushm   r6-r10
  FFF77E03  7100F0            add     #-10h, sp, sp
  FFF77E06  EF12              mov.l   r1, r2
  FFF77E08  EF01              mov.l   sp, r1
  FFF77E0A  754310            mov.l   #10h, r3
  FFF77E0D  660A              mov.l   #0, r10
  FFF77E0F  05792700          bsr.a   sub_FFF7A588  ; XREF OUT: 0xFFF7A588:sub_FFF7A588
  FFF77E13  EFA9              mov.l   r10, r9
  FFF77E15  EFA6              mov.l   r10, r6
  FFF77E17  6101              cmp     #0, r1
  FFF77E19  3B8A00            bne.w   loc_FFF77EA3  ; XREF OUT: 0xFFF77EA3:loc_FFF77EA3
  FFF77E1C  FB82207FF8FF      mov.l   #byte_FFF87F20, r8; BE32 data -> 0xFFF9F9FC  ; XREF OUT: 0xFFF87F20:byte_FFF87F20
loc_FFF77E22:
  ; XREF IN: 0xFFF77E89(Code_Near_Jump)
  FFF77E22  EC81              mov.l   [r8], r1
  FFF77E24  6101              cmp     #0, r1
  FFF77E26  2079              beq.b   loc_FFF77E9F  ; XREF OUT: 0xFFF77E9F:loc_FFF77E9F
  FFF77E28  6602              mov.l   #0, r2
  FFF77E2A  FB36FF            mov.l   #-1, r3
  FFF77E2D  7F80              suntil.b
  FFF77E2F  FB76FE            mov.l   #-2, r7
  FFF77E32  4337              sub     r3, r7
  FFF77E34  EC81              mov.l   [r8], r1
  FFF77E36  717300            add     #0, r7, r3
  FFF77E39  1D                bne.s   loc_FFF77E3E  ; XREF OUT: 0xFFF77E3E:loc_FFF77E3E
  FFF77E3A  6604              mov.l   #0, r4
  FFF77E3C  2E0E              bra.b   loc_FFF77E4A  ; XREF OUT: 0xFFF77E4A:loc_FFF77E4A
loc_FFF77E3E:
  ; XREF IN: 0xFFF77E39(Code_Near_Jump)
  FFF77E3E  EF02              mov.l   sp, r2
  FFF77E40  7F83              scmpu
  FFF77E42  FCDB42            scgeu.l r4
  FFF77E45  FCDB55            scleu.l r5
  FFF77E48  4354              sub     r5, r4
loc_FFF77E4A:
  ; XREF IN: 0xFFF77E3C(Code_Near_Jump)
  FFF77E4A  6104              cmp     #0, r4
  FFF77E4C  2139              bne.b   loc_FFF77E85  ; XREF OUT: 0xFFF77E85:loc_FFF77E85
  FFF77E4E  FF2407            add     sp, r7, r4
  FFF77E51  2E12              bra.b   loc_FFF77E63  ; XREF OUT: 0xFFF77E63:loc_FFF77E63
loc_FFF77E53:
  ; XREF IN: 0xFFF77E68(Code_Near_Jump)
  FFF77E53  755339            cmp     #39h, r3 ; '9'
  FFF77E56  2A14              bgt.b   loc_FFF77E6A  ; XREF OUT: 0xFFF77E6A:loc_FFF77E6A
  FFF77E58  EF95              mov.l   r9, r5
  FFF77E5A  63A5              mul     #0Ah, r5
  FFF77E5C  4B35              add     r3, r5
  FFF77E5E  7159D0            add     #-30h, r5, r9
  FFF77E61  6214              add     #1, r4
loc_FFF77E63:
  ; XREF IN: 0xFFF77E51(Code_Near_Jump)
  FFF77E63  CC43              mov.b   [r4], r3
  FFF77E65  755330            cmp     #30h, r3 ; '0'
  FFF77E68  28EB              bge.b   loc_FFF77E53  ; XREF OUT: 0xFFF77E53:loc_FFF77E53
loc_FFF77E6A:
  ; XREF IN: 0xFFF77E56(Code_Near_Jump)
  FFF77E6A  755361            cmp     #61h, r3 ; 'a'
  FFF77E6D  290D              blt.b   loc_FFF77E7A  ; XREF OUT: 0xFFF77E7A:loc_FFF77E7A
  FFF77E6F  75536F            cmp     #6Fh, r3 ; 'o'
  FFF77E72  2A08              bgt.b   loc_FFF77E7A  ; XREF OUT: 0xFFF77E7A:loc_FFF77E7A
  FFF77E74  CC45              mov.b   [r4], r5
  FFF77E76  71569F            add     #-61h, r5, r6
  FFF77E79  0F                bra.s   loc_FFF77E80  ; XREF OUT: 0xFFF77E80:loc_FFF77E80
loc_FFF77E7A:
  ; XREF IN: 0xFFF77E6D(Code_Near_Jump), 0xFFF77E72(Code_Near_Jump)
  FFF77E7A  75532A            cmp     #2Ah, r3 ; '*'
  FFF77E7D  1D                bne.s   loc_FFF77E82  ; XREF OUT: 0xFFF77E82:loc_FFF77E82
  FFF77E7E  66F6              mov.l   #0Fh, r6
loc_FFF77E80:
  ; XREF IN: 0xFFF77E79(Code_Near_Jump)
  FFF77E80  884B              mov.b   1[r4], r3
loc_FFF77E82:
  ; XREF IN: 0xFFF77E7D(Code_Near_Jump)
  FFF77E82  6103              cmp     #0, r3
  FFF77E84  17                beq.s   loc_FFF77E8B  ; XREF OUT: 0xFFF77E8B:loc_FFF77E8B
loc_FFF77E85:
  ; XREF IN: 0xFFF77E4C(Code_Near_Jump)
  FFF77E85  6288              add     #8, r8
  FFF77E87  621A              add     #1, r10
  FFF77E89  2E99              bra.b   loc_FFF77E22  ; XREF OUT: 0xFFF77E22:loc_FFF77E22
loc_FFF77E8B:
  ; XREF IN: 0xFFF77E84(Code_Near_Jump)
  FFF77E8B  6C46              shll    #4, r6
  FFF77E8D  5BA3              movu.b  r10, r3
  FFF77E8F  7626F000          and     #0F0h, r6
  FFF77E93  64F9              and     #0Fh, r9
  FFF77E95  6C83              shll    #8, r3
  FFF77E97  FF5169            or      r6, r9, r1
  FFF77E9A  5731              or      r3, r1
  FFF77E9C  3F6A09            rtsd    #24h, r6-r10 ; '$'
loc_FFF77E9F:
  ; XREF IN: 0xFFF77E26(Code_Near_Jump)
  FFF77E9F  FB1AFAB9          mov.l   #-4606h, r1
loc_FFF77EA3:
  ; XREF IN: 0xFFF77E19(Code_Near_Jump)
  FFF77EA3  3F6A09            rtsd    #24h, r6-r10
