; ============================================================================
; Function: sub_FFF0C95B
; Address:  0xFFF0C95B - 0xFFF0C9A8 (size=77 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0C935 (sub_FFF0C94B) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF0C9A8 (sub_FFF0C9A8) [Code_Near_Call]
;   -> 0xFFF0C9C9 (sub_FFF0C9C9) [Code_Near_Call]
;   -> 0xFFF0CA0D (sub_FFF0CA0D) [Code_Near_Call]
; ============================================================================

sub_FFF0C95B:
  ; XREF IN: 0xFFF0C935(Code_Near_Call)
  FFF0C95B  7EA6              push.l  r6
  FFF0C95D  6606              mov.l   #0, r6
loc_FFF0C95F:
  ; XREF IN: 0xFFF0C997(Code_Near_Jump), 0xFFF0C99E(Code_Near_Jump), 0xFFF0C9A3(Code_Near_Jump)
  FFF0C95F  FB32F4030000      mov.l   #byte_3F4, r3  ; XREF OUT: 0x000003F4:byte_3F4
  FFF0C965  EC35              mov.l   [r3], r5
  FFF0C967  FB22A4020000      mov.l   #byte_2A4, r2  ; XREF OUT: 0x000002A4:byte_2A4
  FFF0C96D  EF61              mov.l   r6, r1
  FFF0C96F  06852502          cmp     8[r2].l, r5
  FFF0C973  2032              beq.b   loc_FFF0C9A5  ; XREF OUT: 0xFFF0C9A5:loc_FFF0C9A5
  FFF0C975  FB42B0020000      mov.l   #byte_2B0, r4  ; XREF OUT: 0x000002B0:byte_2B0
  FFF0C97B  FEC541            movu.b  [r5, r4], r1
  FFF0C97E  6215              add     #1, r5
  FFF0C980  E335              mov.l   r5, [r3]
  FFF0C982  7555C1            cmp     #-3Fh, r5
  FFF0C985  2905              blt.b   loc_FFF0C98A  ; XREF OUT: 0xFFF0C98A:loc_FFF0C98A
  FFF0C987  F83600            mov.l   #0, [r3]
loc_FFF0C98A:
  ; XREF IN: 0xFFF0C985(Code_Near_Jump)
  FFF0C98A  7551FE            cmp     #-2, r1
  FFF0C98D  17                beq.s   loc_FFF0C994  ; XREF OUT: 0xFFF0C994:loc_FFF0C994
  FFF0C98E  7551FD            cmp     #-3, r1
  FFF0C991  10                beq.s   loc_FFF0C999  ; XREF OUT: 0xFFF0C999:loc_FFF0C999
  FFF0C992  2E0E              bra.b   loc_FFF0C9A0  ; XREF OUT: 0xFFF0C9A0:loc_FFF0C9A0
loc_FFF0C994:
  ; XREF IN: 0xFFF0C98D(Code_Near_Jump)
  FFF0C994  391400            bsr.w   sub_FFF0C9A8  ; XREF OUT: 0xFFF0C9A8:sub_FFF0C9A8
  FFF0C997  2EC8              bra.b   loc_FFF0C95F  ; XREF OUT: 0xFFF0C95F:loc_FFF0C95F
loc_FFF0C999:
  ; XREF IN: 0xFFF0C991(Code_Near_Jump)
  FFF0C999  393000            bsr.w   sub_FFF0C9C9  ; XREF OUT: 0xFFF0C9C9:sub_FFF0C9C9
  FFF0C99C  6616              mov.l   #1, r6
  FFF0C99E  2EC1              bra.b   loc_FFF0C95F  ; XREF OUT: 0xFFF0C95F:loc_FFF0C95F
loc_FFF0C9A0:
  ; XREF IN: 0xFFF0C992(Code_Near_Jump)
  FFF0C9A0  396D00            bsr.w   sub_FFF0CA0D  ; XREF OUT: 0xFFF0CA0D:sub_FFF0CA0D
  FFF0C9A3  2EBC              bra.b   loc_FFF0C95F  ; XREF OUT: 0xFFF0C95F:loc_FFF0C95F
loc_FFF0C9A5:
  ; XREF IN: 0xFFF0C973(Code_Near_Jump)
  FFF0C9A5  3F6601            rtsd    #4, r6-r6
