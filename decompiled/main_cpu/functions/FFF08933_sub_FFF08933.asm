; ============================================================================
; Function: sub_FFF08933
; Address:  0xFFF08933 - 0xFFF0894A (size=23 bytes, chunks=1)
; ============================================================================

sub_FFF08933:
  ; XREF IN: 0xFFF7DAD4(Data_Offset)
  FFF08933  FB42F8AA0000      mov.l   #byte_AAF8, r4  ; XREF OUT: 0x0000AAF8:byte_AAF8
  FFF08939  5845              movu.b  [r4], r5
  FFF0893B  6135              cmp     #3, r5
  FFF0893D  1A                bne.s   loc_FFF08947  ; XREF OUT: 0xFFF08947:loc_FFF08947
  FFF0893E  FB42398A0000      mov.l   #byte_8A39, r4  ; XREF OUT: 0x00008A39:byte_8A39
  FFF08944  F84401            mov.b   #1, [r4]
loc_FFF08947:
  ; XREF IN: 0xFFF0893D(Code_Near_Jump)
  FFF08947  6601              mov.l   #0, r1
  FFF08949  02                rts
