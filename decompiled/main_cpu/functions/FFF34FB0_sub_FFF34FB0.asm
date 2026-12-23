; ============================================================================
; Function: sub_FFF34FB0
; Address:  0xFFF34FB0 - 0xFFF34FD5 (size=37 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BC90 (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF34FB0:
  ; XREF IN: 0xFFF1BC90(Code_Near_Call)
  FFF34FB0  FB42C0B10000      mov.l   #byte_B1C0, r4  ; XREF OUT: 0x0000B1C0:byte_B1C0
  FFF34FB6  F84400            mov.b   #0, [r4]
  FFF34FB9  FB42C1B10000      mov.l   #byte_B1C1, r4  ; XREF OUT: 0x0000B1C1:byte_B1C1
  FFF34FBF  F84402            mov.b   #2, [r4]
  FFF34FC2  6605              mov.l   #0, r5
  FFF34FC4  FB42C2B10000      mov.l   #byte_B1C2, r4  ; XREF OUT: 0x0000B1C2:byte_B1C2
  FFF34FCA  C345              mov.b   r5, [r4]
  FFF34FCC  FB42C3B10000      mov.l   #byte_B1C3, r4  ; XREF OUT: 0x0000B1C3:byte_B1C3
  FFF34FD2  C345              mov.b   r5, [r4]
  FFF34FD4  02                rts
