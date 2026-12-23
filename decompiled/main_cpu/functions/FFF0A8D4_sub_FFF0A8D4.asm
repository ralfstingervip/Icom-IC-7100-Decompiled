; ============================================================================
; Function: sub_FFF0A8D4
; Address:  0xFFF0A8D4 - 0xFFF0A8FD (size=41 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
; ============================================================================

sub_FFF0A8D4:
  ; XREF IN: 0xFFF7DC0C(Data_Offset), 0xFFF7DC1C(Data_Offset), 0xFFF7DC2C(Data_Offset)
  FFF0A8D4  7EA6              push.l  r6
  FFF0A8D6  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF0A8DC  6606              mov.l   #0, r6
  FFF0A8DE  F457              btst    #7, [r5].b
  FFF0A8E0  2116              bne.b   loc_FFF0A8F6  ; XREF OUT: 0xFFF0A8F6:loc_FFF0A8F6
  FFF0A8E2  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF0A8E8  5A45B105          movu.b  5B1h[r4], r5
  FFF0A8EC  6105              cmp     #0, r5
  FFF0A8EE  18                bne.s   loc_FFF0A8F6  ; XREF OUT: 0xFFF0A8F6:loc_FFF0A8F6
  FFF0A8EF  05BB8C03          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF0A8F3  6101              cmp     #0, r1
  FFF0A8F5  13                beq.s   loc_FFF0A8F8  ; XREF OUT: 0xFFF0A8F8:loc_FFF0A8F8
loc_FFF0A8F6:
  ; XREF IN: 0xFFF0A8E0(Code_Near_Jump), 0xFFF0A8EE(Code_Near_Jump)
  FFF0A8F6  6616              mov.l   #1, r6
loc_FFF0A8F8:
  ; XREF IN: 0xFFF0A8F5(Code_Near_Jump)
  FFF0A8F8  EF61              mov.l   r6, r1
  FFF0A8FA  3F6601            rtsd    #4, r6-r6
