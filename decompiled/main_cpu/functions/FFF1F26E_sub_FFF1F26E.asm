; ============================================================================
; Function: sub_FFF1F26E
; Address:  0xFFF1F26E - 0xFFF1F289 (size=27 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF1F26E:
  ; XREF IN: 0xFFF1F23A(Data_Offset)
  FFF1F26E  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1F274  B94D              movu.w  0Ah[r4], r5
  FFF1F276  755515            cmp     #15h, r5
  FFF1F279  1E                bne.s   loc_FFF1F27F  ; XREF OUT: 0xFFF1F27F:loc_FFF1F27F
  FFF1F27A  05F5CC01          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF1F27E  08                bra.s   loc_FFF1F286  ; XREF OUT: 0xFFF1F286:loc_FFF1F286
loc_FFF1F27F:
  ; XREF IN: 0xFFF1F279(Code_Near_Jump)
  FFF1F27F  754115            mov.l   #15h, r1
  FFF1F282  056BCE01          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF1F286:
  ; XREF IN: 0xFFF1F27E(Code_Near_Jump)
  FFF1F286  6641              mov.l   #4, r1
  FFF1F288  02                rts
