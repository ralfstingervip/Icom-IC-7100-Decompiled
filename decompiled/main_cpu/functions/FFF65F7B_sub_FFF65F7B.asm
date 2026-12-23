; ============================================================================
; Function: sub_FFF65F7B
; Address:  0xFFF65F7B - 0xFFF65F84 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF13D53 (isr_vec_200) [Code_Near_Call]
; ============================================================================

sub_FFF65F7B:
  ; XREF IN: 0xFFF13D53(Code_Near_Call)
  FFF65F7B  FB421B1C0100      mov.l   #byte_11C1B, r4  ; XREF OUT: 0x00011C1B:byte_11C1B
  FFF65F81  5841              movu.b  [r4], r1
  FFF65F83  02                rts
