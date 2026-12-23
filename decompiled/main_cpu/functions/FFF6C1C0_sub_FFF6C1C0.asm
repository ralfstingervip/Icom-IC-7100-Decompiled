; ============================================================================
; Function: sub_FFF6C1C0
; Address:  0xFFF6C1C0 - 0xFFF6C205 (size=69 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF6C238 (sub_FFF6C232) [Code_Near_Call]
;   <- 0xFFF6C69A (sub_FFF6C663) [Code_Near_Call]
;   <- 0xFFF6C6AF (sub_FFF6C663) [Code_Near_Call]
;   <- 0xFFF6C6C4 (sub_FFF6C663) [Code_Near_Call]
;   <- 0xFFF6C6D9 (sub_FFF6C663) [Code_Near_Call]
;   <- 0xFFF6C6EE (sub_FFF6C663) [Code_Near_Call]
;   <- 0xFFF6C908 (sub_FFF6C83B) [Code_Near_Call]
;   <- 0xFFF6C91D (sub_FFF6C83B) [Code_Near_Call]
;   <- 0xFFF6C932 (sub_FFF6C83B) [Code_Near_Call]
; ============================================================================

sub_FFF6C1C0:
  ; XREF IN: 0xFFF6C238(Code_Near_Call), 0xFFF6C69A(Code_Near_Call), 0xFFF6C6AF(Code_Near_Call), 0xFFF6C6C4(Code_Near_Call), 0xFFF6C6D9(Code_Near_Call), 0xFFF6C6EE(Code_Near_Call), 0xFFF6C908(Code_Near_Call), 0xFFF6C91D(Code_Near_Call), ... (+1)
  FFF6C1C0  5B3F              movu.b  r3, r15
  FFF6C1C2  71F5FF            add     #-1, r15, r5
  FFF6C1C5  EF24              mov.l   r2, r4
  FFF6C1C7  4B52              add     r5, r2
  FFF6C1C9  2E15              bra.b   loc_FFF6C1DE  ; XREF OUT: 0xFFF6C1DE:loc_FFF6C1DE
loc_FFF6C1CB:
  ; XREF IN: 0xFFF6C1E2(Code_Near_Jump)
  FFF6C1CB  5825              movu.b  [r2], r5
  FFF6C1CD  755520            cmp     #20h, r5 ; ' '
  FFF6C1D0  12                beq.s   loc_FFF6C1DA  ; XREF OUT: 0xFFF6C1DA:loc_FFF6C1DA
  FFF6C1D1  75552C            cmp     #2Ch, r5 ; ','
  FFF6C1D4  16                beq.s   loc_FFF6C1DA  ; XREF OUT: 0xFFF6C1DA:loc_FFF6C1DA
  FFF6C1D5  75553B            cmp     #3Bh, r5 ; ';'
  FFF6C1D8  210C              bne.b   loc_FFF6C1E4  ; XREF OUT: 0xFFF6C1E4:loc_FFF6C1E4
loc_FFF6C1DA:
  ; XREF IN: 0xFFF6C1D0(Code_Near_Jump), 0xFFF6C1D4(Code_Near_Jump)
  FFF6C1DA  601F              sub     #1, r15
  FFF6C1DC  6012              sub     #1, r2
loc_FFF6C1DE:
  ; XREF IN: 0xFFF6C1C9(Code_Near_Jump)
  FFF6C1DE  5BFF              movu.b  r15, r15
  FFF6C1E0  610F              cmp     #0, r15
  FFF6C1E2  21E9              bne.b   loc_FFF6C1CB  ; XREF OUT: 0xFFF6C1CB:loc_FFF6C1CB
loc_FFF6C1E4:
  ; XREF IN: 0xFFF6C1D8(Code_Near_Jump)
  FFF6C1E4  6603              mov.l   #0, r3
  FFF6C1E6  2E18              bra.b   loc_FFF6C1FE  ; XREF OUT: 0xFFF6C1FE:loc_FFF6C1FE
loc_FFF6C1E8:
  ; XREF IN: 0xFFF6C200(Code_Near_Jump)
  FFF6C1E8  5845              movu.b  [r4], r5
  FFF6C1EA  75552C            cmp     #2Ch, r5 ; ','
  FFF6C1ED  10                beq.s   loc_FFF6C1F5  ; XREF OUT: 0xFFF6C1F5:loc_FFF6C1F5
  FFF6C1EE  75553B            cmp     #3Bh, r5 ; ';'
  FFF6C1F1  14                beq.s   loc_FFF6C1F5  ; XREF OUT: 0xFFF6C1F5:loc_FFF6C1F5
  FFF6C1F2  C315              mov.b   r5, [r1]
  FFF6C1F4  0C                bra.s   loc_FFF6C1F8  ; XREF OUT: 0xFFF6C1F8:loc_FFF6C1F8
loc_FFF6C1F5:
  ; XREF IN: 0xFFF6C1ED(Code_Near_Jump), 0xFFF6C1F1(Code_Near_Jump)
  FFF6C1F5  F81420            mov.b   #20h, [r1] ; ' '
loc_FFF6C1F8:
  ; XREF IN: 0xFFF6C1F4(Code_Near_Jump)
  FFF6C1F8  6213              add     #1, r3
  FFF6C1FA  6211              add     #1, r1
  FFF6C1FC  6214              add     #1, r4
loc_FFF6C1FE:
  ; XREF IN: 0xFFF6C1E6(Code_Near_Jump)
  FFF6C1FE  47F3              cmp     r15, r3
  FFF6C200  29E8              blt.b   loc_FFF6C1E8  ; XREF OUT: 0xFFF6C1E8:loc_FFF6C1E8
  FFF6C202  EFF1              mov.l   r15, r1
  FFF6C204  02                rts
