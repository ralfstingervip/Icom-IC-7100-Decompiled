; ============================================================================
; Function: sub_FFF6FDDD
; Address:  0xFFF6FDDD - 0xFFF6FDFE (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7013B (sub_FFF70000) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Call]
; ============================================================================

sub_FFF6FDDD:
  ; XREF IN: 0xFFF7013B(Code_Near_Call)
  FFF6FDDD  7EA6              push.l  r6
  FFF6FDDF  05185FFC          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF6FDE3  FB4296270100      mov.l   #byte_12796, r4  ; XREF OUT: 0x00012796:byte_12796
  FFF6FDE9  CC45              mov.b   [r4], r5
  FFF6FDEB  6616              mov.l   #1, r6
  FFF6FDED  6105              cmp     #0, r5
  FFF6FDEF  1E                bne.s   loc_FFF6FDF5  ; XREF OUT: 0xFFF6FDF5:loc_FFF6FDF5
  FFF6FDF0  F84402            mov.b   #2, [r4]
  FFF6FDF3  6606              mov.l   #0, r6
loc_FFF6FDF5:
  ; XREF IN: 0xFFF6FDEF(Code_Near_Jump)
  FFF6FDF5  051F5FFC          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF6FDF9  EF61              mov.l   r6, r1
  FFF6FDFB  3F6601            rtsd    #4, r6-r6
