; ============================================================================
; Function: sub_FFF360BE
; Address:  0xFFF360BE - 0xFFF36100 (size=66 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF35D8E (sub_FFF35D6D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF43A3F (sub_FFF43A3F) [Code_Near_Call]
; ============================================================================

sub_FFF360BE:
  ; XREF IN: 0xFFF35D8E(Code_Near_Call)
  FFF360BE  7EA6              push.l  r6
  FFF360C0  FB3284070000      mov.l   #byte_784, r3  ; XREF OUT: 0x00000784:byte_784
  FFF360C6  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF360CC  A83E              mov.l   4[r3], r6
  FFF360CE  5845              movu.b  [r4], r5
  FFF360D0  7A96              bclr    #9, r6
  FFF360D2  6115              cmp     #1, r5
  FFF360D4  210E              bne.b   loc_FFF360E2  ; XREF OUT: 0xFFF360E2:loc_FFF360E2
  FFF360D6  FB42F6880000      mov.l   #byte_88F6, r4  ; XREF OUT: 0x000088F6:byte_88F6
  FFF360DC  5845              movu.b  [r4], r5
  FFF360DE  6C15              shll    #1, r5
  FFF360E0  2E11              bra.b   loc_FFF360F1  ; XREF OUT: 0xFFF360F1:loc_FFF360F1
loc_FFF360E2:
  ; XREF IN: 0xFFF360D4(Code_Near_Jump)
  FFF360E2  055DD900          bsr.a   sub_FFF43A3F  ; XREF OUT: 0xFFF43A3F:sub_FFF43A3F
  FFF360E6  6C41              shll    #4, r1
  FFF360E8  FB52DA73F8FF      mov.l   #unk_FFF873DA, r5  ; XREF OUT: 0xFFF873DA:unk_FFF873DA
  FFF360EE  FEC155            movu.b  [r1, r5], r5
loc_FFF360F1:
  ; XREF IN: 0xFFF360E0(Code_Near_Jump)
  FFF360F1  6C85              shll    #8, r5
  FFF360F3  5756              or      r5, r6
  FFF360F5  FB3284070000      mov.l   #byte_784, r3  ; XREF OUT: 0x00000784:byte_784
  FFF360FB  A03E              mov.l   r6, 4[r3]
  FFF360FD  3F6601            rtsd    #4, r6-r6
