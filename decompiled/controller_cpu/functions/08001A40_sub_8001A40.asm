; ============================================================================
; Function: sub_8001A40
; Address:  0x08001A40 - 0x08001A4E (size=14 bytes, chunks=1)
; Callers (4):
;   <- 0x08001148 (sub_8001136) [Code_Near_Call]
;   <- 0x0800118A (sub_8001174) [Code_Near_Call]
;   <- 0x0800136C (sub_8001348) [Code_Near_Call]
;   <- 0x08032CA6 (App_USART3_IRQHandler) [Code_Near_Call]
; ============================================================================

sub_8001A40:
  ; XREF IN: 0x08001148(Code_Near_Call), 0x0800118A(Code_Near_Call), 0x0800136C(Code_Near_Call), 0x08032CA6(Code_Near_Call)
  08001A40  0022              MOVS    R2, #0
  08001A42  0088              LDRH    R0, [R0]
  08001A44  0842              TST     R0, R1
  08001A46  18BF              IT NE
  08001A48  0122              MOVNE   R2, #1
  08001A4A  1046              MOV     R0, R2
  08001A4C  7047              BX      LR
