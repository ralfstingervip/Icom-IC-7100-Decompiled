; ============================================================================
; Function: sub_FFF5E20D
; Address:  0xFFF5E20D - 0xFFF5E231 (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0DCE4 (sub_FFF0C94B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5DB6B (sub_FFF5DB6B) [Code_Near_Jump]
; ============================================================================

sub_FFF5E20D:
  ; XREF IN: 0xFFF0DCE4(Code_Near_Call)
  FFF5E20D  FB52AC140000      mov.l   #byte_14AC, r5  ; XREF OUT: 0x000014AC:byte_14AC
  FFF5E213  E351              mov.l   r1, [r5]
  FFF5E215  FB52B4140000      mov.l   #byte_14B4, r5  ; XREF OUT: 0x000014B4:byte_14B4
  FFF5E21B  FB4221160100      mov.l   #byte_11621, r4  ; XREF OUT: 0x00011621:byte_11621
  FFF5E221  E352              mov.l   r2, [r5]
  FFF5E223  FB52B8140000      mov.l   #byte_14B8, r5  ; XREF OUT: 0x000014B8:byte_14B8
  FFF5E229  F84428            mov.b   #28h, [r4] ; '('
  FFF5E22C  E353              mov.l   r3, [r5]
  FFF5E22E  383DF9            bra.w   sub_FFF5DB6B  ; XREF OUT: 0xFFF5DB6B:sub_FFF5DB6B
