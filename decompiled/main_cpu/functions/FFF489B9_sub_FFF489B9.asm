; ============================================================================
; Function: sub_FFF489B9
; Address:  0xFFF489B9 - 0xFFF489D3 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF54CEA (sub_FFF54CE6) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Call]
; ============================================================================

sub_FFF489B9:
  ; XREF IN: 0xFFF54CEA(Code_Near_Call)
  FFF489B9  7EA6              push.l  r6
  FFF489BB  053CD3FE          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF489BF  FB42100B0000      mov.l   #byte_B10, r4  ; XREF OUT: 0x00000B10:byte_B10
  FFF489C5  5846              movu.b  [r4], r6
  FFF489C7  F84400            mov.b   #0, [r4]
  FFF489CA  054AD3FE          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF489CE  EF61              mov.l   r6, r1
  FFF489D0  3F6601            rtsd    #4, r6-r6
