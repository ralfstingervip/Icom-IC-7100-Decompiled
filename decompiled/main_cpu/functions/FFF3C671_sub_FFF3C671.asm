; ============================================================================
; Function: sub_FFF3C671
; Address:  0xFFF3C671 - 0xFFF3C69F (size=46 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
; ============================================================================

sub_FFF3C671:
  ; XREF IN: 0xFFF87154(Data_Offset)
  FFF3C671  6E67              pushm   r6-r7
  FFF3C673  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF3C679  5A45B105          movu.b  5B1h[r4], r5
  FFF3C67D  EF17              mov.l   r1, r7
  FFF3C67F  6606              mov.l   #0, r6
  FFF3C681  6105              cmp     #0, r5
  FFF3C683  2112              bne.b   loc_FFF3C695  ; XREF OUT: 0xFFF3C695:loc_FFF3C695
  FFF3C685  05256F00          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF3C689  6101              cmp     #0, r1
  FFF3C68B  1A                bne.s   loc_FFF3C695  ; XREF OUT: 0xFFF3C695:loc_FFF3C695
  FFF3C68C  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3C692  F457              btst    #7, [r5].b
  FFF3C694  16                beq.s   loc_FFF3C69A  ; XREF OUT: 0xFFF3C69A:loc_FFF3C69A
loc_FFF3C695:
  ; XREF IN: 0xFFF3C683(Code_Near_Jump), 0xFFF3C68B(Code_Near_Jump)
  FFF3C695  6616              mov.l   #1, r6
  FFF3C697  F87402            mov.b   #2, [r7]
loc_FFF3C69A:
  ; XREF IN: 0xFFF3C694(Code_Near_Jump)
  FFF3C69A  EF61              mov.l   r6, r1
  FFF3C69C  3F6702            rtsd    #8, r6-r7
