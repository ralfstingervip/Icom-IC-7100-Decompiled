; ============================================================================
; Function: sub_FFF37C53
; Address:  0xFFF37C53 - 0xFFF37C62 (size=77 bytes, chunks=2)
; ============================================================================

; --- Chunk 0xFFF37C53..0xFFF37C62 ---
sub_FFF37C53:
  ; XREF IN: 0xFFF800E8(Data_Offset), 0xFFF80118(Data_Offset)
  FFF37C53  FB428BB6F9FF      mov.l   #unk_FFF9B68B, r4  ; XREF OUT: 0xFFF9B68B:unk_FFF9B68B
  FFF37C59  5B15              movu.b  r1, r5
  FFF37C5B  FEC541            movu.b  [r5, r4], r1
  FFF37C5E  045F2D00          bra.a   loc_FFF3A9BD  ; XREF OUT: 0xFFF3A9BD:loc_FFF3A9BD
; --- Chunk 0xFFF3A9BD..0xFFF3A9FB ---
loc_FFF3A9BD:
  ; XREF IN: 0xFFF37C5E(Code_Near_Jump)
  FFF3A9BD  5B11              movu.b  r1, r1
  FFF3A9BF  6613              mov.l   #1, r3
  FFF3A9C1  755183            cmp     #-7Dh, r1
  FFF3A9C4  12                beq.s   loc_FFF3A9CE  ; XREF OUT: 0xFFF3A9CE:loc_FFF3A9CE
  FFF3A9C5  755184            cmp     #-7Ch, r1
  FFF3A9C8  16                beq.s   loc_FFF3A9CE  ; XREF OUT: 0xFFF3A9CE:loc_FFF3A9CE
  FFF3A9C9  755185            cmp     #-7Bh, r1
  FFF3A9CC  210F              bne.b   loc_FFF3A9DB  ; XREF OUT: 0xFFF3A9DB:loc_FFF3A9DB
loc_FFF3A9CE:
  ; XREF IN: 0xFFF3A9C4(Code_Near_Jump), 0xFFF3A9C8(Code_Near_Jump)
  FFF3A9CE  FB42BED30000      mov.l   #byte_D3BE, r4  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3A9D4  F5464A            btst    #6, 4Ah[r4].b
  FFF3A9D7  201B              beq.b   loc_FFF3A9F2  ; XREF OUT: 0xFFF3A9F2:loc_FFF3A9F2
  FFF3A9D9  2E1F              bra.b   loc_FFF3A9F8  ; XREF OUT: 0xFFF3A9F8:loc_FFF3A9F8
loc_FFF3A9DB:
  ; XREF IN: 0xFFF3A9CC(Code_Near_Jump)
  FFF3A9DB  755186            cmp     #-7Ah, r1
  FFF3A9DE  12                beq.s   loc_FFF3A9E8  ; XREF OUT: 0xFFF3A9E8:loc_FFF3A9E8
  FFF3A9DF  755187            cmp     #-79h, r1
  FFF3A9E2  16                beq.s   loc_FFF3A9E8  ; XREF OUT: 0xFFF3A9E8:loc_FFF3A9E8
  FFF3A9E3  755188            cmp     #-78h, r1
  FFF3A9E6  2112              bne.b   loc_FFF3A9F8  ; XREF OUT: 0xFFF3A9F8:loc_FFF3A9F8
loc_FFF3A9E8:
  ; XREF IN: 0xFFF3A9DE(Code_Near_Jump), 0xFFF3A9E2(Code_Near_Jump)
  FFF3A9E8  FB42BED30000      mov.l   #byte_D3BE, r4  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3A9EE  F5464A            btst    #6, 4Ah[r4].b
  FFF3A9F1  17                beq.s   loc_FFF3A9F8  ; XREF OUT: 0xFFF3A9F8:loc_FFF3A9F8
loc_FFF3A9F2:
  ; XREF IN: 0xFFF3A9D7(Code_Near_Jump)
  FFF3A9F2  F5474A            btst    #7, 4Ah[r4].b
  FFF3A9F5  1B                bne.s   loc_FFF3A9F8  ; XREF OUT: 0xFFF3A9F8:loc_FFF3A9F8
  FFF3A9F6  6603              mov.l   #0, r3
loc_FFF3A9F8:
  ; XREF IN: 0xFFF3A9D9(Code_Near_Jump), 0xFFF3A9E6(Code_Near_Jump), 0xFFF3A9F1(Code_Near_Jump), 0xFFF3A9F5(Code_Near_Jump)
  FFF3A9F8  EF31              mov.l   r3, r1
  FFF3A9FA  02                rts
