; ============================================================================
; Function: sub_FFF0BDF1
; Address:  0xFFF0BDF1 - 0xFFF0BDFB (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0BD61 (sub_FFF0BBF7) [Code_Near_Call]
; ============================================================================

sub_FFF0BDF1:
  ; XREF IN: 0xFFF0BD61(Code_Near_Call)
  FFF0BDF1  FB523D8A0000      mov.l   #byte_8A3D, r5  ; XREF OUT: 0x00008A3D:byte_8A3D
  FFF0BDF7  F05F              bclr    #7, [r5].b
  FFF0BDF9  F05E              bclr    #6, [r5].b
