; ============================================================================
; Function: sub_FFF0F15C
; Address:  0xFFF0F15C - 0xFFF0F173 (size=23 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF0F0B0 (sub_FFF0F0B0) [Code_Near_Jump]
; ============================================================================

sub_FFF0F15C:
  ; XREF IN: 0xFFF0EAF5(Data_Offset)
  FFF0F15C  FB4E007008        mov.l   #ICU_IR_BASE, r4  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF0F161  5E45D408          movu.w  11A8h[r4], r5
  FFF0F165  7255000C          add     #0C00h, r5, r5
  FFF0F169  DB45D408          mov.w   r5, 11A8h[r4]
  FFF0F16D  F14897            bclr    #0, 97h[r4].b
  FFF0F170  3840FF            bra.w   sub_FFF0F0B0  ; XREF OUT: 0xFFF0F0B0:sub_FFF0F0B0
