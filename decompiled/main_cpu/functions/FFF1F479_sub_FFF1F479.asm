; ============================================================================
; Function: sub_FFF1F479
; Address:  0xFFF1F479 - 0xFFF1F4C0 (size=71 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF565B0 (sub_FFF565B0) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF1F479:
  ; XREF IN: 0xFFF7F6A4(Data_Offset)
  FFF1F479  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF1F47F  F457              btst    #7, [r5].b
  FFF1F481  213C              bne.b   loc_FFF1F4BD  ; XREF OUT: 0xFFF1F4BD:loc_FFF1F4BD
  FFF1F483  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF1F489  F457              btst    #7, [r5].b
  FFF1F48B  2132              bne.b   loc_FFF1F4BD  ; XREF OUT: 0xFFF1F4BD:loc_FFF1F4BD
  FFF1F48D  6601              mov.l   #0, r1
  FFF1F48F  05217103          bsr.a   sub_FFF565B0  ; XREF OUT: 0xFFF565B0:sub_FFF565B0
  FFF1F493  6101              cmp     #0, r1
  FFF1F495  2128              bne.b   loc_FFF1F4BD  ; XREF OUT: 0xFFF1F4BD:loc_FFF1F4BD
  FFF1F497  75418D            mov.l   #-73h, r1
  FFF1F49A  0553CC01          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF1F49E  FB522BDA0000      mov.l   #byte_DA2B, r5  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF1F4A4  3C5C00            mov.b   #0, 0Ch[r5]
  FFF1F4A7  FB52C5D70000      mov.l   #byte_D7C5, r5  ; XREF OUT: 0x0000D7C5:byte_D7C5
  FFF1F4AD  F057              bset    #7, [r5].b
  FFF1F4AF  FB4266D60000      mov.l   #byte_D666, r4  ; XREF OUT: 0x0000D666:byte_D666
  FFF1F4B5  F84400            mov.b   #0, [r4]
  FFF1F4B8  F056              bset    #6, [r5].b
  FFF1F4BA  6611              mov.l   #1, r1
  FFF1F4BC  02                rts
loc_FFF1F4BD:
  ; XREF IN: 0xFFF1F481(Code_Near_Jump), 0xFFF1F48B(Code_Near_Jump), 0xFFF1F495(Code_Near_Jump)
  FFF1F4BD  6621              mov.l   #2, r1
  FFF1F4BF  02                rts
