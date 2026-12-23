; ============================================================================
; Function: sub_FFF19D51
; Address:  0xFFF19D51 - 0xFFF19D6B (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF19D4B (isr_vec_104) [Code_Near_Call]
; ============================================================================

sub_FFF19D51:
  ; XREF IN: 0xFFF19D4B(Code_Near_Call)
  FFF19D51  FB5E108108        mov.l   #byte_88110, r5  ; XREF OUT: 0x00088110:byte_88110
  FFF19D56  3D5300            mov.w   #0, 6[r5]
  FFF19D59  FB5281B90000      mov.l   #byte_B981, r5  ; XREF OUT: 0x0000B981:byte_B981
  FFF19D5F  FB424BAA0000      mov.l   #byte_AA4B, r4  ; XREF OUT: 0x0000AA4B:byte_AA4B
  FFF19D65  F058              bclr    #0, [r5].b
  FFF19D67  F84400            mov.b   #0, [r4]
  FFF19D6A  02                rts
