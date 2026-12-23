; ============================================================================
; Function: isr_vec_065
; Address:  0xFFF1D403 - 0xFFF1D432 (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF00104 (non-func) [Code_Near_Jump]
; ============================================================================

isr_vec_065:
  ; XREF IN: 0xFFF00104(Code_Near_Jump)
  FFF1D403  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF1D408  F2580153          bclr    #0, 5301h[r5].b
  FFF1D40C  F2590802          bclr    #1, 208h[r5].b
  FFF1D410  FB3212D60000      mov.l   #byte_D612, r3  ; XREF OUT: 0x0000D612:byte_D612
  FFF1D416  5834              movu.b  [r3], r4
  FFF1D418  FB5E06C008        mov.l   #byte_8C006, r5  ; XREF OUT: 0x0008C006:byte_8C006
  FFF1D41D  6104              cmp     #0, r4
  FFF1D41F  210F              bne.b   loc_FFF1D42E  ; XREF OUT: 0xFFF1D42E:loc_FFF1D42E
  FFF1D421  FB4E01C008        mov.l   #byte_8C001, r4  ; XREF OUT: 0x0008C001:byte_8C001
  FFF1D426  F54140            btst    #1, 40h[r4].b
  FFF1D429  FCE95220          bmgeu   #2, 20h[r5].b
  FFF1D42D  02                rts
loc_FFF1D42E:
  ; XREF IN: 0xFFF1D41F(Code_Near_Jump)
  FFF1D42E  F15A20            bclr    #2, 20h[r5].b
  FFF1D431  02                rts
