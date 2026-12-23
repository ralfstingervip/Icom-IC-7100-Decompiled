; ============================================================================
; Function: sub_8001E3E
; Address:  0x08001E3E - 0x08001E44 (size=6 bytes, chunks=1)
; Callers (10):
;   <- 0x0803123E (sub_80311C4) [Code_Near_Call]
;   <- 0x08031636 (sub_8031622) [Code_Near_Call]
;   <- 0x08031670 (sub_8031650) [Code_Near_Call]
;   <- 0x080316CC (sub_8031650) [Code_Near_Call]
;   <- 0x080322A4 (sub_80322A0) [Code_Near_Call]
;   <- 0x08032322 (App_EXTI0_IRQHandler) [Code_Near_Call]
;   <- 0x08032364 (App_EXTI0_IRQHandler) [Code_Near_Call]
;   <- 0x08032444 (sub_8032440) [Code_Near_Call]
;   <- 0x0803245A (sub_8032456) [Code_Near_Call]
;   <- 0x08032650 (sub_803264A) [Code_Near_Call]
; ============================================================================

sub_8001E3E:
  ; XREF IN: 0x0803123E(Code_Near_Call), 0x08031636(Code_Near_Call), 0x08031670(Code_Near_Call), 0x080316CC(Code_Near_Call), 0x080322A4(Code_Near_Call), 0x08032322(Code_Near_Call), 0x08032364(Code_Near_Call), 0x08032444(Code_Near_Call), ... (+2)
  08001E3E  8068              LDR     R0, [R0,#8]
  08001E40  80B2              UXTH    R0, R0
  08001E42  7047              BX      LR
