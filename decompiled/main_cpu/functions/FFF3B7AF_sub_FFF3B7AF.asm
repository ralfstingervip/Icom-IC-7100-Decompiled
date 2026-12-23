; ============================================================================
; Function: sub_FFF3B7AF
; Address:  0xFFF3B7AF - 0xFFF3B7D1 (size=34 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF4D0D3 (sub_FFF4D0D3) [Code_Near_Call]
;   -> 0xFFF2B87B (sub_FFF2B87B) [Code_Near_Call]
;   -> 0xFFF4C953 (sub_FFF4C953) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3B7AF:
  ; XREF IN: 0xFFF86D78(Data_Offset)
  FFF3B7AF  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B7B5  5845              movu.b  [r4], r5
  FFF3B7B7  6105              cmp     #0, r5
  FFF3B7B9  210E              bne.b   loc_FFF3B7C7  ; XREF OUT: 0xFFF3B7C7:loc_FFF3B7C7
  FFF3B7BB  05181901          bsr.a   sub_FFF4D0D3  ; XREF OUT: 0xFFF4D0D3:sub_FFF4D0D3
  FFF3B7BF  05BC00FF          bsr.a   sub_FFF2B87B  ; XREF OUT: 0xFFF2B87B:sub_FFF2B87B
  FFF3B7C3  05901101          bsr.a   sub_FFF4C953  ; XREF OUT: 0xFFF4C953:sub_FFF4C953
loc_FFF3B7C7:
  ; XREF IN: 0xFFF3B7B9(Code_Near_Jump)
  FFF3B7C7  6601              mov.l   #0, r1
  FFF3B7C9  05E400FF          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3B7CD  04183CFD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
