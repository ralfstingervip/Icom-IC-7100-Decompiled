; ============================================================================
; Function: sub_FFF533B5
; Address:  0xFFF533B5 - 0xFFF533BF (size=10 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF50E02 (sub_FFF50D34) [Code_Near_Call]
;   <- 0xFFF5392F (sub_FFF537EE) [Code_Near_Call]
; ============================================================================

sub_FFF533B5:
  ; XREF IN: 0xFFF50E02(Code_Near_Call), 0xFFF5392F(Code_Near_Call)
  FFF533B5  FB5262EB0000      mov.l   #byte_EB62, r5  ; XREF OUT: 0x0000EB62:byte_EB62
  FFF533BB  F15788            bset    #7, 88h[r5].b
  FFF533BE  02                rts
