; ============================================================================
; Function: sub_FFF5E175
; Address:  0xFFF5E175 - 0xFFF5E1A1 (size=44 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0E290 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E2E7 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E331 (sub_FFF0C94B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5DB6B (sub_FFF5DB6B) [Code_Near_Jump]
; ============================================================================

sub_FFF5E175:
  ; XREF IN: 0xFFF0E290(Code_Near_Call), 0xFFF0E2E7(Code_Near_Call), 0xFFF0E331(Code_Near_Call)
  FFF5E175  FB52AC140000      mov.l   #byte_14AC, r5  ; XREF OUT: 0x000014AC:byte_14AC
  FFF5E17B  E351              mov.l   r1, [r5]
  FFF5E17D  FB52B0140000      mov.l   #byte_14B0, r5  ; XREF OUT: 0x000014B0:byte_14B0
  FFF5E183  E352              mov.l   r2, [r5]
  FFF5E185  FB52B4140000      mov.l   #byte_14B4, r5  ; XREF OUT: 0x000014B4:byte_14B4
  FFF5E18B  FBF221160100      mov.l   #byte_11621, r15  ; XREF OUT: 0x00011621:byte_11621
  FFF5E191  E353              mov.l   r3, [r5]
  FFF5E193  FB52B8140000      mov.l   #byte_14B8, r5  ; XREF OUT: 0x000014B8:byte_14B8
  FFF5E199  F8F424            mov.b   #24h, [r15] ; '$'
  FFF5E19C  E354              mov.l   r4, [r5]
  FFF5E19E  38CDF9            bra.w   sub_FFF5DB6B  ; XREF OUT: 0xFFF5DB6B:sub_FFF5DB6B
