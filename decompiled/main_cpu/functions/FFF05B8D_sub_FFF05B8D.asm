; ============================================================================
; Function: sub_FFF05B8D
; Address:  0xFFF05B8D - 0xFFF05BBC (size=47 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF06D86 (sub_FFF06CA3) [Code_Near_Call]
;   <- 0xFFF06DEE (sub_FFF06DD6) [Code_Near_Call]
;   <- 0xFFF245B5 (sub_FFF24577) [Code_Near_Call]
;   <- 0xFFF528AB (sub_FFF5285B) [Code_Near_Call]
;   <- 0xFFF529E9 (sub_FFF52999) [Code_Near_Call]
;   <- 0xFFF52C99 (sub_FFF52C3D) [Code_Near_Call]
;   <- 0xFFF52D5A (sub_FFF52CFE) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF024BF (sub_FFF024BF) [Code_Near_Jump]
; ============================================================================

sub_FFF05B8D:
  ; XREF IN: 0xFFF06D86(Code_Near_Call), 0xFFF06DEE(Code_Near_Call), 0xFFF245B5(Code_Near_Call), 0xFFF528AB(Code_Near_Call), 0xFFF529E9(Code_Near_Call), 0xFFF52C99(Code_Near_Call), 0xFFF52D5A(Code_Near_Call)
  FFF05B8D  5B11              movu.b  r1, r1
  FFF05B8F  FB4208D3F7FF      mov.l   #unk_FFF7D308, r4  ; XREF OUT: 0xFFF7D308:unk_FFF7D308
  FFF05B95  6C31              shll    #3, r1
  FFF05B97  4B14              add     r1, r4
  FFF05B99  5B22              movu.b  r2, r2
  FFF05B9B  EF3F              mov.l   r3, r15
  FFF05B9D  FB326A82F8FF      mov.l   #unk_FFF8826A, r3  ; XREF OUT: 0xFFF8826A:unk_FFF8826A
  FFF05BA3  6C22              shll    #2, r2
  FFF05BA5  EC45              mov.l   [r4], r5
  FFF05BA7  4B23              add     r2, r3
  FFF05BA9  C035              mov.b   [r3], [r5]
  FFF05BAB  A84D              mov.l   4[r4], r5
  FFF05BAD  5BFF              movu.b  r15, r15
  FFF05BAF  C13501            mov.b   1[r3], [r5]
  FFF05BB2  611F              cmp     #1, r15
  FFF05BB4  1F                bne.s   loc_FFF05BBB  ; XREF OUT: 0xFFF05BBB:loc_FFF05BBB
  FFF05BB5  B839              movu.w  2[r3], r1
  FFF05BB7  0408C9FF          bra.a   sub_FFF024BF  ; XREF OUT: 0xFFF024BF:sub_FFF024BF
loc_FFF05BBB:
  ; XREF IN: 0xFFF05BB4(Code_Near_Jump)
  FFF05BBB  02                rts
