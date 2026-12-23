; ============================================================================
; Function: sub_FFF20BAB
; Address:  0xFFF20BAB - 0xFFF20BC2 (size=23 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF20E56 (sub_FFF20E56) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF20BAB:
  ; XREF IN: 0xFFF20B98(Data_Offset)
  FFF20BAB  6601              mov.l   #0, r1
  FFF20BAD  39A902            bsr.w   sub_FFF20E56  ; XREF OUT: 0xFFF20E56:sub_FFF20E56
  FFF20BB0  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF20BB6  B94D              movu.w  0Ah[r4], r5
  FFF20BB8  6155              cmp     #5, r5
  FFF20BBA  1D                bne.s   loc_FFF20BBF  ; XREF OUT: 0xFFF20BBF:loc_FFF20BBF
  FFF20BBB  05B4B301          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF20BBF:
  ; XREF IN: 0xFFF20BBA(Code_Near_Jump)
  FFF20BBF  6601              mov.l   #0, r1
  FFF20BC1  02                rts
