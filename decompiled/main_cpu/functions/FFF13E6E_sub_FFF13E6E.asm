; ============================================================================
; Function: sub_FFF13E6E
; Address:  0xFFF13E6E - 0xFFF13E78 (size=10 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF678EA (sub_FFF6782F) [Code_Near_Call]
;   <- 0xFFF678FA (sub_FFF6782F) [Code_Near_Call]
;   <- 0xFFF679FB (sub_FFF67918) [Code_Near_Call]
;   <- 0xFFF67A79 (sub_FFF67A06) [Code_Near_Call]
;   <- 0xFFF67AD3 (sub_FFF67A8A) [Code_Near_Call]
;   <- 0xFFF67DB3 (sub_FFF67B96) [Code_Near_Call]
; ============================================================================

sub_FFF13E6E:
  ; XREF IN: 0xFFF678EA(Code_Near_Call), 0xFFF678FA(Code_Near_Call), 0xFFF679FB(Code_Near_Call), 0xFFF67A79(Code_Near_Call), 0xFFF67AD3(Code_Near_Call), 0xFFF67DB3(Code_Near_Call)
  FFF13E6E  FB42918D0000      mov.l   #byte_8D91, r4  ; XREF OUT: 0x00008D91:byte_8D91
  FFF13E74  F84400            mov.b   #0, [r4]
  FFF13E77  02                rts
