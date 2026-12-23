; ============================================================================
; Function: sub_2B62F
; Address:  0x0002B62F - 0x0002B634 (size=5 bytes, chunks=1)
; Callers (3):
;   <- 0x00022ABC (sub_22A89) [Code_Near_Call]
;   <- 0x00022C09 (sub_22BEB) [Code_Near_Call]
;   <- 0x0002301A (sub_22FE6) [Code_Near_Call]
; ============================================================================

sub_2B62F:
  ; XREF IN: 0x00022ABC(Code_Near_Call), 0x00022C09(Code_Near_Call), 0x0002301A(Code_Near_Call)
  0002B62F  EB0195            mov     XAR1, dbl(*AR0)
  0002B632  4804              ret
