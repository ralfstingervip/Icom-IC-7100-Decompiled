; ============================================================================
; Function: sub_FFF1610E
; Address:  0xFFF1610E - 0xFFF1612A (size=28 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1614E (sub_FFF1612A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1ADA0 (sub_FFF1ADA0) [Code_Near_Jump]
; ============================================================================

sub_FFF1610E:
  ; XREF IN: 0xFFF1614E(Code_Near_Call)
  FFF1610E  5B15              movu.b  r1, r5
  FFF16110  EF2F              mov.l   r2, r15
  FFF16112  FB1EFFFF00        mov.l   #byte_FFFF, r1  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF16117  755563            cmp     #63h, r5 ; 'c'
  FFF1611A  2A0F              bgt.b   loc_FFF16129  ; XREF OUT: 0xFFF16129:loc_FFF16129
  FFF1611C  5B34              movu.b  r3, r4
  FFF1611E  754313            mov.l   #13h, r3
  FFF16121  6602              mov.l   #0, r2
  FFF16123  5FF1              movu.w  r15, r1
  FFF16125  047B4C00          bra.a   sub_FFF1ADA0  ; XREF OUT: 0xFFF1ADA0:sub_FFF1ADA0
loc_FFF16129:
  ; XREF IN: 0xFFF1611A(Code_Near_Jump)
  FFF16129  02                rts
