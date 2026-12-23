; ============================================================================
; Function: sub_2B49E
; Address:  0x0002B49E - 0x0002B4B1 (size=19 bytes, chunks=1)
; Callers (3):
;   <- 0x00028630 (sub_285CD) [Code_Near_Call]
;   <- 0x000286AE (sub_28689) [Code_Near_Call]
;   <- 0x00029277 (sub_29252) [Code_Near_Call]
; ============================================================================

sub_2B49E:
  ; XREF IN: 0x00028630(Code_Near_Call), 0x000286AE(Code_Near_Call), 0x00029277(Code_Near_Call)
  0002B49E  4EFF              aadd    #-1, SP
  0002B4A0  C400              mov     T0, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0002B4A2  4215              sub     #1, T1
  0002B4A4  525C              mov     T1, CSR
  0002B4A6  4800              rpt     CSR
  0002B4A8  DE0003            subc    IER0, AC0  ; XREF OUT: 0x00000000:MMR_IER0
  0002B4AB  4E01              aadd    #1, SP
  0002B4AD  2204              mov     AC0, T0
  0002B4AF  4804              ret
