; ============================================================================
; Function: sub_FFF583B3
; Address:  0xFFF583B3 - 0xFFF58405 (size=82 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5845C (sub_FFF5842A) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF5A95C (sub_FFF5A95C) [Code_Near_Call]
;   -> 0xFFF4FA8F (sub_FFF4FA8F) [Code_Near_Call]
;   -> 0xFFF58D4D (sub_FFF58D4D) [Code_Near_Call]
; ============================================================================

sub_FFF583B3:
  ; XREF IN: 0xFFF5845C(Code_Near_Call)
  FFF583B3  6E68              pushm   r6-r8
  FFF583B5  6040              sub     #4, sp
  FFF583B7  7548FF            mov.l   #-1, r8
  FFF583BA  05A22500          bsr.a   sub_FFF5A95C  ; XREF OUT: 0xFFF5A95C:sub_FFF5A95C
  FFF583BE  EF87              mov.l   r8, r7
  FFF583C0  61A1              cmp     #0Ah, r1
  FFF583C2  213C              bne.b   loc_FFF583FE  ; XREF OUT: 0xFFF583FE:loc_FFF583FE
  FFF583C4  66A4              mov.l   #0Ah, r4
loc_FFF583C6:
  ; XREF IN: 0xFFF583F6(Code_Near_Jump)
  FFF583C6  7146FF            add     #-1, r4, r6
  FFF583C9  5B61              movu.b  r6, r1
  FFF583CB  05C476FF          bsr.a   sub_FFF4FA8F  ; XREF OUT: 0xFFF4FA8F:sub_FFF4FA8F
  FFF583CF  E301              mov.l   r1, 4+var_4[sp]
  FFF583D1  5805              movu.b  4+var_4[sp], r5
  FFF583D3  6135              cmp     #3, r5
  FFF583D5  16                beq.s   loc_FFF583DB  ; XREF OUT: 0xFFF583DB:loc_FFF583DB
  FFF583D6  6125              cmp     #2, r5
  FFF583D8  11                beq.s   loc_FFF583E1  ; XREF OUT: 0xFFF583E1:loc_FFF583E1
  FFF583D9  2E19              bra.b   loc_FFF583F2  ; XREF OUT: 0xFFF583F2:loc_FFF583F2
loc_FFF583DB:
  ; XREF IN: 0xFFF583D5(Code_Near_Jump)
  FFF583DB  EF67              mov.l   r6, r7
  FFF583DD  6606              mov.l   #0, r6
  FFF583DF  2E13              bra.b   loc_FFF583F2  ; XREF OUT: 0xFFF583F2:loc_FFF583F2
loc_FFF583E1:
  ; XREF IN: 0xFFF583D8(Code_Near_Jump)
  FFF583E1  B809              movu.w  4+var_2[sp], r1
  FFF583E3  056A0900          bsr.a   sub_FFF58D4D  ; XREF OUT: 0xFFF58D4D:sub_FFF58D4D
  FFF583E7  6101              cmp     #0, r1
  FFF583E9  19                bne.s   loc_FFF583F2  ; XREF OUT: 0xFFF583F2:loc_FFF583F2
  FFF583EA  5B88              movu.b  r8, r8
  FFF583EC  7558FF            cmp     #-1, r8
  FFF583EF  1B                bne.s   loc_FFF583F2  ; XREF OUT: 0xFFF583F2:loc_FFF583F2
  FFF583F0  EF68              mov.l   r6, r8
loc_FFF583F2:
  ; XREF IN: 0xFFF583D9(Code_Near_Jump), 0xFFF583DF(Code_Near_Jump), 0xFFF583E9(Code_Near_Jump), 0xFFF583EF(Code_Near_Jump)
  FFF583F2  5B64              movu.b  r6, r4
  FFF583F4  6104              cmp     #0, r4
  FFF583F6  2AD0              bgt.b   loc_FFF583C6  ; XREF OUT: 0xFFF583C6:loc_FFF583C6
  FFF583F8  5B77              movu.b  r7, r7
  FFF583FA  7557FF            cmp     #-1, r7
  FFF583FD  1B                bne.s   loc_FFF58400  ; XREF OUT: 0xFFF58400:loc_FFF58400
loc_FFF583FE:
  ; XREF IN: 0xFFF583C2(Code_Near_Jump)
  FFF583FE  EF87              mov.l   r8, r7
loc_FFF58400:
  ; XREF IN: 0xFFF583FD(Code_Near_Jump)
  FFF58400  5B71              movu.b  r7, r1
  FFF58402  3F6804            rtsd    #10h, r6-r8
