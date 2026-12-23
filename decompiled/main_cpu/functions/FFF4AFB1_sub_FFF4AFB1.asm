; ============================================================================
; Function: sub_FFF4AFB1
; Address:  0xFFF4AFB1 - 0xFFF4AFCF (size=30 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4DC5D (sub_FFF4DC4D) [Code_Near_Call]
; ============================================================================

sub_FFF4AFB1:
  ; XREF IN: 0xFFF4DC5D(Code_Near_Call)
  FFF4AFB1  FB3222C30000      mov.l   #byte_C322, r3  ; XREF OUT: 0x0000C322:byte_C322
  FFF4AFB7  FB42D83F0000      mov.l   #byte_3FD8, r4  ; XREF OUT: 0x00003FD8:byte_3FD8
  FFF4AFBD  C834EA02          mov.b   [r3], 2EAh[r4]
  FFF4AFC1  C93401E902        mov.b   1[r3], 2E9h[r4]
  FFF4AFC6  FB422BDD0000      mov.l   #byte_DD2B, r4  ; XREF OUT: 0x0000DD2B:byte_DD2B
  FFF4AFCC  F84400            mov.b   #0, [r4]
