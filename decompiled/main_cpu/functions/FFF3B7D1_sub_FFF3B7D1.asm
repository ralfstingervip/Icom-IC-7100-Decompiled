; ============================================================================
; Function: sub_FFF3B7D1
; Address:  0xFFF3B7D1 - 0xFFF3B80F (size=62 bytes, chunks=1)
; Callees (7):
;   -> 0xFFF50991 (sub_FFF50991) [Code_Near_Call]
;   -> 0xFFF51A23 (sub_FFF51A23) [Code_Near_Call]
;   -> 0xFFF5146C (sub_FFF5146C) [Code_Near_Call]
;   -> 0xFFF51988 (sub_FFF51988) [Code_Near_Call]
;   -> 0xFFF51475 (sub_FFF51475) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3B7D1:
  ; XREF IN: 0xFFF86D90(Data_Offset)
  FFF3B7D1  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B7D7  5845              movu.b  [r4], r5
  FFF3B7D9  6105              cmp     #0, r5
  FFF3B7DB  18                bne.s   loc_FFF3B7E3  ; XREF OUT: 0xFFF3B7E3:loc_FFF3B7E3
  FFF3B7DC  6611              mov.l   #1, r1
  FFF3B7DE  05B35101          bsr.a   sub_FFF50991  ; XREF OUT: 0xFFF50991:sub_FFF50991
  FFF3B7E2  0D                bra.s   loc_FFF3B7E7  ; XREF OUT: 0xFFF3B7E7:loc_FFF3B7E7
loc_FFF3B7E3:
  ; XREF IN: 0xFFF3B7DB(Code_Near_Jump)
  FFF3B7E3  05406201          bsr.a   sub_FFF51A23  ; XREF OUT: 0xFFF51A23:sub_FFF51A23
loc_FFF3B7E7:
  ; XREF IN: 0xFFF3B7E2(Code_Near_Jump)
  FFF3B7E7  05855C01          bsr.a   sub_FFF5146C  ; XREF OUT: 0xFFF5146C:sub_FFF5146C
  FFF3B7EB  059D6101          bsr.a   sub_FFF51988  ; XREF OUT: 0xFFF51988:sub_FFF51988
  FFF3B7EF  FB5228340000      mov.l   #byte_3428, r5  ; XREF OUT: 0x00003428:byte_3428
  FFF3B7F5  D351              mov.w   r1, [r5]
  FFF3B7F7  057E5C01          bsr.a   sub_FFF51475  ; XREF OUT: 0xFFF51475:sub_FFF51475
  FFF3B7FB  6011              sub     #1, r1
  FFF3B7FD  FB422A340000      mov.l   #byte_342A, r4  ; XREF OUT: 0x0000342A:byte_342A
  FFF3B803  D341              mov.w   r1, [r4]
  FFF3B805  6611              mov.l   #1, r1
  FFF3B807  05A600FF          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3B80B  04DA3BFD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
