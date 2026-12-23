; ============================================================================
; Function: isr_vec_198
; Address:  0xFFF42CB5 - 0xFFF42CCD (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF00318 (non-func) [Code_Near_Jump]
; ============================================================================

isr_vec_198:
  ; XREF IN: 0xFFF00318(Code_Near_Jump)
  FFF42CB5  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF42CBA  F158C6            bclr    #0, 0C6h[r5].b
  FFF42CBD  FB5297DA0000      mov.l   #byte_DA97, r5  ; XREF OUT: 0x0000DA97:byte_DA97
  FFF42CC3  F05F              bclr    #7, [r5].b
  FFF42CC5  FB5E708108        mov.l   #byte_88170, r5  ; XREF OUT: 0x00088170:byte_88170
  FFF42CCA  F058              bclr    #0, [r5].b
  FFF42CCC  02                rts
