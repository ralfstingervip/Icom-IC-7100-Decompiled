; ============================================================================
; Function: sub_FFF455E0
; Address:  0xFFF455E0 - 0xFFF455E8 (size=8 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4575A (isr_vec_161) [Code_Near_Call]
; ============================================================================

sub_FFF455E0:
  ; XREF IN: 0xFFF4575A(Code_Near_Call)
  FFF455E0  FB5E708108        mov.l   #byte_88170, r5  ; XREF OUT: 0x00088170:byte_88170
  FFF455E5  F05C              bclr    #4, [r5].b
  FFF455E7  02                rts
