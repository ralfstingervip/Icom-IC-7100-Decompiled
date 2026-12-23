; ============================================================================
; Function: sub_FFF4E5D2
; Address:  0xFFF4E5D2 - 0xFFF4E5F4 (size=34 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF430F9 (sub_FFF430F9) [Code_Near_Call]
; ============================================================================

sub_FFF4E5D2:
  ; XREF IN: 0xFFF87668(Data_Offset)
  FFF4E5D2  FB4270080000      mov.l   #byte_870, r4  ; XREF OUT: 0x00000870:byte_870
  FFF4E5D8  A049              mov.l   r1, 4[r4]
  FFF4E5DA  A0C2              mov.l   r2, 8[r4]
  FFF4E5DC  A0CB              mov.l   r3, 0Ch[r4]
  FFF4E5DE  F84402            mov.b   #2, [r4]
loc_FFF4E5E1:
  ; XREF IN: 0xFFF4E5EF(Code_Near_Jump)
  FFF4E5E1  05184BFF          bsr.a   sub_FFF430F9  ; XREF OUT: 0xFFF430F9:sub_FFF430F9
  FFF4E5E5  FB4270080000      mov.l   #byte_870, r4  ; XREF OUT: 0x00000870:byte_870
  FFF4E5EB  5845              movu.b  [r4], r5
  FFF4E5ED  6105              cmp     #0, r5
  FFF4E5EF  21F2              bne.b   loc_FFF4E5E1  ; XREF OUT: 0xFFF4E5E1:loc_FFF4E5E1
  FFF4E5F1  6601              mov.l   #0, r1
  FFF4E5F3  02                rts
