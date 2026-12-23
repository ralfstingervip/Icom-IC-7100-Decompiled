; ============================================================================
; Function: sub_FFF3811E
; Address:  0xFFF3811E - 0xFFF381E3 (size=197 bytes, chunks=1)
; ============================================================================

sub_FFF3811E:
  ; XREF IN: 0xFFF80324(Data_Offset)
  FFF3811E  6E6B              pushm   r6-r11
  FFF38120  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF38126  5845              movu.b  [r4], r5
  FFF38128  FB9204FEF7FF      mov.l   #unk_FFF7FE04, r9  ; XREF OUT: 0xFFF7FE04:unk_FFF7FE04
  FFF3812E  751530            mul     #30h, r5 ; '0'
  FFF38131  4B59              add     r5, r9
  FFF38133  594B02            movu.b  2[r4], r11
  FFF38136  FBA2B0070000      mov.l   #byte_7B0, r10  ; XREF OUT: 0x000007B0:byte_7B0
  FFF3813C  6607              mov.l   #0, r7
loc_FFF3813E:
  ; XREF IN: 0xFFF3816E(Code_Near_Jump)
  FFF3813E  6606              mov.l   #0, r6
  FFF38140  6608              mov.l   #0, r8
loc_FFF38142:
  ; XREF IN: 0xFFF38168(Code_Near_Jump)
  FFF38142  5B77              movu.b  r7, r7
  FFF38144  459701            cmp     1[r9], r7
  FFF38147  2B0A              ble.b   loc_FFF38151  ; XREF OUT: 0xFFF38151:loc_FFF38151
  FFF38149  7545FF            mov.l   #-1, r5
  FFF3814C  FE06A5            mov.b   r5, [r6, r10]
  FFF3814F  2E0F              bra.b   loc_FFF3815E  ; XREF OUT: 0xFFF3815E:loc_FFF3815E
loc_FFF38151:
  ; XREF IN: 0xFFF38147(Code_Near_Jump)
  FFF38151  ED9505            mov.l   14h[r9], r5
  FFF38154  EF71              mov.l   r7, r1
  FFF38156  7F15              jsr     r5
  FFF38158  6101              cmp     #0, r1
  FFF3815A  1A                bne.s   loc_FFF38164  ; XREF OUT: 0xFFF38164:loc_FFF38164
  FFF3815B  FE06A7            mov.b   r7, [r6, r10]
loc_FFF3815E:
  ; XREF IN: 0xFFF3814F(Code_Near_Jump)
  FFF3815E  6216              add     #1, r6
  FFF38160  5B66              movu.b  r6, r6
  FFF38162  EF68              mov.l   r6, r8
loc_FFF38164:
  ; XREF IN: 0xFFF3815A(Code_Near_Jump)
  FFF38164  6217              add     #1, r7
  FFF38166  6148              cmp     #4, r8
  FFF38168  29DA              blt.b   loc_FFF38142  ; XREF OUT: 0xFFF38142:loc_FFF38142
  FFF3816A  5B77              movu.b  r7, r7
  FFF3816C  47B7              cmp     r11, r7
  FFF3816E  2BD0              ble.b   loc_FFF3813E  ; XREF OUT: 0xFFF3813E:loc_FFF3813E
  FFF38170  6648              mov.l   #4, r8
  FFF38172  FB7234080000      mov.l   #byte_834, r7  ; XREF OUT: 0x00000834:byte_834
  FFF38178  FB62B4070000      mov.l   #byte_7B4, r6  ; XREF OUT: 0x000007B4:byte_7B4
loc_FFF3817E:
  ; XREF IN: 0xFFF381DE(Code_Near_Jump)
  FFF3817E  EF61              mov.l   r6, r1
  FFF38180  754318            mov.l   #18h, r3
  FFF38183  754220            mov.l   #20h, r2 ; ' '
  FFF38186  7F88              sstr.b
  FFF38188  F87400            mov.b   #0, [r7]
  FFF3818B  58A5              movu.b  [r10], r5
  FFF3818D  6105              cmp     #0, r5
  FFF3818F  2010              beq.b   loc_FFF3819F  ; XREF OUT: 0xFFF3819F:loc_FFF3819F
  FFF38191  6115              cmp     #1, r5
  FFF38193  201A              beq.b   loc_FFF381AD  ; XREF OUT: 0xFFF381AD:loc_FFF381AD
  FFF38195  6125              cmp     #2, r5
  FFF38197  2024              beq.b   loc_FFF381BB  ; XREF OUT: 0xFFF381BB:loc_FFF381BB
  FFF38199  6135              cmp     #3, r5
  FFF3819B  202E              beq.b   loc_FFF381C9  ; XREF OUT: 0xFFF381C9:loc_FFF381C9
  FFF3819D  2E38              bra.b   loc_FFF381D5  ; XREF OUT: 0xFFF381D5:loc_FFF381D5
loc_FFF3819F:
  ; XREF IN: 0xFFF3818F(Code_Near_Jump)
  FFF3819F  EF61              mov.l   r6, r1
  FFF381A1  FB22A6340000      mov.l   #byte_34A6, r2  ; XREF OUT: 0x000034A6:byte_34A6
  FFF381A7  6683              mov.l   #8, r3
  FFF381A9  7F8F              smovf
  FFF381AB  2E2A              bra.b   loc_FFF381D5  ; XREF OUT: 0xFFF381D5:loc_FFF381D5
loc_FFF381AD:
  ; XREF IN: 0xFFF38193(Code_Near_Jump)
  FFF381AD  EF61              mov.l   r6, r1
  FFF381AF  FB22C2340000      mov.l   #byte_34C2, r2  ; XREF OUT: 0x000034C2:byte_34C2
  FFF381B5  6683              mov.l   #8, r3
  FFF381B7  7F8F              smovf
  FFF381B9  2E1C              bra.b   loc_FFF381D5  ; XREF OUT: 0xFFF381D5:loc_FFF381D5
loc_FFF381BB:
  ; XREF IN: 0xFFF38197(Code_Near_Jump)
  FFF381BB  EF61              mov.l   r6, r1
  FFF381BD  FB22B2340000      mov.l   #byte_34B2, r2  ; XREF OUT: 0x000034B2:byte_34B2
  FFF381C3  6683              mov.l   #8, r3
  FFF381C5  7F8F              smovf
  FFF381C7  2E0E              bra.b   loc_FFF381D5  ; XREF OUT: 0xFFF381D5:loc_FFF381D5
loc_FFF381C9:
  ; XREF IN: 0xFFF3819B(Code_Near_Jump)
  FFF381C9  EF61              mov.l   r6, r1
  FFF381CB  FB22BA340000      mov.l   #byte_34BA, r2  ; XREF OUT: 0x000034BA:byte_34BA
  FFF381D1  6683              mov.l   #8, r3
  FFF381D3  7F8F              smovf
loc_FFF381D5:
  ; XREF IN: 0xFFF3819D(Code_Near_Jump), 0xFFF381AB(Code_Near_Jump), 0xFFF381B9(Code_Near_Jump), 0xFFF381C7(Code_Near_Jump)
  FFF381D5  716618            add     #18h, r6, r6
  FFF381D8  6217              add     #1, r7
  FFF381DA  621A              add     #1, r10
  FFF381DC  6018              sub     #1, r8
  FFF381DE  21A0              bne.b   loc_FFF3817E  ; XREF OUT: 0xFFF3817E:loc_FFF3817E
  FFF381E0  3F6B06            rtsd    #18h, r6-r11
