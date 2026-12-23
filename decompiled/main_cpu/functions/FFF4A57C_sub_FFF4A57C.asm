; ============================================================================
; Function: sub_FFF4A57C
; Address:  0xFFF4A57C - 0xFFF4A586 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF65F52 (sub_FFF65F18) [Code_Near_Call]
; ============================================================================

sub_FFF4A57C:
  ; XREF IN: 0xFFF65F52(Code_Near_Call)
  FFF4A57C  FB42A40C0000      mov.l   #byte_CA4, r4  ; XREF OUT: 0x00000CA4:byte_CA4
  FFF4A582  3C4100            mov.b   #0, 1[r4]
  FFF4A585  02                rts
