; ============================================================================
; Function: sub_FFF1AE0B
; Address:  0xFFF1AE0B - 0xFFF1AE3C (size=49 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2BF73 (sub_FFF2BEFF) [Code_Near_Call]
; ============================================================================

sub_FFF1AE0B:
  ; XREF IN: 0xFFF2BF73(Code_Near_Call)
  FFF1AE0B  A80D              mov.l   arg_0[sp], r5
  FFF1AE0D  5F11              movu.w  r1, r1
  FFF1AE0F  5F22              movu.w  r2, r2
  FFF1AE11  5F33              movu.w  r3, r3
  FFF1AE13  5F44              movu.w  r4, r4
  FFF1AE15  6105              cmp     #0, r5
  FFF1AE17  2013              beq.b   loc_FFF1AE2A  ; XREF OUT: 0xFFF1AE2A:loc_FFF1AE2A
  FFF1AE19  4B41              add     r4, r1
  FFF1AE1B  4731              cmp     r3, r1
  FFF1AE1D  2B08              ble.b   loc_FFF1AE25  ; XREF OUT: 0xFFF1AE25:loc_FFF1AE25
  FFF1AE1F  4B21              add     r2, r1
  FFF1AE21  4331              sub     r3, r1
  FFF1AE23  6011              sub     #1, r1
loc_FFF1AE25:
  ; XREF IN: 0xFFF1AE1D(Code_Near_Jump)
  FFF1AE25  FC1321            max     r2, r1
  FFF1AE28  2E11              bra.b   loc_FFF1AE39  ; XREF OUT: 0xFFF1AE39:loc_FFF1AE39
loc_FFF1AE2A:
  ; XREF IN: 0xFFF1AE17(Code_Near_Jump)
  FFF1AE2A  4341              sub     r4, r1
  FFF1AE2C  4721              cmp     r2, r1
  FFF1AE2E  2808              bge.b   loc_FFF1AE36  ; XREF OUT: 0xFFF1AE36:loc_FFF1AE36
  FFF1AE30  4B31              add     r3, r1
  FFF1AE32  4B21              add     r2, r1
  FFF1AE34  6211              add     #1, r1
loc_FFF1AE36:
  ; XREF IN: 0xFFF1AE2E(Code_Near_Jump)
  FFF1AE36  FC1731            min     r3, r1
loc_FFF1AE39:
  ; XREF IN: 0xFFF1AE28(Code_Near_Jump)
  FFF1AE39  5F11              movu.w  r1, r1
  FFF1AE3B  02                rts
