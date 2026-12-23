; ============================================================================
; Function: sub_FFF0F0B0
; Address:  0xFFF0F0B0 - 0xFFF0F141 (size=145 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F170 (sub_FFF0F15C) [Code_Near_Jump]
; ============================================================================

sub_FFF0F0B0:
  ; XREF IN: 0xFFF0F170(Code_Near_Jump)
  FFF0F0B0  FB12018D0000      mov.l   #byte_8D01, r1  ; XREF OUT: 0x00008D01:byte_8D01
  FFF0F0B6  B11C              movu.b  5[r1], r4
  FFF0F0B8  B113              movu.b  4[r1], r3
  FFF0F0BA  6214              add     #1, r4
  FFF0F0BC  811C              mov.b   r4, 5[r1]
  FFF0F0BE  6173              cmp     #7, r3
  FFF0F0C0  2113              bne.b   loc_FFF0F0D3  ; XREF OUT: 0xFFF0F0D3:loc_FFF0F0D3
  FFF0F0C2  5B44              movu.b  r4, r4
  FFF0F0C4  755421            cmp     #21h, r4 ; '!'
  FFF0F0C7  210C              bne.b   loc_FFF0F0D3  ; XREF OUT: 0xFFF0F0D3:loc_FFF0F0D3
  FFF0F0C9  6213              add     #1, r3
  FFF0F0CB  6604              mov.l   #0, r4
  FFF0F0CD  8113              mov.b   r3, 4[r1]
  FFF0F0CF  5B33              movu.b  r3, r3
  FFF0F0D1  811C              mov.b   r4, 5[r1]
loc_FFF0F0D3:
  ; XREF IN: 0xFFF0F0C0(Code_Near_Jump), 0xFFF0F0C7(Code_Near_Jump)
  FFF0F0D3  6173              cmp     #7, r3
  FFF0F0D5  2B1D              ble.b   loc_FFF0F0F2  ; XREF OUT: 0xFFF0F0F2:loc_FFF0F0F2
  FFF0F0D7  B01C              movu.b  1[r1], r4
  FFF0F0D9  6104              cmp     #0, r4
  FFF0F0DB  2113              bne.b   loc_FFF0F0EE  ; XREF OUT: 0xFFF0F0EE:loc_FFF0F0EE
  FFF0F0DD  5815              movu.b  [r1], r5
  FFF0F0DF  6603              mov.l   #0, r3
  FFF0F0E1  6C15              shll    #1, r5
  FFF0F0E3  7865              bset    #6, r5
  FFF0F0E5  809D              mov.b   r5, 3[r1]
  FFF0F0E7  3D1216            mov.w   #16h, 4[r1]
  FFF0F0EA  754416            mov.l   #16h, r4
  FFF0F0ED  0D                bra.s   loc_FFF0F0F2  ; XREF OUT: 0xFFF0F0F2:loc_FFF0F0F2
loc_FFF0F0EE:
  ; XREF IN: 0xFFF0F0DB(Code_Near_Jump)
  FFF0F0EE  6604              mov.l   #0, r4
  FFF0F0F0  811C              mov.b   r4, 5[r1]
loc_FFF0F0F2:
  ; XREF IN: 0xFFF0F0D5(Code_Near_Jump), 0xFFF0F0ED(Code_Near_Jump)
  FFF0F0F2  6173              cmp     #7, r3
  FFF0F0F4  284C              bge.b   loc_FFF0F140  ; XREF OUT: 0xFFF0F140:loc_FFF0F140
  FFF0F0F6  5B44              movu.b  r4, r4
  FFF0F0F8  755416            cmp     #16h, r4
  FFF0F0FB  2145              bne.b   loc_FFF0F140  ; XREF OUT: 0xFFF0F140:loc_FFF0F140
  FFF0F0FD  B09A              movu.b  3[r1], r2
  FFF0F0FF  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF0F105  EF24              mov.l   r2, r4
  FFF0F107  6414              and     #1, r4
  FFF0F109  F451              btst    #1, [r5].b
  FFF0F10B  200E              beq.b   loc_FFF0F119  ; XREF OUT: 0xFFF0F119:loc_FFF0F119
  FFF0F10D  6104              cmp     #0, r4
  FFF0F10F  1A                bne.s   loc_FFF0F119  ; XREF OUT: 0xFFF0F119:loc_FFF0F119
  FFF0F110  FB523AAA0000      mov.l   #byte_AA3A, r5  ; XREF OUT: 0x0000AA3A:byte_AA3A
  FFF0F116  F056              bset    #6, [r5].b
  FFF0F118  09                bra.s   loc_FFF0F121  ; XREF OUT: 0xFFF0F121:loc_FFF0F121
loc_FFF0F119:
  ; XREF IN: 0xFFF0F10B(Code_Near_Jump), 0xFFF0F10F(Code_Near_Jump)
  FFF0F119  FB523AAA0000      mov.l   #byte_AA3A, r5  ; XREF OUT: 0x0000AA3A:byte_AA3A
  FFF0F11F  F05E              bclr    #6, [r5].b
loc_FFF0F121:
  ; XREF IN: 0xFFF0F118(Code_Near_Jump)
  FFF0F121  6213              add     #1, r3
  FFF0F123  FB42E58C0000      mov.l   #byte_8CE5, r4  ; XREF OUT: 0x00008CE5:byte_8CE5
  FFF0F129  6812              shlr    #1, r2
  FFF0F12B  8113              mov.b   r3, 4[r1]
  FFF0F12D  5B33              movu.b  r3, r3
  FFF0F12F  F84401            mov.b   #1, [r4]
  FFF0F132  809A              mov.b   r2, 3[r1]
  FFF0F134  3C1500            mov.b   #0, 5[r1]
  FFF0F137  6173              cmp     #7, r3
  FFF0F139  1F                bne.s   loc_FFF0F140  ; XREF OUT: 0xFFF0F140:loc_FFF0F140
  FFF0F13A  6615              mov.l   #1, r5
  FFF0F13C  801D              mov.b   r5, 1[r1]
  FFF0F13E  8095              mov.b   r5, 2[r1]
loc_FFF0F140:
  ; XREF IN: 0xFFF0F0F4(Code_Near_Jump), 0xFFF0F0FB(Code_Near_Jump), 0xFFF0F139(Code_Near_Jump)
  FFF0F140  02                rts
