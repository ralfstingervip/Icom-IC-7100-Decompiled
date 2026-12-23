; ============================================================================
; Function: sub_FFF407DE
; Address:  0xFFF407DE - 0xFFF407ED (size=15 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF40165 (isr_vec_111) [Code_Near_Call]
; ============================================================================

sub_FFF407DE:
  ; XREF IN: 0xFFF40165(Code_Near_Call)
  FFF407DE  FB42340A0000      mov.l   #byte_A34, r4  ; XREF OUT: 0x00000A34:byte_A34
  FFF407E4  5D4565            movu.w  0CAh[r4], r5
  FFF407E7  6215              add     #1, r5
  FFF407E9  D74565            mov.w   r5, 0CAh[r4]
  FFF407EC  02                rts
