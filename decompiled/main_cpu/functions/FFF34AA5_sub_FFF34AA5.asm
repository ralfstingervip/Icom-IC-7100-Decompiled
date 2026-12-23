; ============================================================================
; Function: sub_FFF34AA5
; Address:  0xFFF34AA5 - 0xFFF34AB7 (size=18 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF1CF36 (sub_FFF1CF2E) [Code_Near_Call]
;   <- 0xFFF21AD6 (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF24337 (sub_FFF24337) [Code_Near_Call]
;   <- 0xFFF28FF7 (sub_FFF28FBC) [Code_Near_Call]
;   <- 0xFFF34A8D (sub_FFF34A69) [Code_Near_Call]
;   <- 0xFFF3C470 (sub_FFF3C45E) [Code_Near_Call]
;   <- 0xFFF41B93 (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF43644 (sub_FFF4361A) [Code_Near_Call]
; ============================================================================

sub_FFF34AA5:
  ; XREF IN: 0xFFF1CF36(Code_Near_Call), 0xFFF21AD6(Code_Near_Call), 0xFFF24337(Code_Near_Call), 0xFFF28FF7(Code_Near_Call), 0xFFF34A8D(Code_Near_Call), 0xFFF3C470(Code_Near_Call), 0xFFF41B93(Code_Near_Call), 0xFFF43644(Code_Near_Call)
  FFF34AA5  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF34AAB  FB5280B90000      mov.l   #byte_B980, r5  ; XREF OUT: 0x0000B980:byte_B980
  FFF34AB1  F84400            mov.b   #0, [r4]
  FFF34AB4  F054              bset    #4, [r5].b
  FFF34AB6  02                rts
