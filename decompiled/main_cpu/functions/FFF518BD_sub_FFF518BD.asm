; ============================================================================
; Function: sub_FFF518BD
; Address:  0xFFF518BD - 0xFFF5192B (size=110 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF5099A (sub_FFF50991) [Code_Near_Call]
;   <- 0xFFF50DA4 (sub_FFF50D34) [Code_Near_Call]
;   <- 0xFFF50E58 (sub_FFF50E1C) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF4D0DD (sub_FFF4D0DD) [Code_Near_Call]
;   -> 0xFFF4D1EF (sub_FFF4D1EF) [Code_Near_Call]
;   -> 0xFFF4F9DB (sub_FFF4F9DB) [Code_Near_Call]
;   -> 0xFFF58D65 (sub_FFF58D65) [Code_Near_Call]
;   -> 0xFFF58F53 (sub_FFF58F53) [Code_Near_Call]
;   -> 0xFFF4D22C (sub_FFF4D22C) [Code_Near_Call]
; ============================================================================

sub_FFF518BD:
  ; XREF IN: 0xFFF5099A(Code_Near_Call), 0xFFF50DA4(Code_Near_Call), 0xFFF50E58(Code_Near_Call)
  FFF518BD  6E67              pushm   r6-r7
  FFF518BF  6040              sub     #4, sp
  FFF518C1  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF518C7  5945EC            movu.b  0ECh[r4], r5
  FFF518CA  6115              cmp     #1, r5
  FFF518CC  200C              beq.b   loc_FFF518D8  ; XREF OUT: 0xFFF518D8:loc_FFF518D8
  FFF518CE  6125              cmp     #2, r5
  FFF518D0  200E              beq.b   loc_FFF518DE  ; XREF OUT: 0xFFF518DE:loc_FFF518DE
  FFF518D2  6135              cmp     #3, r5
  FFF518D4  2012              beq.b   loc_FFF518E6  ; XREF OUT: 0xFFF518E6:loc_FFF518E6
  FFF518D6  2E4E              bra.b   loc_FFF51924  ; XREF OUT: 0xFFF51924:loc_FFF51924
loc_FFF518D8:
  ; XREF IN: 0xFFF518CC(Code_Near_Jump)
  FFF518D8  0505B8FF          bsr.a   sub_FFF4D0DD  ; XREF OUT: 0xFFF4D0DD:sub_FFF4D0DD
  FFF518DC  2E26              bra.b   loc_FFF51902  ; XREF OUT: 0xFFF51902:loc_FFF51902
loc_FFF518DE:
  ; XREF IN: 0xFFF518D0(Code_Near_Jump)
  FFF518DE  6611              mov.l   #1, r1
  FFF518E0  050FB9FF          bsr.a   sub_FFF4D1EF  ; XREF OUT: 0xFFF4D1EF:sub_FFF4D1EF
  FFF518E4  2E1E              bra.b   loc_FFF51902  ; XREF OUT: 0xFFF51902:loc_FFF51902
loc_FFF518E6:
  ; XREF IN: 0xFFF518D4(Code_Near_Jump)
  FFF518E6  05F5E0FF          bsr.a   sub_FFF4F9DB  ; XREF OUT: 0xFFF4F9DB:sub_FFF4F9DB
  FFF518EA  E301              mov.l   r1, 4+var_4[sp]
  FFF518EC  5805              movu.b  4+var_4[sp], r5
  FFF518EE  6125              cmp     #2, r5
  FFF518F0  2116              bne.b   loc_FFF51906  ; XREF OUT: 0xFFF51906:loc_FFF51906
  FFF518F2  B809              movu.w  4+var_2[sp], r1
  FFF518F4  05717400          bsr.a   sub_FFF58D65  ; XREF OUT: 0xFFF58D65:sub_FFF58D65
  FFF518F8  6101              cmp     #0, r1
  FFF518FA  200C              beq.b   loc_FFF51906  ; XREF OUT: 0xFFF51906:loc_FFF51906
  FFF518FC  B809              movu.w  4+var_2[sp], r1
  FFF518FE  05557600          bsr.a   sub_FFF58F53  ; XREF OUT: 0xFFF58F53:sub_FFF58F53
loc_FFF51902:
  ; XREF IN: 0xFFF518DC(Code_Near_Jump), 0xFFF518E4(Code_Near_Jump)
  FFF51902  EF16              mov.l   r1, r6
  FFF51904  2E22              bra.b   loc_FFF51926  ; XREF OUT: 0xFFF51926:loc_FFF51926
loc_FFF51906:
  ; XREF IN: 0xFFF518F0(Code_Near_Jump), 0xFFF518FA(Code_Near_Jump)
  FFF51906  6606              mov.l   #0, r6
  FFF51908  EF67              mov.l   r6, r7
loc_FFF5190A:
  ; XREF IN: 0xFFF51921(Code_Near_Jump)
  FFF5190A  EF71              mov.l   r7, r1
  FFF5190C  0520B9FF          bsr.a   sub_FFF4D22C  ; XREF OUT: 0xFFF4D22C:sub_FFF4D22C
  FFF51910  7701FFFF00        cmp     #0FFFFh, r1
  FFF51915  15                beq.s   loc_FFF5191A  ; XREF OUT: 0xFFF5191A:loc_FFF5191A
  FFF51916  EF76              mov.l   r7, r6
  FFF51918  2E0E              bra.b   loc_FFF51926  ; XREF OUT: 0xFFF51926:loc_FFF51926
loc_FFF5191A:
  ; XREF IN: 0xFFF51915(Code_Near_Jump)
  FFF5191A  6217              add     #1, r7
  FFF5191C  5B77              movu.b  r7, r7
  FFF5191E  755719            cmp     #19h, r7
  FFF51921  23E9              bltu.b  loc_FFF5190A  ; XREF OUT: 0xFFF5190A:loc_FFF5190A
  FFF51923  0B                bra.s   loc_FFF51926  ; XREF OUT: 0xFFF51926:loc_FFF51926
loc_FFF51924:
  ; XREF IN: 0xFFF518D6(Code_Near_Jump)
  FFF51924  6606              mov.l   #0, r6
loc_FFF51926:
  ; XREF IN: 0xFFF51904(Code_Near_Jump), 0xFFF51918(Code_Near_Jump), 0xFFF51923(Code_Near_Jump)
  FFF51926  5B61              movu.b  r6, r1
  FFF51928  3F6703            rtsd    #0Ch, r6-r7
