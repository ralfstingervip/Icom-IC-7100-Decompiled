; ============================================================================
; Function: sub_FFF37ED7
; Address:  0xFFF37ED7 - 0xFFF37F68 (size=145 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF50945 (sub_FFF50945) [Code_Near_Call]
; ============================================================================

sub_FFF37ED7:
  ; XREF IN: 0xFFF80234(Data_Offset), 0xFFF80264(Data_Offset)
  FFF37ED7  6E6A              pushm   r6-r10
  FFF37ED9  FBF2AC070000      mov.l   #byte_7AC, r15  ; XREF OUT: 0x000007AC:byte_7AC
  FFF37EDF  58F5              movu.b  [r15], r5
  FFF37EE1  FB9204FEF7FF      mov.l   #unk_FFF7FE04, r9  ; XREF OUT: 0xFFF7FE04:unk_FFF7FE04
  FFF37EE7  751530            mul     #30h, r5 ; '0'
  FFF37EEA  4B59              add     r5, r9
  FFF37EEC  59FA02            movu.b  2[r15], r10
  FFF37EEF  6607              mov.l   #0, r7
loc_FFF37EF1:
  ; XREF IN: 0xFFF37F2E(Code_Near_Jump)
  FFF37EF1  6606              mov.l   #0, r6
  FFF37EF3  6608              mov.l   #0, r8
loc_FFF37EF5:
  ; XREF IN: 0xFFF37F28(Code_Near_Jump)
  FFF37EF5  5B77              movu.b  r7, r7
  FFF37EF7  459701            cmp     1[r9], r7
  FFF37EFA  2B10              ble.b   loc_FFF37F0A  ; XREF OUT: 0xFFF37F0A:loc_FFF37F0A
  FFF37EFC  FB52B0070000      mov.l   #byte_7B0, r5  ; XREF OUT: 0x000007B0:byte_7B0
  FFF37F02  7544FF            mov.l   #-1, r4
  FFF37F05  FE0654            mov.b   r4, [r6, r5]
  FFF37F08  2E16              bra.b   loc_FFF37F1E  ; XREF OUT: 0xFFF37F1E:loc_FFF37F1E
loc_FFF37F0A:
  ; XREF IN: 0xFFF37EFA(Code_Near_Jump)
  FFF37F0A  ED9505            mov.l   14h[r9], r5
  FFF37F0D  EF71              mov.l   r7, r1
  FFF37F0F  7F15              jsr     r5
  FFF37F11  6101              cmp     #0, r1
  FFF37F13  2111              bne.b   loc_FFF37F24  ; XREF OUT: 0xFFF37F24:loc_FFF37F24
  FFF37F15  FB52B0070000      mov.l   #byte_7B0, r5  ; XREF OUT: 0x000007B0:byte_7B0
  FFF37F1B  FE0657            mov.b   r7, [r6, r5]
loc_FFF37F1E:
  ; XREF IN: 0xFFF37F08(Code_Near_Jump)
  FFF37F1E  6216              add     #1, r6
  FFF37F20  5B66              movu.b  r6, r6
  FFF37F22  EF68              mov.l   r6, r8
loc_FFF37F24:
  ; XREF IN: 0xFFF37F13(Code_Near_Jump)
  FFF37F24  6217              add     #1, r7
  FFF37F26  6148              cmp     #4, r8
  FFF37F28  29CD              blt.b   loc_FFF37EF5  ; XREF OUT: 0xFFF37EF5:loc_FFF37EF5
  FFF37F2A  5B77              movu.b  r7, r7
  FFF37F2C  47A7              cmp     r10, r7
  FFF37F2E  2BC3              ble.b   loc_FFF37EF1  ; XREF OUT: 0xFFF37EF1:loc_FFF37EF1
  FFF37F30  6649              mov.l   #4, r9
  FFF37F32  6608              mov.l   #0, r8
  FFF37F34  FB62B4070000      mov.l   #byte_7B4, r6  ; XREF OUT: 0x000007B4:byte_7B4
loc_FFF37F3A:
  ; XREF IN: 0xFFF37F63(Code_Near_Jump)
  FFF37F3A  FBF2AC070000      mov.l   #byte_7AC, r15  ; XREF OUT: 0x000007AC:byte_7AC
  FFF37F40  4B8F              add     r8, r15
  FFF37F42  59F704            movu.b  4[r15], r7
  FFF37F45  EF61              mov.l   r6, r1
  FFF37F47  754318            mov.l   #18h, r3
  FFF37F4A  754220            mov.l   #20h, r2 ; ' '
  FFF37F4D  7F88              sstr.b
  FFF37F4F  755719            cmp     #19h, r7
  FFF37F52  220A              bgeu.b  loc_FFF37F5C  ; XREF OUT: 0xFFF37F5C:loc_FFF37F5C
  FFF37F54  EF61              mov.l   r6, r1
  FFF37F56  EF72              mov.l   r7, r2
  FFF37F58  05ED8901          bsr.a   sub_FFF50945  ; XREF OUT: 0xFFF50945:sub_FFF50945
loc_FFF37F5C:
  ; XREF IN: 0xFFF37F52(Code_Near_Jump)
  FFF37F5C  716618            add     #18h, r6, r6
  FFF37F5F  6218              add     #1, r8
  FFF37F61  6019              sub     #1, r9
  FFF37F63  21D7              bne.b   loc_FFF37F3A  ; XREF OUT: 0xFFF37F3A:loc_FFF37F3A
  FFF37F65  3F6A05            rtsd    #14h, r6-r10
