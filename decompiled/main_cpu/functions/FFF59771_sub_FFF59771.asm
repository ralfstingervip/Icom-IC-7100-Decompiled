; ============================================================================
; Function: sub_FFF59771
; Address:  0xFFF59771 - 0xFFF59793 (size=34 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF59136 (sub_FFF5910A) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF50768 (sub_FFF50768) [Code_Near_Call]
; ============================================================================

sub_FFF59771:
  ; XREF IN: 0xFFF59136(Code_Near_Jump)
  FFF59771  7100EC            add     #-14h, sp, sp
  FFF59774  C301              mov.b   r1, 14h+var_14[sp]
  FFF59776  3C0100            mov.b   #0, 14h+var_13[sp]
  FFF59779  3C0201            mov.b   #1, 14h+var_12[sp]
  FFF5977C  F9020399C70000    mov.l   #byte_C799, 14h+var_8[sp]  ; XREF OUT: 0x0000C799:byte_C799
  FFF59783  F909080807        mov.w   #708h, 14h+var_4[sp]
  FFF59788  3C0405            mov.b   #5, 14h+var_10[sp]
  FFF5978B  EF01              mov.l   sp, r1
  FFF5978D  05DB6FFF          bsr.a   sub_FFF50768  ; XREF OUT: 0xFFF50768:sub_FFF50768
  FFF59791  6705              rtsd    #5
