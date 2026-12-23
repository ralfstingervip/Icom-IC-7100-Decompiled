; ============================================================================
; Function: sub_FFF087C3
; Address:  0xFFF087C3 - 0xFFF087F7 (size=52 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2148C (sub_FFF2148C) [Code_Near_Call]
; ============================================================================

sub_FFF087C3:
  ; XREF IN: 0xFFF7D9B4(Data_Offset)
  FFF087C3  6611              mov.l   #1, r1
  FFF087C5  0B                bra.s   loc_FFF087C8  ; XREF OUT: 0xFFF087C8:loc_FFF087C8
loc_FFF087C6:
  ; XREF IN: 0xFFF7DA24(Data_Offset)
  FFF087C6  6621              mov.l   #2, r1
loc_FFF087C8:
  ; XREF IN: 0xFFF087C5(Code_Near_Jump)
  FFF087C8  FB32C3890000      mov.l   #byte_89C3, r3  ; XREF OUT: 0x000089C3:byte_89C3
  FFF087CE  B0BC              movu.b  3[r3], r4
  FFF087D0  EF15              mov.l   r1, r5
  FFF087D2  6621              mov.l   #2, r1
  FFF087D4  6114              cmp     #1, r4
  FFF087D6  2A20              bgt.b   loc_FFF087F6  ; XREF OUT: 0xFFF087F6:loc_FFF087F6
  FFF087D8  FB22CFC00000      mov.l   #byte_C0CF, r2  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF087DE  B22B              movu.b  9[r2], r3
  FFF087E0  EF51              mov.l   r5, r1
  FFF087E2  6104              cmp     #0, r4
  FFF087E4  1A                bne.s   loc_FFF087EE  ; XREF OUT: 0xFFF087EE:loc_FFF087EE
  FFF087E5  5B55              movu.b  r5, r5
  FFF087E7  EF31              mov.l   r3, r1
  FFF087E9  4753              cmp     r5, r3
  FFF087EB  1B                bne.s   loc_FFF087EE  ; XREF OUT: 0xFFF087EE:loc_FFF087EE
  FFF087EC  6601              mov.l   #0, r1
loc_FFF087EE:
  ; XREF IN: 0xFFF087E4(Code_Near_Jump), 0xFFF087EB(Code_Near_Jump)
  FFF087EE  5B11              movu.b  r1, r1
  FFF087F0  059C8C01          bsr.a   sub_FFF2148C  ; XREF OUT: 0xFFF2148C:sub_FFF2148C
  FFF087F4  6601              mov.l   #0, r1
loc_FFF087F6:
  ; XREF IN: 0xFFF087D6(Code_Near_Jump)
  FFF087F6  02                rts
