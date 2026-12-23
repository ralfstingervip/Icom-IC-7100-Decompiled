; ============================================================================
; Function: sub_FFF00F33
; Address:  0xFFF00F33 - 0xFFF00F78 (size=69 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF012C8 (sub_FFF012C8) [Code_Near_Call]
;   -> 0xFFF009CB (sub_FFF0097A) [Code_Near_Jump]
; ============================================================================

sub_FFF00F33:
  ; XREF IN: 0xFFF00645(Data_Offset)
  FFF00F33  FB52B0350100      mov.l   #byte_135B0, r5  ; XREF OUT: 0x000135B0:byte_135B0
  FFF00F39  5853              movu.b  [r5], r3
  FFF00F3B  FB427C340100      mov.l   #byte_1347C, r4  ; XREF OUT: 0x0001347C:byte_1347C
  FFF00F41  7135FF            add     #-1, r3, r5
  FFF00F44  6C25              shll    #2, r5
  FFF00F46  4B54              add     r5, r4
  FFF00F48  E341              mov.l   r1, [r4]
  FFF00F4A  FB52B0350100      mov.l   #byte_135B0, r5  ; XREF OUT: 0x000135B0:byte_135B0
  FFF00F50  6614              mov.l   #1, r4
  FFF00F52  FE0354            mov.b   r4, [r3, r5]
  FFF00F55  EF12              mov.l   r1, r2
  FFF00F57  EC11              mov.l   [r1], r1
  FFF00F59  FB3214360100      mov.l   #byte_13614, r3  ; XREF OUT: 0x00013614:byte_13614
  FFF00F5F  6011              sub     #1, r1
  FFF00F61  5B11              movu.b  r1, r1
  FFF00F63  FDC115            shll    #1, r1, r5
  FFF00F66  4B53              add     r5, r3
  FFF00F68  5C34              movu.w  [r3], r4
  FFF00F6A  06952401          or      4[r2].l, r4
  FFF00F6E  D334              mov.w   r4, [r3]
  FFF00F70  05580300          bsr.a   sub_FFF012C8  ; XREF OUT: 0xFFF012C8:sub_FFF012C8
  FFF00F74  0457FAFF          bra.a   loc_FFF009CB  ; XREF OUT: 0xFFF009CB:loc_FFF009CB
