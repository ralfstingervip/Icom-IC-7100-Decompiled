; ============================================================================
; Function: sub_FFF4F435
; Address:  0xFFF4F435 - 0xFFF4F43F (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4DC8F (sub_FFF4DC4D) [Code_Near_Call]
; ============================================================================

sub_FFF4F435:
  ; XREF IN: 0xFFF4DC8F(Code_Near_Call)
  FFF4F435  FB429AE80000      mov.l   #byte_E89A, r4  ; XREF OUT: 0x0000E89A:byte_E89A
  FFF4F43B  F84500            mov.w   #0, [r4]
  FFF4F43E  02                rts
