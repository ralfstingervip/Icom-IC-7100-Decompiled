; ============================================================================
; Function: sub_FFF25F11
; Address:  0xFFF25F11 - 0xFFF25F88 (size=119 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2668A (sub_FFF2652E) [Code_Near_Call]
; ============================================================================

sub_FFF25F11:
  ; XREF IN: 0xFFF2668A(Code_Near_Call)
  FFF25F11  7EA6              push.l  r6
  FFF25F13  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF25F19  FB527EB10000      mov.l   #byte_B17E, r5  ; XREF OUT: 0x0000B17E:byte_B17E
  FFF25F1F  5A34E101          movu.b  1E1h[r3], r4
  FFF25F23  585F              movu.b  [r5], r15
  FFF25F25  B05E              movu.b  1[r5], r6
  FFF25F27  FB52FEB6F9FF      mov.l   #unk_FFF9B6FE, r5  ; XREF OUT: 0xFFF9B6FE:unk_FFF9B6FE
  FFF25F2D  5B11              movu.b  r1, r1
  FFF25F2F  FEC452            movu.b  [r4, r5], r2
  FFF25F32  FB32F0B10000      mov.l   #byte_B1F0, r3  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25F38  6101              cmp     #0, r1
  FFF25F3A  2128              bne.b   loc_FFF25F62  ; XREF OUT: 0xFFF25F62:loc_FFF25F62
  FFF25F3C  593531            movu.b  31h[r3], r5
  FFF25F3F  6472              and     #7, r2
  FFF25F41  7625F800          and     #0F8h, r5
  FFF25F45  5725              or      r2, r5
  FFF25F47  FB427DB10000      mov.l   #byte_B17D, r4  ; XREF OUT: 0x0000B17D:byte_B17D
  FFF25F4D  C73531            mov.b   r5, 31h[r3]
  FFF25F50  5845              movu.b  [r4], r5
  FFF25F52  FB421CB20000      mov.l   #byte_B21C, r4  ; XREF OUT: 0x0000B21C:byte_B21C
  FFF25F58  8245              mov.b   r5, 8[r4]
  FFF25F5A  C74F06            mov.b   r15, 6[r4]
  FFF25F5D  81CE              mov.b   r6, 7[r4]
  FFF25F5F  3F6601            rtsd    #4, r6-r6
loc_FFF25F62:
  ; XREF IN: 0xFFF25F3A(Code_Near_Jump)
  FFF25F62  59342B            movu.b  2Bh[r3], r4
  FFF25F65  6472              and     #7, r2
  FFF25F67  75241F            and     #1Fh, r4
  FFF25F6A  6C52              shll    #5, r2
  FFF25F6C  5724              or      r2, r4
  FFF25F6E  C7342B            mov.b   r4, 2Bh[r3]
  FFF25F71  FB427DB10000      mov.l   #byte_B17D, r4  ; XREF OUT: 0x0000B17D:byte_B17D
  FFF25F77  5845              movu.b  [r4], r5
  FFF25F79  FB421CB20000      mov.l   #byte_B21C, r4  ; XREF OUT: 0x0000B21C:byte_B21C
  FFF25F7F  80C5              mov.b   r5, 2[r4]
  FFF25F81  C34F              mov.b   r15, [r4]
  FFF25F83  804E              mov.b   r6, 1[r4]
  FFF25F85  3F6601            rtsd    #4, r6-r6
