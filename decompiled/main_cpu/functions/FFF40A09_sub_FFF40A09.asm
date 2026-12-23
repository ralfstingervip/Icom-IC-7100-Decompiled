; ============================================================================
; Function: sub_FFF40A09
; Address:  0xFFF40A09 - 0xFFF40A13 (size=10 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4075B (sub_FFF4075B) [Code_Near_Call]
;   <- 0xFFF407CE (sub_FFF407CE) [Code_Near_Jump]
; ============================================================================

sub_FFF40A09:
  ; XREF IN: 0xFFF4075B(Code_Near_Call), 0xFFF407CE(Code_Near_Jump)
  FFF40A09  FB52340A0000      mov.l   #byte_A34, r5  ; XREF OUT: 0x00000A34:byte_A34
  FFF40A0F  595155            movu.b  55h[r5], r1
  FFF40A12  02                rts
