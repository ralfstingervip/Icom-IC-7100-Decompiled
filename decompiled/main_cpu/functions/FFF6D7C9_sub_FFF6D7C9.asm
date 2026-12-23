; ============================================================================
; Function: sub_FFF6D7C9
; Address:  0xFFF6D7C9 - 0xFFF6D7FD (size=52 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6DAAE (sub_FFF6DA93) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Call]
; ============================================================================

sub_FFF6D7C9:
  ; XREF IN: 0xFFF6DAAE(Code_Near_Call)
  FFF6D7C9  6E68              pushm   r6-r8
  FFF6D7CB  EF18              mov.l   r1, r8
  FFF6D7CD  052A85FC          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF6D7D1  FB42B4200100      mov.l   #byte_120B4, r4  ; XREF OUT: 0x000120B4:byte_120B4
  FFF6D7D7  CC47              mov.b   [r4], r7
  FFF6D7D9  FB52B5200100      mov.l   #byte_120B5, r5  ; XREF OUT: 0x000120B5:byte_120B5
  FFF6D7DF  5856              movu.b  [r5], r6
  FFF6D7E1  053385FC          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF6D7E5  F88400            mov.b   #0, [r8]
  FFF6D7E8  7507FF            cmp     #-1, r7
  FFF6D7EB  210D              bne.b   loc_FFF6D7F8  ; XREF OUT: 0xFFF6D7F8:loc_FFF6D7F8
  FFF6D7ED  FB42B4200100      mov.l   #byte_120B4, r4  ; XREF OUT: 0x000120B4:byte_120B4
  FFF6D7F3  C386              mov.b   r6, [r8]
  FFF6D7F5  F84400            mov.b   #0, [r4]
loc_FFF6D7F8:
  ; XREF IN: 0xFFF6D7EB(Code_Near_Jump)
  FFF6D7F8  EF71              mov.l   r7, r1
  FFF6D7FA  3F6803            rtsd    #0Ch, r6-r8
