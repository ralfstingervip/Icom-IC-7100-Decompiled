; ============================================================================
; Function: sub_FFF3FBCE
; Address:  0xFFF3FBCE - 0xFFF3FBED (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3FC20 (sub_FFF0D4A6) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF0E540 (sub_FFF0E540) [Code_Near_Call]
;   -> 0xFFF35ACD (sub_FFF35ACD) [Code_Near_Call]
; ============================================================================

sub_FFF3FBCE:
  ; XREF IN: 0xFFF3FC20(Code_Near_Call)
  FFF3FBCE  6E68              pushm   r6-r8
  FFF3FBD0  EF16              mov.l   r1, r6
  FFF3FBD2  EC11              mov.l   [r1], r1
  FFF3FBD4  EF37              mov.l   r3, r7
  FFF3FBD6  EF28              mov.l   r2, r8
  FFF3FBD8  0568E9FC          bsr.a   sub_FFF0E540  ; XREF OUT: 0xFFF0E540:sub_FFF0E540
  FFF3FBDC  7C71              btst    #7, r1
  FFF3FBDE  12                beq.s   loc_FFF3FBE8  ; XREF OUT: 0xFFF3FBE8:loc_FFF3FBE8
  FFF3FBDF  F87401            mov.b   #1, [r7]
  FFF3FBE2  EF61              mov.l   r6, r1
  FFF3FBE4  05E95EFF          bsr.a   sub_FFF35ACD  ; XREF OUT: 0xFFF35ACD:sub_FFF35ACD
loc_FFF3FBE8:
  ; XREF IN: 0xFFF3FBDE(Code_Near_Jump)
  FFF3FBE8  5B81              movu.b  r8, r1
  FFF3FBEA  3F6803            rtsd    #0Ch, r6-r8
