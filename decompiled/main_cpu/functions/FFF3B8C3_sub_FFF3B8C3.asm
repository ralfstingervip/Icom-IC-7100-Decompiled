; ============================================================================
; Function: sub_FFF3B8C3
; Address:  0xFFF3B8C3 - 0xFFF3B8FC (size=57 bytes, chunks=1)
; Callees (6):
;   -> 0xFFF50991 (sub_FFF50991) [Code_Near_Call]
;   -> 0xFFF5146C (sub_FFF5146C) [Code_Near_Call]
;   -> 0xFFF51988 (sub_FFF51988) [Code_Near_Call]
;   -> 0xFFF51475 (sub_FFF51475) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3B8C3:
  ; XREF IN: 0xFFF86E68(Data_Offset)
  FFF3B8C3  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B8C9  5845              movu.b  [r4], r5
  FFF3B8CB  6105              cmp     #0, r5
  FFF3B8CD  1F                bne.s   loc_FFF3B8D4  ; XREF OUT: 0xFFF3B8D4:loc_FFF3B8D4
  FFF3B8CE  6601              mov.l   #0, r1
  FFF3B8D0  05C15001          bsr.a   sub_FFF50991  ; XREF OUT: 0xFFF50991:sub_FFF50991
loc_FFF3B8D4:
  ; XREF IN: 0xFFF3B8CD(Code_Near_Jump)
  FFF3B8D4  05985B01          bsr.a   sub_FFF5146C  ; XREF OUT: 0xFFF5146C:sub_FFF5146C
  FFF3B8D8  05B06001          bsr.a   sub_FFF51988  ; XREF OUT: 0xFFF51988:sub_FFF51988
  FFF3B8DC  FB5228340000      mov.l   #byte_3428, r5  ; XREF OUT: 0x00003428:byte_3428
  FFF3B8E2  D351              mov.w   r1, [r5]
  FFF3B8E4  05915B01          bsr.a   sub_FFF51475  ; XREF OUT: 0xFFF51475:sub_FFF51475
  FFF3B8E8  6011              sub     #1, r1
  FFF3B8EA  FB422A340000      mov.l   #byte_342A, r4  ; XREF OUT: 0x0000342A:byte_342A
  FFF3B8F0  D341              mov.w   r1, [r4]
  FFF3B8F2  6611              mov.l   #1, r1
  FFF3B8F4  05B9FFFE          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3B8F8  04ED3AFD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
