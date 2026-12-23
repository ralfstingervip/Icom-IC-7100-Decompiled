; ============================================================================
; Function: sub_FFF5E8B9
; Address:  0xFFF5E8B9 - 0xFFF5E8DA (size=33 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF69220 (sub_FFF691DF) [Code_Near_Call]
;   <- 0xFFF6954C (sub_FFF69424) [Code_Near_Call]
; ============================================================================

sub_FFF5E8B9:
  ; XREF IN: 0xFFF69220(Code_Near_Call), 0xFFF6954C(Code_Near_Call)
  FFF5E8B9  6643              mov.l   #4, r3
  FFF5E8BB  FB4260130000      mov.l   #byte_1360, r4  ; XREF OUT: 0x00001360:byte_1360
  FFF5E8C1  FB52B2150100      mov.l   #byte_115B2, r5  ; XREF OUT: 0x000115B2:byte_115B2
  FFF5E8C7  6602              mov.l   #0, r2
loc_FFF5E8C9:
  ; XREF IN: 0xFFF5E8D7(Code_Near_Jump)
  FFF5E8C9  C352              mov.b   r2, [r5]
  FFF5E8CB  C342              mov.b   r2, [r4]
  FFF5E8CD  8542              mov.b   r2, 14h[r4]
  FFF5E8CF  715515            add     #15h, r5, r5
  FFF5E8D2  714430            add     #30h, r4, r4 ; '0'
  FFF5E8D5  6013              sub     #1, r3
  FFF5E8D7  21F2              bne.b   loc_FFF5E8C9  ; XREF OUT: 0xFFF5E8C9:loc_FFF5E8C9
  FFF5E8D9  02                rts
