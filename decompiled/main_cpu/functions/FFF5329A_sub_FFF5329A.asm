; ============================================================================
; Function: sub_FFF5329A
; Address:  0xFFF5329A - 0xFFF532AD (size=19 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF38B26 (sub_FFF38B22) [Code_Near_Call]
;   <- 0xFFF38B52 (sub_FFF38B4E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4D48E (sub_FFF4D48E) [Code_Near_Call]
; ============================================================================

sub_FFF5329A:
  ; XREF IN: 0xFFF38B26(Code_Near_Call), 0xFFF38B52(Code_Near_Call)
  FFF5329A  FB5262EB0000      mov.l   #byte_EB62, r5  ; XREF OUT: 0x0000EB62:byte_EB62
  FFF532A0  595185            movu.b  85h[r5], r1
  FFF532A3  05EBA1FF          bsr.a   sub_FFF4D48E  ; XREF OUT: 0xFFF4D48E:sub_FFF4D48E
  FFF532A7  6101              cmp     #0, r1
  FFF532A9  FCDB10            sceq.l  r1
  FFF532AC  02                rts
