; ============================================================================
; Function: sub_FFF50505
; Address:  0xFFF50505 - 0xFFF50546 (size=65 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4F424 (sub_FFF4F3B3) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF52B27 (sub_FFF52B27) [Code_Near_Jump]
; ============================================================================

sub_FFF50505:
  ; XREF IN: 0xFFF4F424(Code_Near_Call)
  FFF50505  7EA6              push.l  r6
  FFF50507  60C0              sub     #0Ch, sp
  FFF50509  5B23              movu.b  r2, r3
  FFF5050B  FB627CE90000      mov.l   #byte_E97C, r6  ; XREF OUT: 0x0000E97C:byte_E97C
  FFF50511  A00A              mov.l   r2, 0Ch+var_8[sp]
  FFF50513  E301              mov.l   r1, 0Ch+var_C[sp]
  FFF50515  8103              mov.b   r3, 0Ch+var_8[sp]
  FFF50517  EF12              mov.l   r1, r2
  FFF50519  EF61              mov.l   r6, r1
  FFF5051B  7F8F              smovf
  FFF5051D  490604            add     0Ch+var_8[sp], r6
  FFF50520  A086              mov.l   r6, 0Ch+var_4[sp]
  FFF50522  F86400            mov.b   #0, [r6]
  FFF50525  7FB8              clrpsw  i
loc_FFF50527:
  ; XREF IN: 0xFFF5052C(Code_Near_Jump)
  FFF50527  FD6A05            mvfc    psw, r5
  FFF5052A  7D05              btst    #10h, r5
  FFF5052C  21FB              bne.b   loc_FFF50527  ; XREF OUT: 0xFFF50527:loc_FFF50527
  FFF5052E  FB42B80D0000      mov.l   #byte_DB8, r4  ; XREF OUT: 0x00000DB8:byte_DB8
  FFF50534  F944D000          mov.b   #0, 0D0h[r4]
  FFF50538  7FA8              setpsw  i
  FFF5053A  6612              mov.l   #1, r2
  FFF5053C  EF21              mov.l   r2, r1
  FFF5053E  62C0              add     #0Ch, sp
  FFF50540  7EB6              pop     r6
  FFF50542  04E52500          bra.a   sub_FFF52B27  ; XREF OUT: 0xFFF52B27:sub_FFF52B27
