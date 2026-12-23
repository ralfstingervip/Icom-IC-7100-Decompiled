; ============================================================================
; Function: sub_FFF4E5B0
; Address:  0xFFF4E5B0 - 0xFFF4E5D2 (size=34 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF430F9 (sub_FFF430F9) [Code_Near_Call]
; ============================================================================

sub_FFF4E5B0:
  ; XREF IN: 0xFFF87670(Data_Offset)
  FFF4E5B0  FB4270080000      mov.l   #byte_870, r4  ; XREF OUT: 0x00000870:byte_870
  FFF4E5B6  A049              mov.l   r1, 4[r4]
  FFF4E5B8  A0C2              mov.l   r2, 8[r4]
  FFF4E5BA  A0CB              mov.l   r3, 0Ch[r4]
  FFF4E5BC  F84401            mov.b   #1, [r4]
loc_FFF4E5BF:
  ; XREF IN: 0xFFF4E5CD(Code_Near_Jump)
  FFF4E5BF  053A4BFF          bsr.a   sub_FFF430F9  ; XREF OUT: 0xFFF430F9:sub_FFF430F9
  FFF4E5C3  FB4270080000      mov.l   #byte_870, r4  ; XREF OUT: 0x00000870:byte_870
  FFF4E5C9  5845              movu.b  [r4], r5
  FFF4E5CB  6105              cmp     #0, r5
  FFF4E5CD  21F2              bne.b   loc_FFF4E5BF  ; XREF OUT: 0xFFF4E5BF:loc_FFF4E5BF
  FFF4E5CF  6601              mov.l   #0, r1
  FFF4E5D1  02                rts
