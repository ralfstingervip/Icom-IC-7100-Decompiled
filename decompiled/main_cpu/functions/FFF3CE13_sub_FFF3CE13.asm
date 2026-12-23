; ============================================================================
; Function: sub_FFF3CE13
; Address:  0xFFF3CE13 - 0xFFF3CE51 (size=62 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C7C7 (sub_FFF1C774) [Code_Near_Call]
; ============================================================================

sub_FFF3CE13:
  ; XREF IN: 0xFFF1C7C7(Code_Near_Call)
  FFF3CE13  6E67              pushm   r6-r7
  FFF3CE15  FB628072F8FF      mov.l   #unk_FFF87280, r6  ; XREF OUT: 0xFFF87280:unk_FFF87280
  FFF3CE1B  66A7              mov.l   #0Ah, r7
loc_FFF3CE1D:
  ; XREF IN: 0xFFF3CE4C(Code_Near_Jump)
  FFF3CE1D  EC61              mov.l   [r6], r1
  FFF3CE1F  6101              cmp     #0, r1
  FFF3CE21  2026              beq.b   loc_FFF3CE47  ; XREF OUT: 0xFFF3CE47:loc_FFF3CE47
  FFF3CE23  B165              movu.b  4[r6], r5
  FFF3CE25  6115              cmp     #1, r5
  FFF3CE27  200C              beq.b   loc_FFF3CE33  ; XREF OUT: 0xFFF3CE33:loc_FFF3CE33
  FFF3CE29  6125              cmp     #2, r5
  FFF3CE2B  200D              beq.b   loc_FFF3CE38  ; XREF OUT: 0xFFF3CE38:loc_FFF3CE38
  FFF3CE2D  6145              cmp     #4, r5
  FFF3CE2F  200E              beq.b   loc_FFF3CE3D  ; XREF OUT: 0xFFF3CE3D:loc_FFF3CE3D
  FFF3CE31  2E10              bra.b   loc_FFF3CE41  ; XREF OUT: 0xFFF3CE41:loc_FFF3CE41
loc_FFF3CE33:
  ; XREF IN: 0xFFF3CE27(Code_Near_Jump)
  FFF3CE33  C16108            mov.b   8[r6], [r1]
  FFF3CE36  2E11              bra.b   loc_FFF3CE47  ; XREF OUT: 0xFFF3CE47:loc_FFF3CE47
loc_FFF3CE38:
  ; XREF IN: 0xFFF3CE2B(Code_Near_Jump)
  FFF3CE38  D16104            mov.w   8[r6], [r1]
  FFF3CE3B  2E0C              bra.b   loc_FFF3CE47  ; XREF OUT: 0xFFF3CE47:loc_FFF3CE47
loc_FFF3CE3D:
  ; XREF IN: 0xFFF3CE2F(Code_Near_Jump)
  FFF3CE3D  E16102            mov.l   8[r6], [r1]
  FFF3CE40  0F                bra.s   loc_FFF3CE47  ; XREF OUT: 0xFFF3CE47:loc_FFF3CE47
loc_FFF3CE41:
  ; XREF IN: 0xFFF3CE31(Code_Near_Jump)
  FFF3CE41  A8E2              mov.l   8[r6], r2
  FFF3CE43  EF53              mov.l   r5, r3
  FFF3CE45  7F8F              smovf
loc_FFF3CE47:
  ; XREF IN: 0xFFF3CE21(Code_Near_Jump), 0xFFF3CE36(Code_Near_Jump), 0xFFF3CE3B(Code_Near_Jump), 0xFFF3CE40(Code_Near_Jump)
  FFF3CE47  716620            add     #20h, r6, r6 ; ' '
  FFF3CE4A  6017              sub     #1, r7
  FFF3CE4C  21D1              bne.b   loc_FFF3CE1D  ; XREF OUT: 0xFFF3CE1D:loc_FFF3CE1D
  FFF3CE4E  3F6702            rtsd    #8, r6-r7
