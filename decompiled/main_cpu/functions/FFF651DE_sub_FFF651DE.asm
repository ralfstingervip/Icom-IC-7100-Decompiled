; ============================================================================
; Function: sub_FFF651DE
; Address:  0xFFF651DE - 0xFFF6522B (size=77 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF62E0F (sub_FFF62DB2) [Code_Near_Call]
;   <- 0xFFF63E9D (sub_FFF63E27) [Code_Near_Call]
;   <- 0xFFF6D4C1 (sub_FFF6D3AB) [Code_Near_Call]
;   <- 0xFFF6E830 (sub_FFF6E71A) [Code_Near_Call]
;   <- 0xFFF6F919 (sub_FFF6F81B) [Code_Near_Call]
; ============================================================================

sub_FFF651DE:
  ; XREF IN: 0xFFF62E0F(Code_Near_Call), 0xFFF63E9D(Code_Near_Call), 0xFFF6D4C1(Code_Near_Call), 0xFFF6E830(Code_Near_Call), 0xFFF6F919(Code_Near_Call)
  FFF651DE  6E67              pushm   r6-r7
  FFF651E0  591521            movu.b  21h[r1], r5
  FFF651E3  5B22              movu.b  r2, r2
  FFF651E5  EF5F              mov.l   r5, r15
  FFF651E7  6102              cmp     #0, r2
  FFF651E9  15                beq.s   loc_FFF651EE  ; XREF OUT: 0xFFF651EE:loc_FFF651EE
  FFF651EA  591439            movu.b  39h[r1], r4
  FFF651ED  0C                bra.s   loc_FFF651F1  ; XREF OUT: 0xFFF651F1:loc_FFF651F1
loc_FFF651EE:
  ; XREF IN: 0xFFF651E9(Code_Near_Jump)
  FFF651EE  591438            movu.b  38h[r1], r4
loc_FFF651F1:
  ; XREF IN: 0xFFF651ED(Code_Near_Jump)
  FFF651F1  591320            movu.b  20h[r1], r3
  FFF651F4  4753              cmp     r5, r3
  FFF651F6  202E              beq.b   loc_FFF65224  ; XREF OUT: 0xFFF65224:loc_FFF65224
  FFF651F8  EF47              mov.l   r4, r7
  FFF651FA  711604            add     #4, r1, r6
loc_FFF651FD:
  ; XREF IN: 0xFFF65222(Code_Near_Jump)
  FFF651FD  5BFF              movu.b  r15, r15
  FFF651FF  FDC3F2            shll    #3, r15, r2
  FFF65202  FF2562            add     r6, r2, r5
  FFF65205  068457            cmp     [r5].l, r7
  FFF65208  2408              bgtu.b  loc_FFF65210  ; XREF OUT: 0xFFF65210:loc_FFF65210
  FFF6520A  4B21              add     r2, r1
  FFF6520C  EC15              mov.l   [r1], r5
  FFF6520E  2E18              bra.b   loc_FFF65226  ; XREF OUT: 0xFFF65226:loc_FFF65226
loc_FFF65210:
  ; XREF IN: 0xFFF65208(Code_Near_Jump)
  FFF65210  621F              add     #1, r15
  FFF65212  5BF5              movu.b  r15, r5
  FFF65214  EF54              mov.l   r5, r4
  FFF65216  FD748404          div     #4, r4
  FFF6521A  6344              mul     #4, r4
  FFF6521C  4345              sub     r4, r5
  FFF6521E  5B5F              movu.b  r5, r15
  FFF65220  47F3              cmp     r15, r3
  FFF65222  21DB              bne.b   loc_FFF651FD  ; XREF OUT: 0xFFF651FD:loc_FFF651FD
loc_FFF65224:
  ; XREF IN: 0xFFF651F6(Code_Near_Jump)
  FFF65224  AA1D              mov.l   24h[r1], r5
loc_FFF65226:
  ; XREF IN: 0xFFF6520E(Code_Near_Jump)
  FFF65226  EF51              mov.l   r5, r1
  FFF65228  3F6702            rtsd    #8, r6-r7
