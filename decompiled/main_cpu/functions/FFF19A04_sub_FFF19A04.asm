; ============================================================================
; Function: sub_FFF19A04
; Address:  0xFFF19A04 - 0xFFF19A8E (size=138 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1997A (sub_FFF19934) [Code_Near_Call]
; ============================================================================

sub_FFF19A04:
  ; XREF IN: 0xFFF1997A(Code_Near_Call)
  FFF19A04  6E68              pushm   r6-r8
  FFF19A06  FB2243DA0000      mov.l   #byte_DA43, r2  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF19A0C  B4A5              movu.b  12h[r2], r5
  FFF19A0E  61A5              cmp     #0Ah, r5
  FFF19A10  2923              blt.b   loc_FFF19A33  ; XREF OUT: 0xFFF19A33:loc_FFF19A33
  FFF19A12  FB4247AA0000      mov.l   #byte_AA47, r4  ; XREF OUT: 0x0000AA47:byte_AA47
  FFF19A18  5845              movu.b  [r4], r5
  FFF19A1A  754380            mov.l   #-80h, r3
  FFF19A1D  5335              and     r3, r5
  FFF19A1F  C345              mov.b   r5, [r4]
  FFF19A21  B04D              movu.b  1[r4], r5
  FFF19A23  5335              and     r3, r5
  FFF19A25  804D              mov.b   r5, 1[r4]
  FFF19A27  B0C5              movu.b  2[r4], r5
  FFF19A29  5335              and     r3, r5
  FFF19A2B  80C5              mov.b   r5, 2[r4]
  FFF19A2D  B0CD              movu.b  3[r4], r5
  FFF19A2F  5335              and     r3, r5
  FFF19A31  80CD              mov.b   r5, 3[r4]
loc_FFF19A33:
  ; XREF IN: 0xFFF19A10(Code_Near_Jump)
  FFF19A33  FB4281B90000      mov.l   #byte_B981, r4  ; XREF OUT: 0x0000B981:byte_B981
  FFF19A39  6607              mov.l   #0, r7
  FFF19A3B  F441              btst    #1, [r4].b
  FFF19A3D  204E              beq.b   loc_FFF19A8B  ; XREF OUT: 0xFFF19A8B:loc_FFF19A8B
  FFF19A3F  FB8247AA0000      mov.l   #byte_AA47, r8  ; XREF OUT: 0x0000AA47:byte_AA47
  FFF19A45  EF8F              mov.l   r8, r15
  FFF19A47  3CA200            mov.b   #0, 12h[r2]
  FFF19A4A  6646              mov.l   #4, r6
  FFF19A4C  FB12642D0000      mov.l   #byte_2D64, r1  ; XREF OUT: 0x00002D64:byte_2D64
loc_FFF19A52:
  ; XREF IN: 0xFFF19A6F(Code_Near_Jump)
  FFF19A52  5C12              movu.w  [r1], r2
  FFF19A54  FD74C221          tst     #21h, r2 ; '!'
  FFF19A58  13                beq.s   loc_FFF19A5B  ; XREF OUT: 0xFFF19A5B:loc_FFF19A5B
  FFF19A59  6617              mov.l   #1, r7
loc_FFF19A5B:
  ; XREF IN: 0xFFF19A58(Code_Near_Jump)
  FFF19A5B  6812              shlr    #1, r2
  FFF19A5D  FDA125            shar    #1, r2, r5
  FFF19A60  7625F000          and     #0F0h, r5
  FFF19A64  64F2              and     #0Fh, r2
  FFF19A66  4B25              add     r2, r5
  FFF19A68  FD20F5            mov.b   r5, [r15+]
  FFF19A6B  6221              add     #2, r1
  FFF19A6D  6016              sub     #1, r6
  FFF19A6F  21E3              bne.b   loc_FFF19A52  ; XREF OUT: 0xFFF19A52:loc_FFF19A52
  FFF19A71  F049              bclr    #1, [r4].b
  FFF19A73  5884              movu.b  [r8], r4
  FFF19A75  458402            cmp     2[r8], r4
  FFF19A78  18                bne.s   loc_FFF19A80  ; XREF OUT: 0xFFF19A80:loc_FFF19A80
  FFF19A79  598401            movu.b  1[r8], r4
  FFF19A7C  458403            cmp     3[r8], r4
  FFF19A7F  13                beq.s   loc_FFF19A82  ; XREF OUT: 0xFFF19A82:loc_FFF19A82
loc_FFF19A80:
  ; XREF IN: 0xFFF19A78(Code_Near_Jump)
  FFF19A80  6617              mov.l   #1, r7
loc_FFF19A82:
  ; XREF IN: 0xFFF19A7F(Code_Near_Jump)
  FFF19A82  6107              cmp     #0, r7
  FFF19A84  17                beq.s   loc_FFF19A8B  ; XREF OUT: 0xFFF19A8B:loc_FFF19A8B
  FFF19A85  F88500            mov.w   #0, [r8]
  FFF19A88  3F6803            rtsd    #0Ch, r6-r8
loc_FFF19A8B:
  ; XREF IN: 0xFFF19A3D(Code_Near_Jump), 0xFFF19A84(Code_Near_Jump)
  FFF19A8B  3F6803            rtsd    #0Ch, r6-r8
