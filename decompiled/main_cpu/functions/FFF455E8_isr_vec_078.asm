; ============================================================================
; Function: isr_vec_078
; Address:  0xFFF455E8 - 0xFFF455FB (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF00138 (non-func) [Code_Near_Jump]
; ============================================================================

isr_vec_078:
  ; XREF IN: 0xFFF00138(Code_Near_Jump)
  FFF455E8  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF455ED  FB4272370000      mov.l   #byte_3772, r4  ; XREF OUT: 0x00003772:byte_3772
  FFF455F3  F1584E            bclr    #0, 4Eh[r5].b
  FFF455F6  F9446301          mov.b   #1, 63h[r4]
  FFF455FA  02                rts
