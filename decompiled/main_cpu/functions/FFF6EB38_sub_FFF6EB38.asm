; ============================================================================
; Function: sub_FFF6EB38
; Address:  0xFFF6EB38 - 0xFFF6EB6C (size=52 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6EF3B (sub_FFF6EF1D) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Call]
; ============================================================================

sub_FFF6EB38:
  ; XREF IN: 0xFFF6EF3B(Code_Near_Call)
  FFF6EB38  6E68              pushm   r6-r8
  FFF6EB3A  EF18              mov.l   r1, r8
  FFF6EB3C  05BB71FC          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF6EB40  FB427A270100      mov.l   #byte_1277A, r4  ; XREF OUT: 0x0001277A:byte_1277A
  FFF6EB46  CC47              mov.b   [r4], r7
  FFF6EB48  FB527B270100      mov.l   #byte_1277B, r5  ; XREF OUT: 0x0001277B:byte_1277B
  FFF6EB4E  5856              movu.b  [r5], r6
  FFF6EB50  05C471FC          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF6EB54  F88400            mov.b   #0, [r8]
  FFF6EB57  7507FF            cmp     #-1, r7
  FFF6EB5A  210D              bne.b   loc_FFF6EB67  ; XREF OUT: 0xFFF6EB67:loc_FFF6EB67
  FFF6EB5C  FB427A270100      mov.l   #byte_1277A, r4  ; XREF OUT: 0x0001277A:byte_1277A
  FFF6EB62  C386              mov.b   r6, [r8]
  FFF6EB64  F84400            mov.b   #0, [r4]
loc_FFF6EB67:
  ; XREF IN: 0xFFF6EB5A(Code_Near_Jump)
  FFF6EB67  EF71              mov.l   r7, r1
  FFF6EB69  3F6803            rtsd    #0Ch, r6-r8
