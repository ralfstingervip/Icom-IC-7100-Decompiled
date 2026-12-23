; ============================================================================
; Function: sub_FFF649B2
; Address:  0xFFF649B2 - 0xFFF64A05 (size=83 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6474D (sub_FFF646A8) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF62870 (sub_FFF62870) [Code_Near_Call]
;   -> 0xFFF628A3 (sub_FFF628A3) [Code_Near_Call]
; ============================================================================

sub_FFF649B2:
  ; XREF IN: 0xFFF6474D(Code_Near_Call)
  FFF649B2  6E68              pushm   r6-r8
  FFF649B4  CC35              mov.b   [r3], r5
  FFF649B6  EF37              mov.l   r3, r7
  FFF649B8  EF28              mov.l   r2, r8
  FFF649BA  EF16              mov.l   r1, r6
  FFF649BC  6105              cmp     #0, r5
  FFF649BE  203B              beq.b   loc_FFF649F9  ; XREF OUT: 0xFFF649F9:loc_FFF649F9
  FFF649C0  6104              cmp     #0, r4
  FFF649C2  2023              beq.b   loc_FFF649E5  ; XREF OUT: 0xFFF649E5:loc_FFF649E5
  FFF649C4  EC61              mov.l   [r6], r1
  FFF649C6  7501FF            cmp     #-1, r1
  FFF649C9  11                beq.s   loc_FFF649D2  ; XREF OUT: 0xFFF649D2:loc_FFF649D2
  FFF649CA  6602              mov.l   #0, r2
  FFF649CC  39A4DE            bsr.w   sub_FFF62870  ; XREF OUT: 0xFFF62870:sub_FFF62870
  FFF649CF  F866FF            mov.l   #-1, [r6]
loc_FFF649D2:
  ; XREF IN: 0xFFF649C9(Code_Near_Jump)
  FFF649D2  FB4286180100      mov.l   #byte_11886, r4  ; XREF OUT: 0x00011886:byte_11886
  FFF649D8  5845              movu.b  [r4], r5
  FFF649DA  6105              cmp     #0, r5
  FFF649DC  11                beq.s   loc_FFF649E5  ; XREF OUT: 0xFFF649E5:loc_FFF649E5
  FFF649DD  F84400            mov.b   #0, [r4]
  FFF649E0  EF81              mov.l   r8, r1
  FFF649E2  39C1DE            bsr.w   sub_FFF628A3  ; XREF OUT: 0xFFF628A3:sub_FFF628A3
loc_FFF649E5:
  ; XREF IN: 0xFFF649C2(Code_Near_Jump), 0xFFF649DC(Code_Near_Jump)
  FFF649E5  FB42BE180100      mov.l   #byte_118BE, r4  ; XREF OUT: 0x000118BE:byte_118BE
  FFF649EB  F84402            mov.b   #2, [r4]
  FFF649EE  FB42AA160100      mov.l   #byte_116AA, r4  ; XREF OUT: 0x000116AA:byte_116AA
  FFF649F4  C074              mov.b   [r7], [r4]
  FFF649F6  3F6803            rtsd    #0Ch, r6-r8
loc_FFF649F9:
  ; XREF IN: 0xFFF649BE(Code_Near_Jump)
  FFF649F9  FB42AA160100      mov.l   #byte_116AA, r4  ; XREF OUT: 0x000116AA:byte_116AA
  FFF649FF  F84400            mov.b   #0, [r4]
  FFF64A02  3F6803            rtsd    #0Ch, r6-r8
