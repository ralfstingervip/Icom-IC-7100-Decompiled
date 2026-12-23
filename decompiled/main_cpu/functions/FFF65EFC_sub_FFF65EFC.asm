; ============================================================================
; Function: sub_FFF65EFC
; Address:  0xFFF65EFC - 0xFFF65F18 (size=28 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF66D55 (sub_FFF66CAF) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF35081 (sub_FFF35081) [Code_Near_Call]
; ============================================================================

sub_FFF65EFC:
  ; XREF IN: 0xFFF66D55(Code_Near_Call)
  FFF65EFC  7EA6              push.l  r6
  FFF65EFE  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF65F04  EF16              mov.l   r1, r6
  FFF65F06  F454              btst    #4, [r5].b
  FFF65F08  210D              bne.b   loc_FFF65F15  ; XREF OUT: 0xFFF65F15:loc_FFF65F15
  FFF65F0A  5865              movu.b  [r6], r5
  FFF65F0C  6105              cmp     #0, r5
  FFF65F0E  1F                bne.s   loc_FFF65F15  ; XREF OUT: 0xFFF65F15:loc_FFF65F15
  FFF65F0F  0572F1FC          bsr.a   sub_FFF35081  ; XREF OUT: 0xFFF35081:sub_FFF35081
  FFF65F13  8069              mov.b   r1, 1[r6]
loc_FFF65F15:
  ; XREF IN: 0xFFF65F08(Code_Near_Jump), 0xFFF65F0E(Code_Near_Jump)
  FFF65F15  3F6601            rtsd    #4, r6-r6
