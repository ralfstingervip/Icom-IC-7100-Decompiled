; ============================================================================
; Function: sub_FFF10F6D
; Address:  0xFFF10F6D - 0xFFF10FAE (size=65 bytes, chunks=1)
; Callers (53):
;   <- 0xFFF111BC (sub_FFF1118A) [Code_Near_Call]
;   <- 0xFFF200E9 (sub_FFF200DD) [Code_Near_Call]
;   <- 0xFFF20131 (sub_FFF20125) [Code_Near_Call]
;   <- 0xFFF20172 (sub_FFF20166) [Code_Near_Call]
;   <- 0xFFF2043D (sub_FFF20431) [Code_Near_Call]
;   <- 0xFFF22047 (sub_FFF2201E) [Code_Near_Call]
;   <- 0xFFF23492 (sub_FFF23457) [Code_Near_Call]
;   <- 0xFFF23BAA (sub_FFF23B7A) [Code_Near_Call]
;   <- 0xFFF23F44 (sub_FFF23E4F) [Code_Near_Call]
;   <- 0xFFF2C70A (sub_FFF2C6FD) [Code_Near_Jump]
;   <- 0xFFF34558 (sub_FFF3453E) [Code_Near_Jump]
;   <- 0xFFF34597 (sub_FFF3457D) [Code_Near_Jump]
;   <- 0xFFF345D6 (sub_FFF345BC) [Code_Near_Jump]
;   <- 0xFFF34605 (sub_FFF345EB) [Code_Near_Jump]
;   <- 0xFFF34636 (sub_FFF3462A) [Code_Near_Jump]
;   <- 0xFFF3465C (sub_FFF34650) [Code_Near_Jump]
;   <- 0xFFF34672 (sub_FFF34666) [Code_Near_Jump]
;   <- 0xFFF349BA (sub_FFF349AD) [Code_Near_Jump]
;   <- 0xFFF34A00 (sub_FFF349F3) [Code_Near_Jump]
;   <- 0xFFF34A25 (sub_FFF34A18) [Code_Near_Jump]
;   <- 0xFFF34A4A (sub_FFF34A3D) [Code_Near_Jump]
;   <- 0xFFF38503 (sub_FFF384F4) [Code_Near_Jump]
;   <- 0xFFF3861C (sub_FFF3860D) [Code_Near_Jump]
;   <- 0xFFF3867B (sub_FFF3866C) [Code_Near_Jump]
;   <- 0xFFF38773 (sub_FFF38764) [Code_Near_Jump]
;   <- 0xFFF387AB (sub_FFF3879C) [Code_Near_Jump]
;   <- 0xFFF387D3 (sub_FFF387C4) [Code_Near_Jump]
;   <- 0xFFF387FB (sub_FFF387EC) [Code_Near_Jump]
;   <- 0xFFF388E5 (sub_FFF388D9) [Code_Near_Jump]
;   <- 0xFFF38A67 (sub_FFF38A5B) [Code_Near_Jump]
;   <- 0xFFF38BFB (sub_FFF38BB6) [Code_Near_Jump]
;   <- 0xFFF38C66 (sub_FFF38C56) [Code_Near_Jump]
;   <- 0xFFF38CAA (sub_FFF38C9B) [Code_Near_Jump]
;   <- 0xFFF38D79 (sub_FFF38D6A) [Code_Near_Jump]
;   <- 0xFFF38E1D (sub_FFF38E0E) [Code_Near_Jump]
;   <- 0xFFF38FF5 (sub_FFF38F8E) [Code_Near_Jump]
;   <- 0xFFF39047 (sub_FFF39032) [Code_Near_Jump]
;   <- 0xFFF3908B (sub_FFF39076) [Code_Near_Jump]
;   <- 0xFFF391B1 (sub_FFF3919A) [Code_Near_Jump]
;   <- 0xFFF50B67 (sub_FFF50B24) [Code_Near_Call]
;   <- 0xFFF50C84 (sub_FFF50C65) [Code_Near_Call]
;   <- 0xFFF536E8 (sub_FFF536AF) [Code_Near_Call]
;   <- 0xFFF537CC (sub_FFF537AD) [Code_Near_Call]
;   <- 0xFFF69191 (sub_FFF69080) [Code_Near_Call]
;   <- 0xFFF691D2 (sub_FFF69080) [Code_Near_Call]
;   <- 0xFFF6AD1A (sub_FFF6ACDE) [Code_Near_Jump]
;   <- 0xFFF6AD5B (sub_FFF6AD1F) [Code_Near_Jump]
;   <- 0xFFF6ADAB (sub_FFF6AD60) [Code_Near_Jump]
;   <- 0xFFF6ADFB (sub_FFF6ADB0) [Code_Near_Jump]
;   <- 0xFFF6AE7A (sub_FFF6AE00) [Code_Near_Jump]
;   ... (3 more callers)
; Callees (1):
;   -> 0xFFF10F43 (sub_FFF10F43) [Code_Near_Call]
; ============================================================================

sub_FFF10F6D:
  ; XREF IN: 0xFFF111BC(Code_Near_Call), 0xFFF200E9(Code_Near_Call), 0xFFF20131(Code_Near_Call), 0xFFF20172(Code_Near_Call), 0xFFF2043D(Code_Near_Call), 0xFFF22047(Code_Near_Call), 0xFFF23492(Code_Near_Call), 0xFFF23BAA(Code_Near_Call), ... (+45)
  FFF10F6D  6E69              pushm   r6-r9
  FFF10F6F  5B19              movu.b  r1, r9
  FFF10F71  EF91              mov.l   r9, r1
  FFF10F73  EF38              mov.l   r3, r8
  FFF10F75  EF26              mov.l   r2, r6
  FFF10F77  EF47              mov.l   r4, r7
  FFF10F79  39CAFF            bsr.w   sub_FFF10F43  ; XREF OUT: 0xFFF10F43:sub_FFF10F43
  FFF10F7C  FB3210040000      mov.l   #byte_410, r3  ; XREF OUT: 0x00000410:byte_410
  FFF10F82  7C07              btst    #0, r7
  FFF10F84  FCF53205          bmgeu   #5, 5[r3].b
  FFF10F88  F13F05            bclr    #7, 5[r3].b
  FFF10F8B  FB52DCDEF7FF      mov.l   #unk_FFF7DEDC, r5  ; XREF OUT: 0xFFF7DEDC:unk_FFF7DEDC
  FFF10F91  6C49              shll    #4, r9
  FFF10F93  4B95              add     r9, r5
  FFF10F95  F455              btst    #5, [r5].b
  FFF10F97  FCF93205          bmgeu   #6, 5[r3].b
  FFF10F9B  A0B6              mov.l   r6, 8[r3]
  FFF10F9D  E73803            mov.l   r8, 0Ch[r3]
  FFF10FA0  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF10FA6  3D3100            mov.w   #0, 2[r3]
  FFF10FA9  F054              bset    #4, [r5].b
  FFF10FAB  3F6904            rtsd    #10h, r6-r9
