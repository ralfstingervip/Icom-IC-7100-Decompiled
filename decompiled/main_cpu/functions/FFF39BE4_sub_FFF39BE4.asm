; ============================================================================
; Function: sub_FFF39BE4
; Address:  0xFFF39BE4 - 0xFFF39BFF (size=27 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF39D9D (sub_FFF39D9D) [Code_Near_Call]
; ============================================================================

sub_FFF39BE4:
  ; XREF IN: 0xFFF39B6F(Data_Offset)
  FFF39BE4  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF39BEA  B94D              movu.w  0Ah[r4], r5
  FFF39BEC  755517            cmp     #17h, r5
  FFF39BEF  1D                bne.s   loc_FFF39BF4  ; XREF OUT: 0xFFF39BF4:loc_FFF39BF4
  FFF39BF0  057F2300          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF39BF4:
  ; XREF IN: 0xFFF39BEF(Code_Near_Jump)
  FFF39BF4  6611              mov.l   #1, r1
  FFF39BF6  39A701            bsr.w   sub_FFF39D9D  ; XREF OUT: 0xFFF39D9D:sub_FFF39D9D
  FFF39BF9  6111              cmp     #1, r1
  FFF39BFB  1B                bne.s   loc_FFF39BFE  ; XREF OUT: 0xFFF39BFE:loc_FFF39BFE
  FFF39BFC  6601              mov.l   #0, r1
loc_FFF39BFE:
  ; XREF IN: 0xFFF39BFB(Code_Near_Jump)
  FFF39BFE  02                rts
