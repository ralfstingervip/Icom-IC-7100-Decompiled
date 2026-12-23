; ============================================================================
; Function: sub_FFF52253
; Address:  0xFFF52253 - 0xFFF5229A (size=71 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF512D3 (sub_FFF512D3) [Code_Near_Call]
; ============================================================================

sub_FFF52253:
  ; XREF IN: 0xFFF51510(Data_Offset)
  FFF52253  7EA6              push.l  r6
  FFF52255  EF26              mov.l   r2, r6
  FFF52257  EF12              mov.l   r1, r2
  FFF52259  FB12920D0000      mov.l   #byte_D92, r1  ; XREF OUT: 0x00000D92:byte_D92
  FFF5225F  6683              mov.l   #8, r3
  FFF52261  7F8F              smovf
  FFF52263  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF52269  5945EB            movu.b  0EBh[r4], r5
  FFF5226C  6105              cmp     #0, r5
  FFF5226E  2124              bne.b   loc_FFF52292  ; XREF OUT: 0xFFF52292:loc_FFF52292
  FFF52270  6601              mov.l   #0, r1
  FFF52272  3961F0            bsr.w   sub_FFF512D3  ; XREF OUT: 0xFFF512D3:sub_FFF512D3
  FFF52275  6101              cmp     #0, r1
  FFF52277  211B              bne.b   loc_FFF52292  ; XREF OUT: 0xFFF52292:loc_FFF52292
  FFF52279  FB129A0D0000      mov.l   #byte_D9A, r1  ; XREF OUT: 0x00000D9A:byte_D9A
  FFF5227F  FB22920D0000      mov.l   #byte_D92, r2  ; XREF OUT: 0x00000D92:byte_D92
  FFF52285  6673              mov.l   #7, r3
  FFF52287  7F8F              smovf
  FFF52289  FB129A0D0000      mov.l   #byte_D9A, r1  ; XREF OUT: 0x00000D9A:byte_D9A
  FFF5228F  3C1747            mov.b   #47h, 7[r1] ; 'G'
loc_FFF52292:
  ; XREF IN: 0xFFF5226E(Code_Near_Jump), 0xFFF52277(Code_Near_Jump)
  FFF52292  F86404            mov.b   #4, [r6]
  FFF52295  6611              mov.l   #1, r1
  FFF52297  3F6601            rtsd    #4, r6-r6
