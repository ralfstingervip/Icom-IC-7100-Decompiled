; ============================================================================
; Function: sub_FFF3DD02
; Address:  0xFFF3DD02 - 0xFFF3DD13 (size=17 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3DEA8 (sub_FFF3DEA8) [Code_Near_Call]
;   -> 0xFFF3DFF7 (sub_FFF3DFF7) [Code_Near_Jump]
; ============================================================================

sub_FFF3DD02:
  FFF3DD02  FB5282D90000      mov.l   #byte_D982, r5  ; XREF OUT: 0x0000D982:byte_D982
  FFF3DD08  7C01              btst    #0, r1
  FFF3DD0A  FCE052            bmgeu   #0, [r5].b
  FFF3DD0D  399B01            bsr.w   sub_FFF3DEA8  ; XREF OUT: 0xFFF3DEA8:sub_FFF3DEA8
  FFF3DD10  38E702            bra.w   sub_FFF3DFF7  ; XREF OUT: 0xFFF3DFF7:sub_FFF3DFF7
