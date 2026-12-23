; ============================================================================
; Function: sub_8001A8C
; Address:  0x08001A8C - 0x08001A9C (size=16 bytes, chunks=1)
; Callers (2):
;   <- 0x08032CD0 (App_USART3_IRQHandler) [Code_Near_Call]
;   <- 0x08032CEC (App_USART3_IRQHandler) [Code_Near_Call]
; ============================================================================

sub_8001A8C:
  ; XREF IN: 0x08032CD0(Code_Near_Call), 0x08032CEC(Code_Near_Call)
  08001A8C  0122              MOVS    R2, #1
  08001A8E  090A              LSRS    R1, R1, #8
  08001A90  02FA01F1          LSL.W   R1, R2, R1
  08001A94  89B2              UXTH    R1, R1
  08001A96  C943              MVNS    R1, R1
  08001A98  0180              STRH    R1, [R0]
  08001A9A  7047              BX      LR
