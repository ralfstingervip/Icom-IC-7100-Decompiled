; ============================================================================
; Function: sub_FFF6FD88
; Address:  0xFFF6FD88 - 0xFFF6FDBC (size=52 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7001C (sub_FFF70000) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Call]
; ============================================================================

sub_FFF6FD88:
  ; XREF IN: 0xFFF7001C(Code_Near_Call)
  FFF6FD88  6E68              pushm   r6-r8
  FFF6FD8A  EF18              mov.l   r1, r8
  FFF6FD8C  056B5FFC          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF6FD90  FB4296270100      mov.l   #byte_12796, r4  ; XREF OUT: 0x00012796:byte_12796
  FFF6FD96  CC47              mov.b   [r4], r7
  FFF6FD98  FB5297270100      mov.l   #byte_12797, r5  ; XREF OUT: 0x00012797:byte_12797
  FFF6FD9E  5856              movu.b  [r5], r6
  FFF6FDA0  05745FFC          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF6FDA4  F88400            mov.b   #0, [r8]
  FFF6FDA7  7507FF            cmp     #-1, r7
  FFF6FDAA  210D              bne.b   loc_FFF6FDB7  ; XREF OUT: 0xFFF6FDB7:loc_FFF6FDB7
  FFF6FDAC  FB4296270100      mov.l   #byte_12796, r4  ; XREF OUT: 0x00012796:byte_12796
  FFF6FDB2  C386              mov.b   r6, [r8]
  FFF6FDB4  F84400            mov.b   #0, [r4]
loc_FFF6FDB7:
  ; XREF IN: 0xFFF6FDAA(Code_Near_Jump)
  FFF6FDB7  EF71              mov.l   r7, r1
  FFF6FDB9  3F6803            rtsd    #0Ch, r6-r8
