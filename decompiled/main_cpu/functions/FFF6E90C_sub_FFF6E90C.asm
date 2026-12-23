; ============================================================================
; Function: sub_FFF6E90C
; Address:  0xFFF6E90C - 0xFFF6EA3E (size=306 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6E551 (sub_FFF6E4E3) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF6DE4D (sub_FFF6DE4D) [Code_Near_Call]
;   -> 0xFFF6DE71 (sub_FFF6DE71) [Code_Near_Call]
;   -> 0xFFF6DD9D (sub_FFF6DD9D) [Code_Near_Call]
;   -> 0xFFF6C61F (sub_FFF6C61F) [Code_Near_Call]
;   -> 0xFFF6DDA4 (sub_FFF6DDA4) [Code_Near_Call]
;   -> 0xFFF6C83B (sub_FFF6C83B) [Code_Near_Call]
;   -> 0xFFF6EA3E (sub_FFF6EA3E) [Code_Near_Call]
;   -> 0xFFF6EAC2 (sub_FFF6EAC2) [Code_Near_Call]
; ============================================================================

sub_FFF6E90C:
  ; XREF IN: 0xFFF6E551(Code_Near_Call)
  FFF6E90C  6E6B              pushm   r6-r11
  FFF6E90E  6040              sub     #4, sp
  FFF6E910  FB427C270100      mov.l   #byte_1277C, r4  ; XREF OUT: 0x0001277C:byte_1277C
  FFF6E916  F84402            mov.b   #2, [r4]
  FFF6E919  FB42DE880000      mov.l   #byte_88DE, r4  ; XREF OUT: 0x000088DE:byte_88DE
  FFF6E91F  FBB2D0880000      mov.l   #byte_88D0, r11  ; XREF OUT: 0x000088D0:byte_88D0
  FFF6E925  FB529C270000      mov.l   #byte_279C, r5  ; XREF OUT: 0x0000279C:byte_279C
  FFF6E92B  FB72A0260000      mov.l   #byte_26A0, r7  ; XREF OUT: 0x000026A0:byte_26A0
  FFF6E931  EF1A              mov.l   r1, r10
  FFF6E933  6608              mov.l   #0, r8
  FFF6E935  D44B02            mov.w   [r4], 4[r11]
  FFF6E938  EC59              mov.l   [r5], r9
  FFF6E93A  F477              btst    #7, [r7].b
  FFF6E93C  2151              bne.b   loc_FFF6E98D  ; XREF OUT: 0xFFF6E98D:loc_FFF6E98D
  FFF6E93E  FB1258270000      mov.l   #byte_2758, r1  ; XREF OUT: 0x00002758:byte_2758
  FFF6E944  05B6E4FE          bsr.a   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF6E948  FB4290270000      mov.l   #byte_2790, r4  ; XREF OUT: 0x00002790:byte_2790
  FFF6E94E  EC45              mov.l   [r4], r5
  FFF6E950  FB4258270000      mov.l   #byte_2758, r4  ; XREF OUT: 0x00002758:byte_2758
  FFF6E956  A0CD              mov.l   r5, 0Ch[r4]
  FFF6E958  FB32C8260000      mov.l   #byte_26C8, r3  ; XREF OUT: 0x000026C8:byte_26C8
  FFF6E95E  FB12A1260000      mov.l   #byte_26A1, r1  ; XREF OUT: 0x000026A1:byte_26A1
  FFF6E964  6692              mov.l   #9, r2
  FFF6E966  05E7F4FF          bsr.a   sub_FFF6DE4D  ; XREF OUT: 0xFFF6DE4D:sub_FFF6DE4D
  FFF6E96A  711500            add     #0, r1, r5
  FFF6E96D  3BC500            bne.w   loc_FFF6EA32  ; XREF OUT: 0xFFF6EA32:loc_FFF6EA32
  FFF6E970  FB5202DA0000      mov.l   #byte_DA02, r5  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF6E976  FB3218270000      mov.l   #byte_2718, r3  ; XREF OUT: 0x00002718:byte_2718
  FFF6E97C  3C5D00            mov.b   #0, 0Dh[r5]
  FFF6E97F  AAB5              mov.l   28h[r3], r5
  FFF6E981  F077              bset    #7, [r7].b
  FFF6E983  06853509          cmp     24h[r3].l, r5
  FFF6E987  2206              bgeu.b  loc_FFF6E98D  ; XREF OUT: 0xFFF6E98D:loc_FFF6E98D
  FFF6E989  F9342C00          mov.b   #0, 2Ch[r3]
loc_FFF6E98D:
  ; XREF IN: 0xFFF6E93C(Code_Near_Jump), 0xFFF6E987(Code_Near_Jump)
  FFF6E98D  F475              btst    #5, [r7].b
  FFF6E98F  201C              beq.b   loc_FFF6E9AB  ; XREF OUT: 0xFFF6E9AB:loc_FFF6E9AB
  FFF6E991  F07D              bclr    #5, [r7].b
  FFF6E993  FBF2A0260000      mov.l   #byte_26A0, r15  ; XREF OUT: 0x000026A0:byte_26A0
  FFF6E999  6602              mov.l   #0, r2
  FFF6E99B  EDF10A            mov.l   28h[r15], r1
  FFF6E99E  E7F20B            mov.l   r2, 2Ch[r15]
  FFF6E9A1  05D0F4FF          bsr.a   sub_FFF6DE71  ; XREF OUT: 0xFFF6DE71:sub_FFF6DE71
  FFF6E9A5  711500            add     #0, r1, r5
  FFF6E9A8  3B8A00            bne.w   loc_FFF6EA32  ; XREF OUT: 0xFFF6EA32:loc_FFF6EA32
loc_FFF6E9AB:
  ; XREF IN: 0xFFF6E98F(Code_Near_Jump)
  FFF6E9AB  05F2F3FF          bsr.a   sub_FFF6DD9D  ; XREF OUT: 0xFFF6DD9D:sub_FFF6DD9D
  FFF6E9AF  EF16              mov.l   r1, r6
  FFF6E9B1  F476              btst    #6, [r7].b
  FFF6E9B3  202C              beq.b   loc_FFF6E9DF  ; XREF OUT: 0xFFF6E9DF:loc_FFF6E9DF
  FFF6E9B5  58B2              movu.b  [r11], r2
  FFF6E9B7  EF61              mov.l   r6, r1
  FFF6E9B9  0566DCFF          bsr.a   sub_FFF6C61F  ; XREF OUT: 0xFFF6C61F:sub_FFF6C61F
  FFF6E9BD  7EA0              push.l  sp
  FFF6E9BF  FBF2A0260000      mov.l   #byte_26A0, r15  ; XREF OUT: 0x000026A0:byte_26A0
  FFF6E9C5  EF14              mov.l   r1, r4
  FFF6E9C7  EDF10A            mov.l   28h[r15], r1
  FFF6E9CA  FB32CC260000      mov.l   #byte_26CC, r3  ; XREF OUT: 0x000026CC:byte_26CC
  FFF6E9D0  EF62              mov.l   r6, r2
  FFF6E9D2  05D2F3FF          bsr.a   sub_FFF6DDA4  ; XREF OUT: 0xFFF6DDA4:sub_FFF6DDA4
  FFF6E9D6  6240              add     #4, sp
  FFF6E9D8  711500            add     #0, r1, r5
  FFF6E9DB  2157              bne.b   loc_FFF6EA32  ; XREF OUT: 0xFFF6EA32:loc_FFF6EA32
  FFF6E9DD  F07E              bclr    #6, [r7].b
loc_FFF6E9DF:
  ; XREF IN: 0xFFF6E9B3(Code_Near_Jump)
  FFF6E9DF  FB32D0880000      mov.l   #byte_88D0, r3  ; XREF OUT: 0x000088D0:byte_88D0
  FFF6E9E5  EF92              mov.l   r9, r2
  FFF6E9E7  EF61              mov.l   r6, r1
  FFF6E9E9  0552DEFF          bsr.a   sub_FFF6C83B  ; XREF OUT: 0xFFF6C83B:sub_FFF6C83B
  FFF6E9ED  FBF2A0260000      mov.l   #byte_26A0, r15  ; XREF OUT: 0x000026A0:byte_26A0
  FFF6E9F3  EDF40B            mov.l   2Ch[r15], r4
  FFF6E9F6  FF2514            add     r1, r4, r5
  FFF6E9F9  740500000080      cmp     #80000000h, r5
  FFF6E9FF  221F              bgeu.b  loc_FFF6EA1E  ; XREF OUT: 0xFFF6EA1E:loc_FFF6EA1E
  FFF6EA01  4745              cmp     r4, r5
  FFF6EA03  231B              bltu.b  loc_FFF6EA1E  ; XREF OUT: 0xFFF6EA1E:loc_FFF6EA1E
  FFF6EA05  7EA0              push.l  sp
  FFF6EA07  EF14              mov.l   r1, r4
  FFF6EA09  EDF10A            mov.l   28h[r15], r1
  FFF6EA0C  FB32CC260000      mov.l   #byte_26CC, r3  ; XREF OUT: 0x000026CC:byte_26CC
  FFF6EA12  EF62              mov.l   r6, r2
  FFF6EA14  0590F3FF          bsr.a   sub_FFF6DDA4  ; XREF OUT: 0xFFF6DDA4:sub_FFF6DDA4
  FFF6EA18  6240              add     #4, sp
  FFF6EA1A  EF15              mov.l   r1, r5
  FFF6EA1C  2E11              bra.b   loc_FFF6EA2D  ; XREF OUT: 0xFFF6EA2D:loc_FFF6EA2D
loc_FFF6EA1E:
  ; XREF IN: 0xFFF6E9FF(Code_Near_Jump), 0xFFF6EA03(Code_Near_Jump)
  FFF6EA1E  6601              mov.l   #0, r1
  FFF6EA20  391E00            bsr.w   sub_FFF6EA3E  ; XREF OUT: 0xFFF6EA3E:sub_FFF6EA3E
  FFF6EA23  EF15              mov.l   r1, r5
  FFF6EA25  CF11              mov.b   r1, r1
  FFF6EA27  6101              cmp     #0, r1
  FFF6EA29  1C                bne.s   loc_FFF6EA2D  ; XREF OUT: 0xFFF6EA2D:loc_FFF6EA2D
  FFF6EA2A  F8A401            mov.b   #1, [r10]
loc_FFF6EA2D:
  ; XREF IN: 0xFFF6EA1C(Code_Near_Jump), 0xFFF6EA29(Code_Near_Jump)
  FFF6EA2D  CF55              mov.b   r5, r5
  FFF6EA2F  6105              cmp     #0, r5
  FFF6EA31  10                beq.s   loc_FFF6EA39  ; XREF OUT: 0xFFF6EA39:loc_FFF6EA39
loc_FFF6EA32:
  ; XREF IN: 0xFFF6E96D(Code_Near_Jump), 0xFFF6E9A8(Code_Near_Jump), 0xFFF6E9DB(Code_Near_Jump)
  FFF6EA32  EF51              mov.l   r5, r1
  FFF6EA34  398E00            bsr.w   sub_FFF6EAC2  ; XREF OUT: 0xFFF6EAC2:sub_FFF6EAC2
  FFF6EA37  EF18              mov.l   r1, r8
loc_FFF6EA39:
  ; XREF IN: 0xFFF6EA31(Code_Near_Jump)
  FFF6EA39  EF81              mov.l   r8, r1
  FFF6EA3B  3F6B07            rtsd    #1Ch, r6-r11
