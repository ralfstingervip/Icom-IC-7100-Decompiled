; ============================================================================
; Function: sub_FFF4C53A
; Address:  0xFFF4C53A - 0xFFF4C5BE (size=132 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3854A (sub_FFF38548) [Code_Near_Jump]
;   <- 0xFFF38560 (sub_FFF3854E) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Call]
;   -> 0xFFF4F9DB (sub_FFF4F9DB) [Code_Near_Call]
;   -> 0xFFF5AE35 (sub_FFF5AE35) [Code_Near_Call]
;   -> 0xFFF53F50 (sub_FFF53F50) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
;   -> 0xFFF53BCF (sub_FFF53BCF) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
; ============================================================================

sub_FFF4C53A:
  ; XREF IN: 0xFFF3854A(Code_Near_Jump), 0xFFF38560(Code_Near_Call)
  FFF4C53A  6E68              pushm   r6-r8
  FFF4C53C  7100EC            add     #-14h, sp, sp
  FFF4C53F  5B18              movu.b  r1, r8
  FFF4C541  05F323FF          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF4C545  05CD24FF          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF4C549  FB22D0D50000      mov.l   #byte_D5D0, r2  ; XREF OUT: 0x0000D5D0:byte_D5D0
  FFF4C54F  EF01              mov.l   sp, r1
  FFF4C551  051CB600          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF4C555  710108            add     #14h+var_C, sp, r1
  FFF4C558  6683              mov.l   #8, r3
  FFF4C55A  754220            mov.l   #20h, r2 ; ' '
  FFF4C55D  6617              mov.l   #1, r7
  FFF4C55F  7F88              sstr.b
  FFF4C561  057A3400          bsr.a   sub_FFF4F9DB  ; XREF OUT: 0xFFF4F9DB:sub_FFF4F9DB
  FFF4C565  A101              mov.l   r1, 14h+var_4[sp]
  FFF4C567  B406              movu.b  14h+var_4[sp], r6
  FFF4C569  6116              cmp     #1, r6
  FFF4C56B  210D              bne.b   loc_FFF4C578  ; XREF OUT: 0xFFF4C578:loc_FFF4C578
  FFF4C56D  BA0D              movu.w  14h+var_2[sp], r5
  FFF4C56F  710108            add     #14h+var_C, sp, r1
  FFF4C572  5B52              movu.b  r5, r2
  FFF4C574  05C1E800          bsr.a   sub_FFF5AE35  ; XREF OUT: 0xFFF5AE35:sub_FFF5AE35
loc_FFF4C578:
  ; XREF IN: 0xFFF4C56B(Code_Near_Jump)
  FFF4C578  05D87900          bsr.a   sub_FFF53F50  ; XREF OUT: 0xFFF53F50:sub_FFF53F50
  FFF4C57C  6101              cmp     #0, r1
  FFF4C57E  210E              bne.b   loc_FFF4C58C  ; XREF OUT: 0xFFF4C58C:loc_FFF4C58C
  FFF4C580  6108              cmp     #0, r8
  FFF4C582  2023              beq.b   loc_FFF4C5A5  ; XREF OUT: 0xFFF4C5A5:loc_FFF4C5A5
  FFF4C584  6603              mov.l   #0, r3
  FFF4C586  6612              mov.l   #1, r2
  FFF4C588  6631              mov.l   #3, r1
  FFF4C58A  2E17              bra.b   loc_FFF4C5A1  ; XREF OUT: 0xFFF4C5A1:loc_FFF4C5A1
loc_FFF4C58C:
  ; XREF IN: 0xFFF4C57E(Code_Near_Jump)
  FFF4C58C  6116              cmp     #1, r6
  FFF4C58E  211B              bne.b   loc_FFF4C5A9  ; XREF OUT: 0xFFF4C5A9:loc_FFF4C5A9
  FFF4C590  B18D              movu.b  14h+var_D[sp], r5
  FFF4C592  45050F            cmp     14h+var_5[sp], r5
  FFF4C595  2114              bne.b   loc_FFF4C5A9  ; XREF OUT: 0xFFF4C5A9:loc_FFF4C5A9
  FFF4C597  6108              cmp     #0, r8
  FFF4C599  200C              beq.b   loc_FFF4C5A5  ; XREF OUT: 0xFFF4C5A5:loc_FFF4C5A5
  FFF4C59B  6603              mov.l   #0, r3
  FFF4C59D  6612              mov.l   #1, r2
  FFF4C59F  6621              mov.l   #2, r1
loc_FFF4C5A1:
  ; XREF IN: 0xFFF4C58A(Code_Near_Jump)
  FFF4C5A1  050D4AFC          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
loc_FFF4C5A5:
  ; XREF IN: 0xFFF4C582(Code_Near_Jump), 0xFFF4C599(Code_Near_Jump)
  FFF4C5A5  6627              mov.l   #2, r7
  FFF4C5A7  2E12              bra.b   loc_FFF4C5B9  ; XREF OUT: 0xFFF4C5B9:loc_FFF4C5B9
loc_FFF4C5A9:
  ; XREF IN: 0xFFF4C58E(Code_Near_Jump), 0xFFF4C595(Code_Near_Jump)
  FFF4C5A9  6108              cmp     #0, r8
  FFF4C5AB  200E              beq.b   loc_FFF4C5B9  ; XREF OUT: 0xFFF4C5B9:loc_FFF4C5B9
  FFF4C5AD  EF01              mov.l   sp, r1
  FFF4C5AF  6642              mov.l   #4, r2
  FFF4C5B1  051E7600          bsr.a   sub_FFF53BCF  ; XREF OUT: 0xFFF53BCF:sub_FFF53BCF
  FFF4C5B5  0529AEFE          bsr.a   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
loc_FFF4C5B9:
  ; XREF IN: 0xFFF4C5A7(Code_Near_Jump), 0xFFF4C5AB(Code_Near_Jump)
  FFF4C5B9  EF71              mov.l   r7, r1
  FFF4C5BB  3F6808            rtsd    #20h, r6-r8
