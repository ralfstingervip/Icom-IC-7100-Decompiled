; ============================================================================
; Function: sub_FFF2DD58
; Address:  0xFFF2DD58 - 0xFFF2DDAA (size=82 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF15698 (sub_FFF15698) [Code_Near_Call]
; ============================================================================

sub_FFF2DD58:
  ; XREF IN: 0xFFF51763(Data_Offset), 0xFFF5542F(Data_Offset), 0xFFF85CFC(Data_Offset)
  FFF2DD58  6E68              pushm   r6-r8
  FFF2DD5A  F84404            mov.b   #4, [r4]
  FFF2DD5D  EF48              mov.l   r4, r8
  FFF2DD5F  B094              movu.b  2[r1], r4
  FFF2DD61  EF16              mov.l   r1, r6
  FFF2DD63  6607              mov.l   #0, r7
  FFF2DD65  6154              cmp     #5, r4
  FFF2DD67  2A26              bgt.b   loc_FFF2DD8D  ; XREF OUT: 0xFFF2DD8D:loc_FFF2DD8D
  FFF2DD69  5865              movu.b  [r6], r5
  FFF2DD6B  6195              cmp     #9, r5
  FFF2DD6D  2125              bne.b   loc_FFF2DD92  ; XREF OUT: 0xFFF2DD92:loc_FFF2DD92
  FFF2DD6F  B06D              movu.b  1[r6], r5
  FFF2DD71  6105              cmp     #0, r5
  FFF2DD73  2A1A              bgt.b   loc_FFF2DD8D  ; XREF OUT: 0xFFF2DD8D:loc_FFF2DD8D
  FFF2DD75  6105              cmp     #0, r5
  FFF2DD77  211B              bne.b   loc_FFF2DD92  ; XREF OUT: 0xFFF2DD92:loc_FFF2DD92
  FFF2DD79  6104              cmp     #0, r4
  FFF2DD7B  2112              bne.b   loc_FFF2DD8D  ; XREF OUT: 0xFFF2DD8D:loc_FFF2DD8D
  FFF2DD7D  B0ED              movu.b  3[r6], r5
  FFF2DD7F  6105              cmp     #0, r5
  FFF2DD81  210C              bne.b   loc_FFF2DD8D  ; XREF OUT: 0xFFF2DD8D:loc_FFF2DD8D
  FFF2DD83  B165              movu.b  4[r6], r5
  FFF2DD85  6105              cmp     #0, r5
  FFF2DD87  1E                bne.s   loc_FFF2DD8D  ; XREF OUT: 0xFFF2DD8D:loc_FFF2DD8D
  FFF2DD88  B16D              movu.b  5[r6], r5
  FFF2DD8A  6105              cmp     #0, r5
  FFF2DD8C  16                beq.s   loc_FFF2DD92  ; XREF OUT: 0xFFF2DD92:loc_FFF2DD92
loc_FFF2DD8D:
  ; XREF IN: 0xFFF2DD67(Code_Near_Jump), 0xFFF2DD73(Code_Near_Jump), 0xFFF2DD7B(Code_Near_Jump), 0xFFF2DD81(Code_Near_Jump), 0xFFF2DD87(Code_Near_Jump)
  FFF2DD8D  6617              mov.l   #1, r7
  FFF2DD8F  F88402            mov.b   #2, [r8]
loc_FFF2DD92:
  ; XREF IN: 0xFFF2DD6D(Code_Near_Jump), 0xFFF2DD77(Code_Near_Jump), 0xFFF2DD8C(Code_Near_Jump)
  FFF2DD92  050679FE          bsr.a   sub_FFF15698  ; XREF OUT: 0xFFF15698:sub_FFF15698
  FFF2DD96  6111              cmp     #1, r1
  FFF2DD98  210D              bne.b   loc_FFF2DDA5  ; XREF OUT: 0xFFF2DDA5:loc_FFF2DDA5
  FFF2DD9A  B165              movu.b  4[r6], r5
  FFF2DD9C  6155              cmp     #5, r5
  FFF2DD9E  2B07              ble.b   loc_FFF2DDA5  ; XREF OUT: 0xFFF2DDA5:loc_FFF2DDA5
  FFF2DDA0  6617              mov.l   #1, r7
  FFF2DDA2  F88402            mov.b   #2, [r8]
loc_FFF2DDA5:
  ; XREF IN: 0xFFF2DD98(Code_Near_Jump), 0xFFF2DD9E(Code_Near_Jump)
  FFF2DDA5  EF71              mov.l   r7, r1
  FFF2DDA7  3F6803            rtsd    #0Ch, r6-r8
