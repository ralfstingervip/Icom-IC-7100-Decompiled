; ============================================================================
; Function: sub_FFF53033
; Address:  0xFFF53033 - 0xFFF53046 (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BBBA (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF53033:
  ; XREF IN: 0xFFF1BBBA(Code_Near_Call)
  FFF53033  FB42E7EB0000      mov.l   #byte_EBE7, r4  ; XREF OUT: 0x0000EBE7:byte_EBE7
  FFF53039  FB5262EB0000      mov.l   #byte_EB62, r5  ; XREF OUT: 0x0000EB62:byte_EB62
  FFF5303F  F84500            mov.w   #0, [r4]
  FFF53042  F15F88            bclr    #7, 88h[r5].b
  FFF53045  02                rts
