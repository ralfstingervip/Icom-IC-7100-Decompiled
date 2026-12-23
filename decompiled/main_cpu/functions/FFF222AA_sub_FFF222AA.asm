; ============================================================================
; Function: sub_FFF222AA
; Address:  0xFFF222AA - 0xFFF222C0 (size=22 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF222FA (sub_FFF222FA) [Code_Near_Jump]
; ============================================================================

sub_FFF222AA:
  ; XREF IN: 0xFFF7F3EC(Data_Offset)
  FFF222AA  FB42FBAA0000      mov.l   #byte_AAFB, r4  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF222B0  5845              movu.b  [r4], r5
  FFF222B2  66A1              mov.l   #0Ah, r1
  FFF222B4  6195              cmp     #9, r5
  FFF222B6  10                beq.s   loc_FFF222BE  ; XREF OUT: 0xFFF222BE:loc_FFF222BE
  FFF222B7  EF51              mov.l   r5, r1
  FFF222B9  61A5              cmp     #0Ah, r5
  FFF222BB  1B                bne.s   loc_FFF222BE  ; XREF OUT: 0xFFF222BE:loc_FFF222BE
  FFF222BC  6691              mov.l   #9, r1
loc_FFF222BE:
  ; XREF IN: 0xFFF222B6(Code_Near_Jump), 0xFFF222BB(Code_Near_Jump)
  FFF222BE  2E3C              bra.b   sub_FFF222FA  ; XREF OUT: 0xFFF222FA:sub_FFF222FA
