; ============================================================================
; Function: sub_8001A30
; Address:  0x08001A30 - 0x08001A38 (size=8 bytes, chunks=1)
; Callers (4):
;   <- 0x08001140 (sub_8001136) [Code_Near_Call]
;   <- 0x080329C8 (sub_8032960) [Code_Near_Call]
;   <- 0x08032B6E (sub_8032B38) [Code_Near_Call]
;   <- 0x08032D38 (App_USART3_IRQHandler) [Code_Near_Call]
; ============================================================================

sub_8001A30:
  ; XREF IN: 0x08001140(Code_Near_Call), 0x080329C8(Code_Near_Call), 0x08032B6E(Code_Near_Call), 0x08032D38(Code_Near_Call)
  08001A30  C905              LSLS    R1, R1, #0x17
  08001A32  C90D              LSRS    R1, R1, #0x17
  08001A34  8180              STRH    R1, [R0,#4]
  08001A36  7047              BX      LR
