; ============================================================================
; Function: sub_FFF0818E
; Address:  0xFFF0818E - 0xFFF081D0 (size=66 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF22226 (sub_FFF22226) [Code_Near_Call]
;   -> 0xFFF2AAC9 (sub_FFF2AAC9) [Code_Near_Call]
; ============================================================================

sub_FFF0818E:
  ; XREF IN: 0xFFF7D6C4(Data_Offset)
  FFF0818E  6601              mov.l   #0, r1
  FFF08190  0B                bra.s   loc_FFF08193  ; XREF OUT: 0xFFF08193:loc_FFF08193
loc_FFF08191:
  ; XREF IN: 0xFFF7D6D4(Data_Offset)
  FFF08191  6611              mov.l   #1, r1
loc_FFF08193:
  ; XREF IN: 0xFFF08190(Code_Near_Jump)
  FFF08193  6E67              pushm   r6-r7
  FFF08195  EF17              mov.l   r1, r7
  FFF08197  05F41F03          bsr.a   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
  FFF0819B  6626              mov.l   #2, r6
  FFF0819D  6101              cmp     #0, r1
  FFF0819F  15                beq.s   loc_FFF081A4  ; XREF OUT: 0xFFF081A4:loc_FFF081A4
  FFF081A0  6616              mov.l   #1, r6
  FFF081A2  2E29              bra.b   loc_FFF081CB  ; XREF OUT: 0xFFF081CB:loc_FFF081CB
loc_FFF081A4:
  ; XREF IN: 0xFFF0819F(Code_Near_Jump)
  FFF081A4  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF081AA  5A45B105          movu.b  5B1h[r4], r5
  FFF081AE  6105              cmp     #0, r5
  FFF081B0  211B              bne.b   loc_FFF081CB  ; XREF OUT: 0xFFF081CB:loc_FFF081CB
  FFF081B2  05F8B303          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF081B6  6101              cmp     #0, r1
  FFF081B8  2113              bne.b   loc_FFF081CB  ; XREF OUT: 0xFFF081CB:loc_FFF081CB
  FFF081BA  056CA001          bsr.a   sub_FFF22226  ; XREF OUT: 0xFFF22226:sub_FFF22226
  FFF081BE  6603              mov.l   #0, r3
  FFF081C0  5B72              movu.b  r7, r2
  FFF081C2  05072902          bsr.a   sub_FFF2AAC9  ; XREF OUT: 0xFFF2AAC9:sub_FFF2AAC9
  FFF081C6  6101              cmp     #0, r1
  FFF081C8  1B                bne.s   loc_FFF081CB  ; XREF OUT: 0xFFF081CB:loc_FFF081CB
  FFF081C9  6606              mov.l   #0, r6
loc_FFF081CB:
  ; XREF IN: 0xFFF081A2(Code_Near_Jump), 0xFFF081B0(Code_Near_Jump), 0xFFF081B8(Code_Near_Jump), 0xFFF081C8(Code_Near_Jump)
  FFF081CB  EF61              mov.l   r6, r1
  FFF081CD  3F6702            rtsd    #8, r6-r7
