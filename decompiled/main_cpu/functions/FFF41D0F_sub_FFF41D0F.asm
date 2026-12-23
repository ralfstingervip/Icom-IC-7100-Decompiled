; ============================================================================
; Function: sub_FFF41D0F
; Address:  0xFFF41D0F - 0xFFF41D48 (size=57 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3F752 (sub_FFF3F752) [Code_Near_Call]
; ============================================================================

sub_FFF41D0F:
  ; XREF IN: 0xFFF875CC(Data_Offset)
  FFF41D0F  7EA6              push.l  r6
  FFF41D11  FB52E8D50000      mov.l   #byte_D5E8, r5  ; XREF OUT: 0x0000D5E8:byte_D5E8
  FFF41D17  EF16              mov.l   r1, r6
  FFF41D19  5851              movu.b  [r5], r1
  FFF41D1B  0537DAFF          bsr.a   sub_FFF3F752  ; XREF OUT: 0xFFF3F752:sub_FFF3F752
  FFF41D1F  FB42BAC20000      mov.l   #byte_C2BA, r4  ; XREF OUT: 0x0000C2BA:byte_C2BA
  FFF41D25  FEC145            movu.b  [r1, r4], r5
  FFF41D28  FB324FCCF9FF      mov.l   #unk_FFF9CC4F, r3  ; XREF OUT: 0xFFF9CC4F:unk_FFF9CC4F
  FFF41D2E  FEC534            movu.b  [r5, r3], r4
  FFF41D31  FB32FCD90000      mov.l   #byte_D9FC, r3  ; XREF OUT: 0x0000D9FC:byte_D9FC
  FFF41D37  5835              movu.b  [r3], r5
  FFF41D39  6274              add     #7, r4
  FFF41D3B  5B44              movu.b  r4, r4
  FFF41D3D  4745              cmp     r4, r5
  FFF41D3F  2904              blt.b   loc_FFF41D43  ; XREF OUT: 0xFFF41D43:loc_FFF41D43
  FFF41D41  6636              mov.l   #3, r6
loc_FFF41D43:
  ; XREF IN: 0xFFF41D3F(Code_Near_Jump)
  FFF41D43  5B61              movu.b  r6, r1
  FFF41D45  3F6601            rtsd    #4, r6-r6
