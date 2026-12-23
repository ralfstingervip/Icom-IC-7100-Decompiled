; ============================================================================
; Function: sub_FFF1F426
; Address:  0xFFF1F426 - 0xFFF1F43F (size=25 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF1F426:
  ; XREF IN: 0xFFF1F3C2(Data_Offset)
  FFF1F426  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1F42C  B94D              movu.w  0Ah[r4], r5
  FFF1F42E  61C5              cmp     #0Ch, r5
  FFF1F430  1E                bne.s   loc_FFF1F436  ; XREF OUT: 0xFFF1F436:loc_FFF1F436
  FFF1F431  053ECB01          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF1F435  0F                bra.s   loc_FFF1F43C  ; XREF OUT: 0xFFF1F43C:loc_FFF1F43C
loc_FFF1F436:
  ; XREF IN: 0xFFF1F430(Code_Near_Jump)
  FFF1F436  66C1              mov.l   #0Ch, r1
  FFF1F438  05B5CC01          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF1F43C:
  ; XREF IN: 0xFFF1F435(Code_Near_Jump)
  FFF1F43C  6641              mov.l   #4, r1
  FFF1F43E  02                rts
