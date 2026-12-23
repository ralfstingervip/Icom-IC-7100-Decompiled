; ============================================================================
; Function: sub_FFF5E1E1
; Address:  0xFFF5E1E1 - 0xFFF5E20D (size=44 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0DEE0 (sub_FFF0C94B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5DB6B (sub_FFF5DB6B) [Code_Near_Jump]
; ============================================================================

sub_FFF5E1E1:
  ; XREF IN: 0xFFF0DEE0(Code_Near_Call)
  FFF5E1E1  FB52AC140000      mov.l   #byte_14AC, r5  ; XREF OUT: 0x000014AC:byte_14AC
  FFF5E1E7  E351              mov.l   r1, [r5]
  FFF5E1E9  FB52B0140000      mov.l   #byte_14B0, r5  ; XREF OUT: 0x000014B0:byte_14B0
  FFF5E1EF  E352              mov.l   r2, [r5]
  FFF5E1F1  FB52B4140000      mov.l   #byte_14B4, r5  ; XREF OUT: 0x000014B4:byte_14B4
  FFF5E1F7  FBF221160100      mov.l   #byte_11621, r15  ; XREF OUT: 0x00011621:byte_11621
  FFF5E1FD  E353              mov.l   r3, [r5]
  FFF5E1FF  FB52B8140000      mov.l   #byte_14B8, r5  ; XREF OUT: 0x000014B8:byte_14B8
  FFF5E205  F8F427            mov.b   #27h, [r15] ; '''
  FFF5E208  E354              mov.l   r4, [r5]
  FFF5E20A  3861F9            bra.w   sub_FFF5DB6B  ; XREF OUT: 0xFFF5DB6B:sub_FFF5DB6B
