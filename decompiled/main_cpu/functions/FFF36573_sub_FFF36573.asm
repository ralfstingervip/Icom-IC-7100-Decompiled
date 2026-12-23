; ============================================================================
; Function: sub_FFF36573
; Address:  0xFFF36573 - 0xFFF365A3 (size=48 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF1CF80 (sub_FFF1CF3E) [Code_Near_Call]
;   <- 0xFFF3634C (sub_FFF362FF) [Code_Near_Call]
;   <- 0xFFF363FE (sub_FFF363A5) [Code_Near_Call]
;   <- 0xFFF412A8 (sub_FFF411F8) [Code_Near_Call]
;   <- 0xFFF412EE (sub_FFF411F8) [Code_Near_Call]
;   <- 0xFFF4188A (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF418F7 (sub_FFF4184B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF024D5 (sub_FFF024D5) [Code_Near_Call]
; ============================================================================

sub_FFF36573:
  ; XREF IN: 0xFFF1CF80(Code_Near_Call), 0xFFF3634C(Code_Near_Call), 0xFFF363FE(Code_Near_Call), 0xFFF412A8(Code_Near_Call), 0xFFF412EE(Code_Near_Call), 0xFFF4188A(Code_Near_Call), 0xFFF418F7(Code_Near_Call)
  FFF36573  FB3294070000      mov.l   #byte_794, r3  ; XREF OUT: 0x00000794:byte_794
  FFF36579  9131              mov.w   r1, 8[r3]
  FFF3657B  6A81              shar    #8, r1
  FFF3657D  5B11              movu.b  r1, r1
  FFF3657F  0556BFFC          bsr.a   sub_FFF024D5  ; XREF OUT: 0xFFF024D5:sub_FFF024D5
  FFF36583  FB3294070000      mov.l   #byte_794, r3  ; XREF OUT: 0x00000794:byte_794
  FFF36589  B934              movu.w  8[r3], r4
  FFF3658B  5B41              movu.b  r4, r1
  FFF3658D  0548BFFC          bsr.a   sub_FFF024D5  ; XREF OUT: 0xFFF024D5:sub_FFF024D5
  FFF36591  FB5E10C008        mov.l   #byte_8C010, r5  ; XREF OUT: 0x0008C010:byte_8C010
  FFF36596  F15420            bset    #4, 20h[r5].b
  FFF36599  03                nop
  FFF3659A  03                nop
  FFF3659B  03                nop
  FFF3659C  03                nop
  FFF3659D  03                nop
  FFF3659E  03                nop
  FFF3659F  F15C20            bclr    #4, 20h[r5].b
  FFF365A2  02                rts
