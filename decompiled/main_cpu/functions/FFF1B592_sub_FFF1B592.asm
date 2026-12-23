; ============================================================================
; Function: sub_FFF1B592
; Address:  0xFFF1B592 - 0xFFF1B5F8 (size=102 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF2FBDA (sub_FFF2FB0D) [Code_Near_Call]
;   <- 0xFFF2FD85 (sub_FFF2FD51) [Code_Near_Call]
;   <- 0xFFF2FD9A (sub_FFF2FD51) [Code_Near_Call]
;   <- 0xFFF6C4E5 (sub_FFF6C4CA) [Code_Near_Call]
; ============================================================================

sub_FFF1B592:
  ; XREF IN: 0xFFF2FBDA(Code_Near_Call), 0xFFF2FD85(Code_Near_Call), 0xFFF2FD9A(Code_Near_Call), 0xFFF6C4E5(Code_Near_Call)
  FFF1B592  EF2F              mov.l   r2, r15
  FFF1B594  6605              mov.l   #0, r5
  FFF1B596  6101              cmp     #0, r1
  FFF1B598  205B              beq.b   loc_FFF1B5F3  ; XREF OUT: 0xFFF1B5F3:loc_FFF1B5F3
  FFF1B59A  47F1              cmp     r15, r1
  FFF1B59C  2057              beq.b   loc_FFF1B5F3  ; XREF OUT: 0xFFF1B5F3:loc_FFF1B5F3
  FFF1B59E  5B32              movu.b  r3, r2
  FFF1B5A0  5B44              movu.b  r4, r4
  FFF1B5A2  4742              cmp     r4, r2
  FFF1B5A4  204F              beq.b   loc_FFF1B5F3  ; XREF OUT: 0xFFF1B5F3:loc_FFF1B5F3
  FFF1B5A6  6102              cmp     #0, r2
  FFF1B5A8  200C              beq.b   loc_FFF1B5B4  ; XREF OUT: 0xFFF1B5B4:loc_FFF1B5B4
  FFF1B5AA  6112              cmp     #1, r2
  FFF1B5AC  2010              beq.b   loc_FFF1B5BC  ; XREF OUT: 0xFFF1B5BC:loc_FFF1B5BC
  FFF1B5AE  6122              cmp     #2, r2
  FFF1B5B0  2014              beq.b   loc_FFF1B5C4  ; XREF OUT: 0xFFF1B5C4:loc_FFF1B5C4
  FFF1B5B2  2E19              bra.b   loc_FFF1B5CB  ; XREF OUT: 0xFFF1B5CB:loc_FFF1B5CB
loc_FFF1B5B4:
  ; XREF IN: 0xFFF1B5A8(Code_Near_Jump)
  FFF1B5B4  EF15              mov.l   r1, r5
  FFF1B5B6  7615E803          mul     #3E8h, r5
  FFF1B5BA  2E14              bra.b   loc_FFF1B5CE  ; XREF OUT: 0xFFF1B5CE:loc_FFF1B5CE
loc_FFF1B5BC:
  ; XREF IN: 0xFFF1B5AC(Code_Near_Jump)
  FFF1B5BC  EF15              mov.l   r1, r5
  FFF1B5BE  76153C07          mul     #73Ch, r5
  FFF1B5C2  2E0C              bra.b   loc_FFF1B5CE  ; XREF OUT: 0xFFF1B5CE:loc_FFF1B5CE
loc_FFF1B5C4:
  ; XREF IN: 0xFFF1B5B0(Code_Near_Jump)
  FFF1B5C4  EF15              mov.l   r1, r5
  FFF1B5C6  76154906          mul     #649h, r5
  FFF1B5CA  0C                bra.s   loc_FFF1B5CE  ; XREF OUT: 0xFFF1B5CE:loc_FFF1B5CE
loc_FFF1B5CB:
  ; XREF IN: 0xFFF1B5B2(Code_Near_Jump)
  FFF1B5CB  754420            mov.l   #20h, r4 ; ' '
loc_FFF1B5CE:
  ; XREF IN: 0xFFF1B5BA(Code_Near_Jump), 0xFFF1B5C2(Code_Near_Jump), 0xFFF1B5CA(Code_Near_Jump)
  FFF1B5CE  6104              cmp     #0, r4
  FFF1B5D0  200C              beq.b   loc_FFF1B5DC  ; XREF OUT: 0xFFF1B5DC:loc_FFF1B5DC
  FFF1B5D2  6114              cmp     #1, r4
  FFF1B5D4  200F              beq.b   loc_FFF1B5E3  ; XREF OUT: 0xFFF1B5E3:loc_FFF1B5E3
  FFF1B5D6  6124              cmp     #2, r4
  FFF1B5D8  2012              beq.b   loc_FFF1B5EA  ; XREF OUT: 0xFFF1B5EA:loc_FFF1B5EA
  FFF1B5DA  2E16              bra.b   loc_FFF1B5F0  ; XREF OUT: 0xFFF1B5F0:loc_FFF1B5F0
loc_FFF1B5DC:
  ; XREF IN: 0xFFF1B5D0(Code_Near_Jump)
  FFF1B5DC  FD7895E803        divu    #3E8h, r5
  FFF1B5E1  2E14              bra.b   loc_FFF1B5F5  ; XREF OUT: 0xFFF1B5F5:loc_FFF1B5F5
loc_FFF1B5E3:
  ; XREF IN: 0xFFF1B5D4(Code_Near_Jump)
  FFF1B5E3  FD78953C07        divu    #73Ch, r5
  FFF1B5E8  2E0D              bra.b   loc_FFF1B5F5  ; XREF OUT: 0xFFF1B5F5:loc_FFF1B5F5
loc_FFF1B5EA:
  ; XREF IN: 0xFFF1B5D8(Code_Near_Jump)
  FFF1B5EA  FD78954906        divu    #649h, r5
  FFF1B5EF  0E                bra.s   loc_FFF1B5F5  ; XREF OUT: 0xFFF1B5F5:loc_FFF1B5F5
loc_FFF1B5F0:
  ; XREF IN: 0xFFF1B5DA(Code_Near_Jump)
  FFF1B5F0  EFF5              mov.l   r15, r5
  FFF1B5F2  0B                bra.s   loc_FFF1B5F5  ; XREF OUT: 0xFFF1B5F5:loc_FFF1B5F5
loc_FFF1B5F3:
  ; XREF IN: 0xFFF1B598(Code_Near_Jump), 0xFFF1B59C(Code_Near_Jump), 0xFFF1B5A4(Code_Near_Jump)
  FFF1B5F3  EF15              mov.l   r1, r5
loc_FFF1B5F5:
  ; XREF IN: 0xFFF1B5E1(Code_Near_Jump), 0xFFF1B5E8(Code_Near_Jump), 0xFFF1B5EF(Code_Near_Jump), 0xFFF1B5F2(Code_Near_Jump)
  FFF1B5F5  EF51              mov.l   r5, r1
  FFF1B5F7  02                rts
