; ============================================================================
; Function: sub_FFF1671C
; Address:  0xFFF1671C - 0xFFF16738 (size=28 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF16600 (sub_FFF16573) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF145AE (sub_FFF145AE) [Code_Near_Jump]
; ============================================================================

sub_FFF1671C:
  ; XREF IN: 0xFFF16600(Code_Near_Call)
  FFF1671C  FB12FA050000      mov.l   #byte_5FA, r1  ; XREF OUT: 0x000005FA:byte_5FA
  FFF16722  6643              mov.l   #4, r3
  FFF16724  754220            mov.l   #20h, r2 ; ' '
  FFF16727  7F88              sstr.b
  FFF16729  FB4250050000      mov.l   #byte_550, r4  ; XREF OUT: 0x00000550:byte_550
  FFF1672F  F9455700          mov.w   #0, 0AEh[r4]
  FFF16733  6611              mov.l   #1, r1
  FFF16735  3879DE            bra.w   sub_FFF145AE  ; XREF OUT: 0xFFF145AE:sub_FFF145AE
