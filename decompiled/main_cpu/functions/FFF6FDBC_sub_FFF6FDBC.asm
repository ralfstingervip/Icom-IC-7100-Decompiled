; ============================================================================
; Function: sub_FFF6FDBC
; Address:  0xFFF6FDBC - 0xFFF6FDDD (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF701CD (sub_FFF70000) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Call]
; ============================================================================

sub_FFF6FDBC:
  ; XREF IN: 0xFFF701CD(Code_Near_Call)
  FFF6FDBC  7EA6              push.l  r6
  FFF6FDBE  05395FFC          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF6FDC2  FB4296270100      mov.l   #byte_12796, r4  ; XREF OUT: 0x00012796:byte_12796
  FFF6FDC8  CC45              mov.b   [r4], r5
  FFF6FDCA  6616              mov.l   #1, r6
  FFF6FDCC  6105              cmp     #0, r5
  FFF6FDCE  1E                bne.s   loc_FFF6FDD4  ; XREF OUT: 0xFFF6FDD4:loc_FFF6FDD4
  FFF6FDCF  F84401            mov.b   #1, [r4]
  FFF6FDD2  6606              mov.l   #0, r6
loc_FFF6FDD4:
  ; XREF IN: 0xFFF6FDCE(Code_Near_Jump)
  FFF6FDD4  05405FFC          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF6FDD8  EF61              mov.l   r6, r1
  FFF6FDDA  3F6601            rtsd    #4, r6-r6
