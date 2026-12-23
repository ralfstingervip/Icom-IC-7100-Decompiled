; ============================================================================
; Function: sub_FFF40F3A
; Address:  0xFFF40F3A - 0xFFF40F54 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF40EEF (sub_FFF40E55) [Code_Near_Call]
; ============================================================================

sub_FFF40F3A:
  ; XREF IN: 0xFFF40EEF(Code_Near_Call)
  FFF40F3A  FF0521            sub     r2, r1, r5
  FFF40F3D  5B1F              movu.b  r1, r15
  FFF40F3F  5B22              movu.b  r2, r2
  FFF40F41  472F              cmp     r2, r15
  FFF40F43  2806              bge.b   loc_FFF40F49  ; XREF OUT: 0xFFF40F49:loc_FFF40F49
  FFF40F45  5B55              movu.b  r5, r5
  FFF40F47  7E15              neg     r5
loc_FFF40F49:
  ; XREF IN: 0xFFF40F43(Code_Near_Jump)
  FFF40F49  5B55              movu.b  r5, r5
  FFF40F4B  6A15              shar    #1, r5
  FFF40F4D  4BF5              add     r15, r5
  FFF40F4F  4B25              add     r2, r5
  FFF40F51  5B51              movu.b  r5, r1
  FFF40F53  02                rts
