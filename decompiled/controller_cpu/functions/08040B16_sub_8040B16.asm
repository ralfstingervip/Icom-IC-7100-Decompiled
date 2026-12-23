; ============================================================================
; Function: sub_8040B16
; Address:  0x08040B16 - 0x08040B1E (size=8 bytes, chunks=1)
; Callers (2):
;   <- 0x0803231C (App_EXTI0_IRQHandler) [Code_Near_Call]
;   <- 0x0803235E (App_EXTI0_IRQHandler) [Code_Near_Call]
; ============================================================================

sub_8040B16:
  ; XREF IN: 0x0803231C(Code_Near_Call), 0x0803235E(Code_Near_Call)
  08040B16  00BF              NOP
  08040B18  0249              LDR     R1, =dword_40010414  ; XREF OUT: 0x08040B24:off_8040B24, 0x40010414:dword_40010414
  08040B1A  0860              STR     R0, [R1]  ; XREF OUT: 0x40010414:dword_40010414
  08040B1C  7047              BX      LR
