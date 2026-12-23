; ============================================================================
; Function: sub_16171
; Address:  0x00016171 - 0x0001618D (size=28 bytes, chunks=1)
; Callers (1):
;   <- 0x00016942 (sub_16932) [Code_Near_Call]
; ============================================================================

sub_16171:
  ; XREF IN: 0x00016942(Code_Near_Call)
  00016171  FB31FFFF000001    mov     #-1, *(#IFR0)  ; XREF OUT: 0x00000002:MMR_IFR0
  00016178  FB31FFFF000046    mov     #-1, *(#IFR1)  ; XREF OUT: 0x0000008C:MMR_IFR1
  0001617F  E63100000000      mov     #0, *(#IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00016185  E63100000045      mov     #0, *(#IER1)  ; XREF OUT: 0x0000008A:MMR_IER1
  0001618B  4804              ret
