; ============================================================================
; Function: sub_FFF192AF
; Address:  0xFFF192AF - 0xFFF19305 (size=86 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF19364 (sub_FFF19352) [Code_Near_Call]
; ============================================================================

sub_FFF192AF:
  ; XREF IN: 0xFFF19364(Code_Near_Call)
  FFF192AF  FB32E8D50000      mov.l   #byte_D5E8, r3  ; XREF OUT: 0x0000D5E8:byte_D5E8
  FFF192B5  5834              movu.b  [r3], r4
  FFF192B7  5B11              movu.b  r1, r1
  FFF192B9  FB52DE73F8FF      mov.l   #unk_FFF873DE, r5  ; XREF OUT: 0xFFF873DE:unk_FFF873DE
  FFF192BF  6C44              shll    #4, r4
  FFF192C1  FB32202D0000      mov.l   #byte_2D20, r3  ; XREF OUT: 0x00002D20:byte_2D20
  FFF192C7  FEC454            movu.b  [r4, r5], r4
  FFF192CA  EF1F              mov.l   r1, r15
  FFF192CC  06C53106          cmp     0Ch[r3].uw, r1
  FFF192D0  1E                bne.s   loc_FFF192D6  ; XREF OUT: 0xFFF192D6:loc_FFF192D6
  FFF192D1  45340A            cmp     0Ah[r3], r4
  FFF192D4  2030              beq.b   loc_FFF19304  ; XREF OUT: 0xFFF19304:loc_FFF19304
loc_FFF192D6:
  ; XREF IN: 0xFFF192D0(Code_Near_Jump)
  FFF192D6  FB527AD40000      mov.l   #byte_D47A, r5  ; XREF OUT: 0x0000D47A:byte_D47A
  FFF192DC  FB2275D40000      mov.l   #byte_D475, r2  ; XREF OUT: 0x0000D475:byte_D475
  FFF192E2  82B4              mov.b   r4, 0Ah[r3]
  FFF192E4  91B1              mov.w   r1, 0Ch[r3]
  FFF192E6  FEC453            movu.b  [r4, r5], r3
  FFF192E9  FEC425            movu.b  [r4, r2], r5
  FFF192EC  4B35              add     r3, r5
  FFF192EE  FD748502          div     #2, r5
  FFF192F2  5F55              movu.w  r5, r5
  FFF192F4  FF34F5            mul     r15, r5, r4
  FFF192F7  FC2334            div     r3, r4
  FFF192FA  FB52262D0000      mov.l   #byte_2D26, r5  ; XREF OUT: 0x00002D26:byte_2D26
  FFF19300  D354              mov.w   r4, [r5]
  FFF19302  9059              mov.w   r1, 2[r5]
loc_FFF19304:
  ; XREF IN: 0xFFF192D4(Code_Near_Jump)
  FFF19304  02                rts
