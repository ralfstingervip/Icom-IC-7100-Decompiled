; ============================================================================
; Function: sub_FFF58E07
; Address:  0xFFF58E07 - 0xFFF58E22 (size=27 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF58E36 (sub_FFF58E22) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF50768 (sub_FFF50768) [Code_Near_Call]
; ============================================================================

sub_FFF58E07:
  ; XREF IN: 0xFFF58E36(Code_Near_Jump)
  FFF58E07  7100E8            add     #-18h, sp, sp
  FFF58E0A  E302              mov.l   r2, 18h+var_18[sp]
  FFF58E0C  3D0200            mov.w   #0, 18h+var_14[sp]
  FFF58E0F  3C0601            mov.b   #1, 18h+var_12[sp]
  FFF58E12  3C0808            mov.b   #8, 18h+var_10[sp]
  FFF58E15  9181              mov.w   r1, 18h+var_C[sp]
  FFF58E17  A100              mov.l   sp, 18h+var_8[sp]
  FFF58E19  710104            add     #18h+var_14, sp, r1
  FFF58E1C  054C79FF          bsr.a   sub_FFF50768  ; XREF OUT: 0xFFF50768:sub_FFF50768
  FFF58E20  6706              rtsd    #6
