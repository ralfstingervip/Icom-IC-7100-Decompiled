; ============================================================================
; Function: sub_FFF58D9A
; Address:  0xFFF58D9A - 0xFFF58DB5 (size=27 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF58DCC (sub_FFF58DB5) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF50768 (sub_FFF50768) [Code_Near_Call]
; ============================================================================

sub_FFF58D9A:
  ; XREF IN: 0xFFF58DCC(Code_Near_Call)
  FFF58D9A  7100E8            add     #-18h, sp, sp
  FFF58D9D  6605              mov.l   #0, r5
  FFF58D9F  9085              mov.w   r5, 18h+var_14[sp]
  FFF58DA1  8185              mov.b   r5, 18h+var_12[sp]
  FFF58DA3  3C0808            mov.b   #8, 18h+var_10[sp]
  FFF58DA6  9181              mov.w   r1, 18h+var_C[sp]
  FFF58DA8  A100              mov.l   sp, 18h+var_8[sp]
  FFF58DAA  710104            add     #18h+var_14, sp, r1
  FFF58DAD  05BB79FF          bsr.a   sub_FFF50768  ; XREF OUT: 0xFFF50768:sub_FFF50768
  FFF58DB1  EC01              mov.l   18h+var_18[sp], r1
  FFF58DB3  6706              rtsd    #6
