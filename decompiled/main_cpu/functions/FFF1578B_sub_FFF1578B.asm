; ============================================================================
; Function: sub_FFF1578B
; Address:  0xFFF1578B - 0xFFF157D2 (size=71 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23FDD (sub_FFF23FCF) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF15FF2 (sub_FFF15FF2) [Code_Near_Call]
; ============================================================================

sub_FFF1578B:
  ; XREF IN: 0xFFF23FDD(Code_Near_Call)
  FFF1578B  6E68              pushm   r6-r8
  FFF1578D  FB32E0050000      mov.l   #byte_5E0, r3  ; XREF OUT: 0x000005E0:byte_5E0
  FFF15793  B13C              movu.b  5[r3], r4
  FFF15795  FB5250050000      mov.l   #byte_550, r5  ; XREF OUT: 0x00000550:byte_550
  FFF1579B  595894            movu.b  94h[r5], r8
  FFF1579E  6606              mov.l   #0, r6
  FFF157A0  ED5724            mov.l   90h[r5], r7
  FFF157A3  6184              cmp     #8, r4
  FFF157A5  2207              bgeu.b  loc_FFF157AC  ; XREF OUT: 0xFFF157AC:loc_FFF157AC
  FFF157A7  3C3408            mov.b   #8, 4[r3]
  FFF157AA  2E11              bra.b   loc_FFF157BB  ; XREF OUT: 0xFFF157BB:loc_FFF157BB
loc_FFF157AC:
  ; XREF IN: 0xFFF157A5(Code_Near_Jump)
  FFF157AC  EC35              mov.l   [r3], r5
  FFF157AE  6084              sub     #8, r4
  FFF157B0  6285              add     #8, r5
  FFF157B2  E335              mov.l   r5, [r3]
  FFF157B4  813C              mov.b   r4, 5[r3]
  FFF157B6  3C3404            mov.b   #4, 4[r3]
  FFF157B9  6686              mov.l   #8, r6
loc_FFF157BB:
  ; XREF IN: 0xFFF157AA(Code_Near_Jump)
  FFF157BB  393708            bsr.w   sub_FFF15FF2  ; XREF OUT: 0xFFF15FF2:sub_FFF15FF2
  FFF157BE  FB32E0050000      mov.l   #byte_5E0, r3  ; XREF OUT: 0x000005E0:byte_5E0
  FFF157C4  B13D              movu.b  5[r3], r5
  FFF157C6  C73804            mov.b   r8, 4[r3]
  FFF157C9  4B65              add     r6, r5
  FFF157CB  813D              mov.b   r5, 5[r3]
  FFF157CD  E337              mov.l   r7, [r3]
  FFF157CF  3F6803            rtsd    #0Ch, r6-r8
