; ============================================================================
; Function: sub_FFF6EBB6
; Address:  0xFFF6EBB6 - 0xFFF6EBE2 (size=44 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6F121 (sub_FFF6EF1D) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Call]
; ============================================================================

sub_FFF6EBB6:
  ; XREF IN: 0xFFF6F121(Code_Near_Call)
  FFF6EBB6  6E67              pushm   r6-r7
  FFF6EBB8  EF17              mov.l   r1, r7
  FFF6EBBA  053D71FC          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF6EBBE  FB427A270100      mov.l   #byte_1277A, r4  ; XREF OUT: 0x0001277A:byte_1277A
  FFF6EBC4  CC45              mov.b   [r4], r5
  FFF6EBC6  6616              mov.l   #1, r6
  FFF6EBC8  6105              cmp     #0, r5
  FFF6EBCA  210F              bne.b   loc_FFF6EBD9  ; XREF OUT: 0xFFF6EBD9:loc_FFF6EBD9
  FFF6EBCC  F84402            mov.b   #2, [r4]
  FFF6EBCF  FB4280270100      mov.l   #byte_12780, r4  ; XREF OUT: 0x00012780:byte_12780
  FFF6EBD5  C347              mov.b   r7, [r4]
  FFF6EBD7  6606              mov.l   #0, r6
loc_FFF6EBD9:
  ; XREF IN: 0xFFF6EBCA(Code_Near_Jump)
  FFF6EBD9  053B71FC          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF6EBDD  EF61              mov.l   r6, r1
  FFF6EBDF  3F6702            rtsd    #8, r6-r7
