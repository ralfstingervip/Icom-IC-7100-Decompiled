; ============================================================================
; Function: sub_FFF10E8E
; Address:  0xFFF10E8E - 0xFFF10EC0 (size=50 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BC3D (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF10E8E:
  ; XREF IN: 0xFFF1BC3D(Code_Near_Call)
  FFF10E8E  FB4210040000      mov.l   #byte_410, r4  ; XREF OUT: 0x00000410:byte_410
  FFF10E94  F84E000001        mov.l   #byte_10000, [r4]  ; XREF OUT: 0x00010000:byte_10000
  FFF10E99  6602              mov.l   #0, r2
  FFF10E9B  FB1214040000      mov.l   #byte_414, r1  ; XREF OUT: 0x00000414:byte_414
  FFF10EA1  6613              mov.l   #1, r3
  FFF10EA3  7F88              sstr.b
  FFF10EA5  FB1215040000      mov.l   #byte_415, r1  ; XREF OUT: 0x00000415:byte_415
  FFF10EAB  6613              mov.l   #1, r3
  FFF10EAD  6602              mov.l   #0, r2
  FFF10EAF  7F88              sstr.b
  FFF10EB1  6605              mov.l   #0, r5
  FFF10EB3  FB4210040000      mov.l   #byte_410, r4  ; XREF OUT: 0x00000410:byte_410
  FFF10EB9  A0C5              mov.l   r5, 8[r4]
  FFF10EBB  A0CD              mov.l   r5, 0Ch[r4]
  FFF10EBD  A1C5              mov.l   r5, 18h[r4]
  FFF10EBF  02                rts
