; ============================================================================
; Function: sub_FFF59742
; Address:  0xFFF59742 - 0xFFF59771 (size=47 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4BEF0 (sub_FFF4BE64) [Code_Near_Call]
;   <- 0xFFF58F03 (sub_FFF58EEF) [Code_Near_Jump]
;   <- 0xFFF5900E (sub_FFF58FDE) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF50768 (sub_FFF50768) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CD75: '        '
; ============================================================================

sub_FFF59742:
  ; XREF IN: 0xFFF4BEF0(Code_Near_Call), 0xFFF58F03(Code_Near_Jump), 0xFFF5900E(Code_Near_Call)
  FFF59742  7100EC            add     #-14h, sp, sp
  FFF59745  5F22              movu.w  r2, r2
  FFF59747  76028403          cmp     #384h, r2
  FFF5974B  221A              bgeu.b  loc_FFF59765  ; XREF OUT: 0xFFF59765:loc_FFF59765
  FFF5974D  6605              mov.l   #0, r5
  FFF5974F  D305              mov.w   r5, 14h+var_14[sp]
  FFF59751  8085              mov.b   r5, 14h+var_12[sp]
  FFF59753  3C0403            mov.b   #3, 14h+var_10[sp]
  FFF59756  9102              mov.w   r2, 14h+var_C[sp]
  FFF59758  A089              mov.l   r1, 14h+var_8[sp]
  FFF5975A  3D0808            mov.w   #8, 14h+var_4[sp]
  FFF5975D  EF01              mov.l   sp, r1
  FFF5975F  050970FF          bsr.a   sub_FFF50768  ; XREF OUT: 0xFFF50768:sub_FFF50768
  FFF59763  6705              rtsd    #5
loc_FFF59765:
  ; XREF IN: 0xFFF5974B(Code_Near_Jump)
  FFF59765  FB2275CDF9FF      mov.l   #asc_FFF9CD75, r2; "        "  ; XREF OUT: 0xFFF9CD75:asc_FFF9CD75
  FFF5976B  6683              mov.l   #8, r3
  FFF5976D  7F8F              smovf
  FFF5976F  6705              rtsd    #5
