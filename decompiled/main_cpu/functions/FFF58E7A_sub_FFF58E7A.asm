; ============================================================================
; Function: sub_FFF58E7A
; Address:  0xFFF58E7A - 0xFFF58EA6 (size=44 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF4BF20 (sub_FFF4BE64) [Code_Near_Call]
;   <- 0xFFF4D369 (sub_FFF4D367) [Code_Near_Jump]
;   <- 0xFFF4D435 (sub_FFF4D411) [Code_Near_Call]
;   <- 0xFFF4D56F (sub_FFF4D54B) [Code_Near_Call]
;   <- 0xFFF51B00 (sub_FFF51ABD) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF50768 (sub_FFF50768) [Code_Near_Call]
; ============================================================================

sub_FFF58E7A:
  ; XREF IN: 0xFFF4BF20(Code_Near_Call), 0xFFF4D369(Code_Near_Jump), 0xFFF4D435(Code_Near_Call), 0xFFF4D56F(Code_Near_Call), 0xFFF51B00(Code_Near_Call)
  FFF58E7A  6603              mov.l   #0, r3
  FFF58E7C  5F22              movu.w  r2, r2
  FFF58E7E  7100EC            add     #-14h, sp, sp
  FFF58E81  6605              mov.l   #0, r5
  FFF58E83  5F22              movu.w  r2, r2
  FFF58E85  800D              mov.b   r5, 14h+var_13[sp]
  FFF58E87  8085              mov.b   r5, 14h+var_12[sp]
  FFF58E89  FB5297C70000      mov.l   #byte_C797, r5  ; XREF OUT: 0x0000C797:byte_C797
  FFF58E8F  6C12              shll    #1, r2
  FFF58E91  4B25              add     r2, r5
  FFF58E93  D5500104          mov.w   2[r5], 14h+var_C[sp]
  FFF58E97  C303              mov.b   r3, 14h+var_14[sp]
  FFF58E99  3C0406            mov.b   #6, 14h+var_10[sp]
  FFF58E9C  A089              mov.l   r1, 14h+var_8[sp]
  FFF58E9E  EF01              mov.l   sp, r1
  FFF58EA0  05C878FF          bsr.a   sub_FFF50768  ; XREF OUT: 0xFFF50768:sub_FFF50768
  FFF58EA4  6705              rtsd    #5
