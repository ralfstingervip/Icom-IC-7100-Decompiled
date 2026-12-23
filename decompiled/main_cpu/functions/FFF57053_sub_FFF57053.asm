; ============================================================================
; Function: sub_FFF57053
; Address:  0xFFF57053 - 0xFFF57060 (size=13 bytes, chunks=1)
; ============================================================================

sub_FFF57053:
  FFF57053  FB52B40F0000      mov.l   #byte_FB4, r5  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF57059  E351              mov.l   r1, [r5]
  FFF5705B  A05A              mov.l   r2, 4[r5]
  FFF5705D  A0D3              mov.l   r3, 8[r5]
  FFF5705F  02                rts
