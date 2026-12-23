; ============================================================================
; Function: sub_FFF31FF9
; Address:  0xFFF31FF9 - 0xFFF32043 (size=74 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3205A (sub_FFF32043) [Code_Near_Call]
;   <- 0xFFF32077 (sub_FFF3205F) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF26BD2 (sub_FFF26BD2) [Code_Near_Call]
;   -> 0xFFF1B36A (sub_FFF1B36A) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
;   -> 0xFFF26BB9 (sub_FFF26BB9) [Code_Near_Call]
; ============================================================================

sub_FFF31FF9:
  ; XREF IN: 0xFFF3205A(Code_Near_Call), 0xFFF32077(Code_Near_Call)
  FFF31FF9  6E6C              pushm   r6-r12
  FFF31FFB  5B27              movu.b  r2, r7
  FFF31FFD  EF39              mov.l   r3, r9
  FFF31FFF  EF73              mov.l   r7, r3
  FFF32001  754220            mov.l   #20h, r2 ; ' '
  FFF32004  EF16              mov.l   r1, r6
  FFF32006  EF48              mov.l   r4, r8
  FFF32008  590A20            movu.b  arg_0[sp], r10
  FFF3200B  590C21            movu.b  arg_1[sp], r12
  FFF3200E  590B22            movu.b  arg_2[sp], r11
  FFF32011  7F88              sstr.b
  FFF32013  EF61              mov.l   r6, r1
  FFF32015  EFA2              mov.l   r10, r2
  FFF32017  05BB4BFF          bsr.a   sub_FFF26BD2  ; XREF OUT: 0xFFF26BD2:sub_FFF26BD2
  FFF3201B  EF61              mov.l   r6, r1
  FFF3201D  EF72              mov.l   r7, r2
  FFF3201F  054B93FE          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF32023  EF12              mov.l   r1, r2
  FFF32025  6644              mov.l   #4, r4
  FFF32027  754320            mov.l   #20h, r3 ; ' '
  FFF3202A  EF61              mov.l   r6, r1
  FFF3202C  052760FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF32030  6040              sub     #4, sp
  FFF32032  C30B              mov.b   r11, 4+var_4[sp]
  FFF32034  EF91              mov.l   r9, r1
  FFF32036  5B82              movu.b  r8, r2
  FFF32038  EFA3              mov.l   r10, r3
  FFF3203A  EFC4              mov.l   r12, r4
  FFF3203C  057D4BFF          bsr.a   sub_FFF26BB9  ; XREF OUT: 0xFFF26BB9:sub_FFF26BB9
  FFF32040  3F6C08            rtsd    #20h, r6-r12
