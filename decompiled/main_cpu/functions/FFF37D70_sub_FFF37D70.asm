; ============================================================================
; Function: sub_FFF37D70
; Address:  0xFFF37D70 - 0xFFF37DCC (size=92 bytes, chunks=1)
; ============================================================================

sub_FFF37D70:
  ; XREF IN: 0xFFF80144(Data_Offset), 0xFFF80174(Data_Offset), 0xFFF801A4(Data_Offset), 0xFFF801D4(Data_Offset), 0xFFF80204(Data_Offset), 0xFFF80294(Data_Offset), 0xFFF802C4(Data_Offset)
  FFF37D70  6E6A              pushm   r6-r10
  FFF37D72  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF37D78  5845              movu.b  [r4], r5
  FFF37D7A  FB9204FEF7FF      mov.l   #unk_FFF7FE04, r9  ; XREF OUT: 0xFFF7FE04:unk_FFF7FE04
  FFF37D80  751530            mul     #30h, r5 ; '0'
  FFF37D83  4B59              add     r5, r9
  FFF37D85  594A02            movu.b  2[r4], r10
  FFF37D88  6607              mov.l   #0, r7
loc_FFF37D8A:
  ; XREF IN: 0xFFF37DC7(Code_Near_Jump)
  FFF37D8A  6606              mov.l   #0, r6
  FFF37D8C  6608              mov.l   #0, r8
loc_FFF37D8E:
  ; XREF IN: 0xFFF37DC1(Code_Near_Jump)
  FFF37D8E  5B77              movu.b  r7, r7
  FFF37D90  459701            cmp     1[r9], r7
  FFF37D93  2B10              ble.b   loc_FFF37DA3  ; XREF OUT: 0xFFF37DA3:loc_FFF37DA3
  FFF37D95  FB52B0070000      mov.l   #byte_7B0, r5  ; XREF OUT: 0x000007B0:byte_7B0
  FFF37D9B  7544FF            mov.l   #-1, r4
  FFF37D9E  FE0654            mov.b   r4, [r6, r5]
  FFF37DA1  2E16              bra.b   loc_FFF37DB7  ; XREF OUT: 0xFFF37DB7:loc_FFF37DB7
loc_FFF37DA3:
  ; XREF IN: 0xFFF37D93(Code_Near_Jump)
  FFF37DA3  ED9505            mov.l   14h[r9], r5
  FFF37DA6  EF71              mov.l   r7, r1
  FFF37DA8  7F15              jsr     r5
  FFF37DAA  6101              cmp     #0, r1
  FFF37DAC  2111              bne.b   loc_FFF37DBD  ; XREF OUT: 0xFFF37DBD:loc_FFF37DBD
  FFF37DAE  FB52B0070000      mov.l   #byte_7B0, r5  ; XREF OUT: 0x000007B0:byte_7B0
  FFF37DB4  FE0657            mov.b   r7, [r6, r5]
loc_FFF37DB7:
  ; XREF IN: 0xFFF37DA1(Code_Near_Jump)
  FFF37DB7  6216              add     #1, r6
  FFF37DB9  5B66              movu.b  r6, r6
  FFF37DBB  EF68              mov.l   r6, r8
loc_FFF37DBD:
  ; XREF IN: 0xFFF37DAC(Code_Near_Jump)
  FFF37DBD  6217              add     #1, r7
  FFF37DBF  6148              cmp     #4, r8
  FFF37DC1  29CD              blt.b   loc_FFF37D8E  ; XREF OUT: 0xFFF37D8E:loc_FFF37D8E
  FFF37DC3  5B77              movu.b  r7, r7
  FFF37DC5  47A7              cmp     r10, r7
  FFF37DC7  2BC3              ble.b   loc_FFF37D8A  ; XREF OUT: 0xFFF37D8A:loc_FFF37D8A
  FFF37DC9  3F6A05            rtsd    #14h, r6-r10
