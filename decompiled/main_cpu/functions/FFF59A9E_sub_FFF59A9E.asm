; ============================================================================
; Function: sub_FFF59A9E
; Address:  0xFFF59A9E - 0xFFF59AB8 (size=26 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4B6F6 (sub_FFF4B6F6) [Code_Near_Call]
;   <- 0xFFF4DC24 (sub_FFF4DBF6) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5A09C (sub_FFF5A09C) [Code_Near_Jump]
; ============================================================================

sub_FFF59A9E:
  ; XREF IN: 0xFFF4B6F6(Code_Near_Call), 0xFFF4DC24(Code_Near_Call)
  FFF59A9E  FB120CD00000      mov.l   #byte_D00C, r1  ; XREF OUT: 0x0000D00C:byte_D00C
  FFF59AA4  EF15              mov.l   r1, r5
  FFF59AA6  754432            mov.l   #32h, r4 ; '2'
  FFF59AA9  7543FF            mov.l   #-1, r3
loc_FFF59AAC:
  ; XREF IN: 0xFFF59AB1(Code_Near_Jump)
  FFF59AAC  FD2053            mov.b   r3, [r5+]
  FFF59AAF  6014              sub     #1, r4
  FFF59AB1  21FB              bne.b   loc_FFF59AAC  ; XREF OUT: 0xFFF59AAC:loc_FFF59AAC
  FFF59AB3  6602              mov.l   #0, r2
  FFF59AB5  38E705            bra.w   sub_FFF5A09C  ; XREF OUT: 0xFFF5A09C:sub_FFF5A09C
