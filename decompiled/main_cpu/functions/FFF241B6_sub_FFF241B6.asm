; ============================================================================
; Function: sub_FFF241B6
; Address:  0xFFF241B6 - 0xFFF241DB (size=37 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF167A1 (sub_FFF167A1) [Code_Near_Call]
;   -> 0xFFF145AE (sub_FFF145AE) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
; ============================================================================

sub_FFF241B6:
  ; XREF IN: 0xFFF7F9CC(Data_Offset)
  FFF241B6  7EA6              push.l  r6
  FFF241B8  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF241BE  5851              movu.b  [r5], r1
  FFF241C0  6626              mov.l   #2, r6
  FFF241C2  6131              cmp     #3, r1
  FFF241C4  2A12              bgt.b   loc_FFF241D6  ; XREF OUT: 0xFFF241D6:loc_FFF241D6
  FFF241C6  05DB25FF          bsr.a   sub_FFF167A1  ; XREF OUT: 0xFFF167A1:sub_FFF167A1
  FFF241CA  6611              mov.l   #1, r1
  FFF241CC  05E203FF          bsr.a   sub_FFF145AE  ; XREF OUT: 0xFFF145AE:sub_FFF145AE
  FFF241D0  05389C02          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF241D4  6616              mov.l   #1, r6
loc_FFF241D6:
  ; XREF IN: 0xFFF241C4(Code_Near_Jump)
  FFF241D6  EF61              mov.l   r6, r1
  FFF241D8  3F6601            rtsd    #4, r6-r6
