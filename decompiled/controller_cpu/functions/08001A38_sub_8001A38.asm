; ============================================================================
; Function: sub_8001A38
; Address:  0x08001A38 - 0x08001A40 (size=8 bytes, chunks=1)
; Callers (4):
;   <- 0x08001194 (sub_8001174) [Code_Near_Call]
;   <- 0x08001374 (sub_8001348) [Code_Near_Call]
;   <- 0x08032B90 (sub_8032B8C) [Code_Near_Call]
;   <- 0x08032CB0 (App_USART3_IRQHandler) [Code_Near_Call]
; ============================================================================

sub_8001A38:
  ; XREF IN: 0x08001194(Code_Near_Call), 0x08001374(Code_Near_Call), 0x08032B90(Code_Near_Call), 0x08032CB0(Code_Near_Call)
  08001A38  8088              LDRH    R0, [R0,#4]
  08001A3A  C005              LSLS    R0, R0, #0x17
  08001A3C  C00D              LSRS    R0, R0, #0x17
  08001A3E  7047              BX      LR
