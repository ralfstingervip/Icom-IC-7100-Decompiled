; ============================================================================
; Function: sub_FFF356A7
; Address:  0xFFF356A7 - 0xFFF356AF (size=8 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF0401A (sub_FFF04002) [Code_Near_Call]
;   <- 0xFFF04028 (sub_FFF04002) [Code_Near_Call]
;   <- 0xFFF04036 (sub_FFF04002) [Code_Near_Call]
;   <- 0xFFF04154 (sub_FFF04093) [Code_Near_Call]
;   <- 0xFFF35629 (sub_FFF3560A) [Code_Near_Call]
; ============================================================================

sub_FFF356A7:
  ; XREF IN: 0xFFF0401A(Code_Near_Call), 0xFFF04028(Code_Near_Call), 0xFFF04036(Code_Near_Call), 0xFFF04154(Code_Near_Call), 0xFFF35629(Code_Near_Call)
  FFF356A7  FB5E608008        mov.l   #byte_88060, r5  ; XREF OUT: 0x00088060:byte_88060
  FFF356AC  B859              movu.w  2[r5], r1
  FFF356AE  02                rts
