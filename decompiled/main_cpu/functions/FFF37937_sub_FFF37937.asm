; ============================================================================
; Function: sub_FFF37937
; Address:  0xFFF37937 - 0xFFF3799A (size=99 bytes, chunks=1)
; ============================================================================

sub_FFF37937:
  ; XREF IN: 0xFFF7FE44(Data_Offset), 0xFFF7FE74(Data_Offset), 0xFFF7FEA4(Data_Offset), 0xFFF7FED4(Data_Offset), 0xFFF7FF04(Data_Offset), 0xFFF7FF34(Data_Offset), 0xFFF7FF64(Data_Offset), 0xFFF7FF94(Data_Offset), ... (+5)
  FFF37937  6E6A              pushm   r6-r10
  FFF37939  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF3793F  5845              movu.b  [r4], r5
  FFF37941  FB9204FEF7FF      mov.l   #unk_FFF7FE04, r9  ; XREF OUT: 0xFFF7FE04:unk_FFF7FE04
  FFF37947  751530            mul     #30h, r5 ; '0'
  FFF3794A  4B59              add     r5, r9
  FFF3794C  594A02            movu.b  2[r4], r10
  FFF3794F  6607              mov.l   #0, r7
loc_FFF37951:
  ; XREF IN: 0xFFF37995(Code_Near_Jump)
  FFF37951  6606              mov.l   #0, r6
  FFF37953  6608              mov.l   #0, r8
loc_FFF37955:
  ; XREF IN: 0xFFF3798F(Code_Near_Jump)
  FFF37955  5B77              movu.b  r7, r7
  FFF37957  459701            cmp     1[r9], r7
  FFF3795A  2B10              ble.b   loc_FFF3796A  ; XREF OUT: 0xFFF3796A:loc_FFF3796A
  FFF3795C  FB52B0070000      mov.l   #byte_7B0, r5  ; XREF OUT: 0x000007B0:byte_7B0
  FFF37962  7544FF            mov.l   #-1, r4
  FFF37965  FE0654            mov.b   r4, [r6, r5]
  FFF37968  2E1D              bra.b   loc_FFF37985  ; XREF OUT: 0xFFF37985:loc_FFF37985
loc_FFF3796A:
  ; XREF IN: 0xFFF3795A(Code_Near_Jump)
  FFF3796A  ED9505            mov.l   14h[r9], r5
  FFF3796D  EF71              mov.l   r7, r1
  FFF3796F  7F15              jsr     r5
  FFF37971  6101              cmp     #0, r1
  FFF37973  2118              bne.b   loc_FFF3798B  ; XREF OUT: 0xFFF3798B:loc_FFF3798B
  FFF37975  ED940B            mov.l   2Ch[r9], r4
  FFF37978  4B74              add     r7, r4
  FFF3797A  5845              movu.b  [r4], r5
  FFF3797C  FB42B0070000      mov.l   #byte_7B0, r4  ; XREF OUT: 0x000007B0:byte_7B0
  FFF37982  FE0645            mov.b   r5, [r6, r4]
loc_FFF37985:
  ; XREF IN: 0xFFF37968(Code_Near_Jump)
  FFF37985  6216              add     #1, r6
  FFF37987  5B66              movu.b  r6, r6
  FFF37989  EF68              mov.l   r6, r8
loc_FFF3798B:
  ; XREF IN: 0xFFF37973(Code_Near_Jump)
  FFF3798B  6217              add     #1, r7
  FFF3798D  6148              cmp     #4, r8
  FFF3798F  29C6              blt.b   loc_FFF37955  ; XREF OUT: 0xFFF37955:loc_FFF37955
  FFF37991  5B77              movu.b  r7, r7
  FFF37993  47A7              cmp     r10, r7
  FFF37995  2BBC              ble.b   loc_FFF37951  ; XREF OUT: 0xFFF37951:loc_FFF37951
  FFF37997  3F6A05            rtsd    #14h, r6-r10
