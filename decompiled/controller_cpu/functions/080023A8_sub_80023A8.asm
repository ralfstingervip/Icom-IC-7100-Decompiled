; ============================================================================
; Function: sub_80023A8
; Address:  0x080023A8 - 0x080023B0 (size=8 bytes, chunks=1)
; Callers (6):
;   <- 0x080023A6 (sub_80023A6) [Code_Near_Jump]
;   <- 0x08031A7C (App_TIM5_IRQHandler) [Code_Near_Call]
;   <- 0x080324C4 (App_TIM6_IRQHandler) [Code_Near_Call]
;   <- 0x080326B4 (sub_8032692) [Code_Near_Call]
;   <- 0x080327B4 (App_TIM3_IRQHandler) [Code_Near_Call]
;   <- 0x08066AA4 (sub_8066A9C) [Code_Near_Call]
; ============================================================================

sub_80023A8:
  ; XREF IN: 0x08031A7C(Code_Near_Call), 0x080324C4(Code_Near_Call), 0x080326B4(Code_Near_Call), 0x080327B4(Code_Near_Call), 0x08066AA4(Code_Near_Call)
  080023A8  00BF              NOP
loc_80023AA:
  ; XREF IN: 0x080023A6(Code_Near_Jump)
  080023AA  C943              MVNS    R1, R1
  080023AC  0182              STRH    R1, [R0,#0x10]
  080023AE  7047              BX      LR
