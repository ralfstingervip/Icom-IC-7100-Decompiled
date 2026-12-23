; ============================================================================
; Function: sub_FFF4F491
; Address:  0xFFF4F491 - 0xFFF4F4A0 (size=15 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF470BC (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF47184 (sub_FFF47168) [Code_Near_Call]
; ============================================================================

sub_FFF4F491:
  ; XREF IN: 0xFFF470BC(Code_Near_Call), 0xFFF47184(Code_Near_Call)
  FFF4F491  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF4F497  594595            movu.b  95h[r4], r5
  FFF4F49A  6125              cmp     #2, r5
  FFF4F49C  FCDB10            sceq.l  r1
  FFF4F49F  02                rts
