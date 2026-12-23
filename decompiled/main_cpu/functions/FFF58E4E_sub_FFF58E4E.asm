; ============================================================================
; Function: sub_FFF58E4E
; Address:  0xFFF58E4E - 0xFFF58E7A (size=44 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF4BF08 (sub_FFF4BE64) [Code_Near_Call]
;   <- 0xFFF4D1CB (sub_FFF4D1C9) [Code_Near_Jump]
;   <- 0xFFF4D363 (sub_FFF4D361) [Code_Near_Jump]
;   <- 0xFFF4D40A (sub_FFF4D3E5) [Code_Near_Call]
;   <- 0xFFF4D544 (sub_FFF4D50E) [Code_Near_Call]
;   <- 0xFFF4FAD6 (sub_FFF4FAB6) [Code_Near_Call]
;   <- 0xFFF51AF0 (sub_FFF51ABD) [Code_Near_Call]
;   <- 0xFFF581F5 (sub_FFF57EA9) [Code_Near_Call]
;   <- 0xFFF58204 (sub_FFF57EA9) [Code_Near_Call]
;   <- 0xFFF58222 (sub_FFF57EA9) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF50768 (sub_FFF50768) [Code_Near_Call]
; ============================================================================

sub_FFF58E4E:
  ; XREF IN: 0xFFF4BF08(Code_Near_Call), 0xFFF4D363(Code_Near_Jump), 0xFFF4D40A(Code_Near_Call), 0xFFF4D544(Code_Near_Call), 0xFFF4FAD6(Code_Near_Call), 0xFFF51AF0(Code_Near_Call), 0xFFF581F5(Code_Near_Call), 0xFFF58204(Code_Near_Call), ... (+1)
  FFF58E4E  FB4299C70000      mov.l   #byte_C799, r4  ; XREF OUT: 0x0000C799:byte_C799
  FFF58E54  5F25              movu.w  r2, r5
  FFF58E56  FED542            movu.w  [r5, r4], r2
  FFF58E59  6603              mov.l   #0, r3
  FFF58E5B  0D                bra.s   loc_FFF58E60  ; XREF OUT: 0xFFF58E60:loc_FFF58E60
loc_FFF58E5C:
  ; XREF IN: 0xFFF4D1CB(Code_Near_Jump)
  FFF58E5C  6603              mov.l   #0, r3
  FFF58E5E  5F22              movu.w  r2, r2
loc_FFF58E60:
  ; XREF IN: 0xFFF58E5B(Code_Near_Jump)
  FFF58E60  7100EC            add     #-14h, sp, sp
  FFF58E63  6605              mov.l   #0, r5
  FFF58E65  C303              mov.b   r3, 14h+var_14[sp]
  FFF58E67  800D              mov.b   r5, 14h+var_13[sp]
  FFF58E69  8085              mov.b   r5, 14h+var_12[sp]
  FFF58E6B  3C0401            mov.b   #1, 14h+var_10[sp]
  FFF58E6E  9102              mov.w   r2, 14h+var_C[sp]
  FFF58E70  A089              mov.l   r1, 14h+var_8[sp]
  FFF58E72  EF01              mov.l   sp, r1
  FFF58E74  05F478FF          bsr.a   sub_FFF50768  ; XREF OUT: 0xFFF50768:sub_FFF50768
  FFF58E78  6705              rtsd    #5
