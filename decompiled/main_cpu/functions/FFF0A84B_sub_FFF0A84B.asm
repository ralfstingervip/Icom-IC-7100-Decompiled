; ============================================================================
; Function: sub_FFF0A84B
; Address:  0xFFF0A84B - 0xFFF0A872 (size=39 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
; ============================================================================

sub_FFF0A84B:
  ; XREF IN: 0xFFF7DC3C(Data_Offset), 0xFFF7DCEC(Data_Offset)
  FFF0A84B  7EA6              push.l  r6
  FFF0A84D  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF0A853  6616              mov.l   #1, r6
  FFF0A855  F457              btst    #7, [r5].b
  FFF0A857  2116              bne.b   loc_FFF0A86D  ; XREF OUT: 0xFFF0A86D:loc_FFF0A86D
  FFF0A859  FB42DFE90000      mov.l   #byte_E9DF, r4  ; XREF OUT: 0x0000E9DF:byte_E9DF
  FFF0A85F  5845              movu.b  [r4], r5
  FFF0A861  6105              cmp     #0, r5
  FFF0A863  12                beq.s   loc_FFF0A86D  ; XREF OUT: 0xFFF0A86D:loc_FFF0A86D
  FFF0A864  05468D03          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF0A868  6101              cmp     #0, r1
  FFF0A86A  1B                bne.s   loc_FFF0A86D  ; XREF OUT: 0xFFF0A86D:loc_FFF0A86D
  FFF0A86B  6606              mov.l   #0, r6
loc_FFF0A86D:
  ; XREF IN: 0xFFF0A857(Code_Near_Jump), 0xFFF0A863(Code_Near_Jump), 0xFFF0A86A(Code_Near_Jump)
  FFF0A86D  EF61              mov.l   r6, r1
  FFF0A86F  3F6601            rtsd    #4, r6-r6
