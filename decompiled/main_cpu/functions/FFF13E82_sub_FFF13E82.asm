; ============================================================================
; Function: sub_FFF13E82
; Address:  0xFFF13E82 - 0xFFF13E8C (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF66DB2 (sub_FFF66E0D) [Code_Near_Call]
; ============================================================================

sub_FFF13E82:
  ; XREF IN: 0xFFF66DB2(Code_Near_Call)
  FFF13E82  FB42C42C0000      mov.l   #byte_2CC4, r4  ; XREF OUT: 0x00002CC4:byte_2CC4
  FFF13E88  F84500            mov.w   #0, [r4]
  FFF13E8B  02                rts
