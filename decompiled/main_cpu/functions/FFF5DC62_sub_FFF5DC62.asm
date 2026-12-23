; ============================================================================
; Function: sub_FFF5DC62
; Address:  0xFFF5DC62 - 0xFFF5DC84 (size=34 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF5DB98 (sub_FFF5DB98) [Code_Near_Call]
;   -> 0xFFF5DB6B (sub_FFF5DB6B) [Code_Near_Jump]
; ============================================================================

sub_FFF5DC62:
  FFF5DC62  EF12              mov.l   r1, r2
  FFF5DC64  FB123B160100      mov.l   #byte_1163B, r1  ; XREF OUT: 0x0001163B:byte_1163B
  FFF5DC6A  FB36FF            mov.l   #-1, r3
  FFF5DC6D  7F87              smovu
  FFF5DC6F  FB1278140000      mov.l   #byte_1478, r1  ; XREF OUT: 0x00001478:byte_1478
  FFF5DC75  3923FF            bsr.w   sub_FFF5DB98  ; XREF OUT: 0xFFF5DB98:sub_FFF5DB98
  FFF5DC78  FB4221160100      mov.l   #byte_11621, r4  ; XREF OUT: 0x00011621:byte_11621
  FFF5DC7E  F84403            mov.b   #3, [r4]
  FFF5DC81  38EAFE            bra.w   sub_FFF5DB6B  ; XREF OUT: 0xFFF5DB6B:sub_FFF5DB6B
