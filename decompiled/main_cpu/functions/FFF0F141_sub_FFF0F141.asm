; ============================================================================
; Function: sub_FFF0F141
; Address:  0xFFF0F141 - 0xFFF0F15C (size=27 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF39AF5 (sub_FFF39AF5) [Code_Near_Call]
;   -> 0xFFF0F04D (sub_FFF0F04D) [Code_Near_Jump]
; ============================================================================

sub_FFF0F141:
  ; XREF IN: 0xFFF0EAB2(Data_Offset)
  FFF0F141  05B4A902          bsr.a   sub_FFF39AF5  ; XREF OUT: 0xFFF39AF5:sub_FFF39AF5
  FFF0F145  FB4E007008        mov.l   #ICU_IR_BASE, r4  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF0F14A  5E45D408          movu.w  11A8h[r4], r5
  FFF0F14E  7255000C          add     #0C00h, r5, r5
  FFF0F152  DB45D408          mov.w   r5, 11A8h[r4]
  FFF0F156  F14897            bclr    #0, 97h[r4].b
  FFF0F159  38F4FE            bra.w   sub_FFF0F04D  ; XREF OUT: 0xFFF0F04D:sub_FFF0F04D
