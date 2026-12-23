; ============================================================================
; Function: sub_FFF1565A
; Address:  0xFFF1565A - 0xFFF15698 (size=62 bytes, chunks=1)
; Callers (11):
;   <- 0xFFF2D687 (sub_FFF2D64C) [Code_Near_Call]
;   <- 0xFFF2D71E (sub_FFF2D6DF) [Code_Near_Call]
;   <- 0xFFF2D7E6 (sub_FFF2D83C) [Code_Near_Call]
;   <- 0xFFF2D8A7 (sub_FFF2D862) [Code_Near_Call]
;   <- 0xFFF2D9AE (sub_FFF2D93C) [Code_Near_Call]
;   <- 0xFFF5167A (sub_FFF51614) [Code_Near_Call]
;   <- 0xFFF5170F (sub_FFF516D3) [Code_Near_Call]
;   <- 0xFFF51781 (sub_FFF5173F) [Code_Near_Call]
;   <- 0xFFF517F3 (sub_FFF517B1) [Code_Near_Call]
;   <- 0xFFF5544E (sub_FFF5540B) [Code_Near_Call]
;   <- 0xFFF554C1 (sub_FFF5547E) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1692D (sub_FFF1692D) [Code_Near_Call]
;   -> 0xFFF145AE (sub_FFF145AE) [Code_Near_Jump]
; ============================================================================

sub_FFF1565A:
  ; XREF IN: 0xFFF2D687(Code_Near_Call), 0xFFF2D71E(Code_Near_Call), 0xFFF2D7E6(Code_Near_Call), 0xFFF2D8A7(Code_Near_Call), 0xFFF2D9AE(Code_Near_Call), 0xFFF5167A(Code_Near_Call), 0xFFF5170F(Code_Near_Call), 0xFFF51781(Code_Near_Call), ... (+3)
  FFF1565A  6E69              pushm   r6-r9
  FFF1565C  590520            movu.b  arg_C[sp], r5
  FFF1565F  FB9240050000      mov.l   #byte_540, r9  ; XREF OUT: 0x00000540:byte_540
  FFF15665  EF4F              mov.l   r4, r15
  FFF15667  EF36              mov.l   r3, r6
  FFF15669  EF18              mov.l   r1, r8
  FFF1566B  EF27              mov.l   r2, r7
  FFF1566D  B503              movu.b  arg_0[sp], r3
  FFF1566F  B50C              movu.b  arg_1[sp], r4
  FFF15671  F9940201          mov.b   #1, 2[r9]
  FFF15675  6040              sub     #4, sp
  FFF15677  C305              mov.b   r5, 4+var_4[sp]
  FFF15679  EF61              mov.l   r6, r1
  FFF1567B  EFF2              mov.l   r15, r2
  FFF1567D  39B012            bsr.w   sub_FFF1692D  ; XREF OUT: 0xFFF1692D:sub_FFF1692D
  FFF15680  6240              add     #4, sp
  FFF15682  A98D              mov.l   arg_8[sp], r5
  FFF15684  C398              mov.b   r8, [r9]
  FFF15686  E79502            mov.l   r5, 8[r9]
  FFF15689  A985              mov.l   arg_4[sp], r5
  FFF1568B  C79701            mov.b   r7, 1[r9]
  FFF1568E  E79503            mov.l   r5, 0Ch[r9]
  FFF15691  6611              mov.l   #1, r1
  FFF15693  6F69              popm    r6-r9
  FFF15695  3819EF            bra.w   sub_FFF145AE  ; XREF OUT: 0xFFF145AE:sub_FFF145AE
