; ============================================================================
; Function: sub_FFF1D3C9
; Address:  0xFFF1D3C9 - 0xFFF1D3D3 (size=10 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF28CA9 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF29045 (sub_FFF28FBC) [Code_Near_Call]
; ============================================================================

sub_FFF1D3C9:
  ; XREF IN: 0xFFF28CA9(Code_Near_Call), 0xFFF29045(Code_Near_Call)
  FFF1D3C9  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF1D3CE  F25C0802          bclr    #4, 208h[r5].b
  FFF1D3D2  02                rts
