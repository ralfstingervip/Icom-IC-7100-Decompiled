; ============================================================================
; Function: sub_FFF3B52D
; Address:  0xFFF3B52D - 0xFFF3B566 (size=57 bytes, chunks=1)
; Callees (6):
;   -> 0xFFF50991 (sub_FFF50991) [Code_Near_Call]
;   -> 0xFFF5146C (sub_FFF5146C) [Code_Near_Call]
;   -> 0xFFF51988 (sub_FFF51988) [Code_Near_Call]
;   -> 0xFFF51475 (sub_FFF51475) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3B52D:
  ; XREF IN: 0xFFF86B80(Data_Offset)
  FFF3B52D  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B533  5845              movu.b  [r4], r5
  FFF3B535  6105              cmp     #0, r5
  FFF3B537  1F                bne.s   loc_FFF3B53E  ; XREF OUT: 0xFFF3B53E:loc_FFF3B53E
  FFF3B538  6631              mov.l   #3, r1
  FFF3B53A  05575401          bsr.a   sub_FFF50991  ; XREF OUT: 0xFFF50991:sub_FFF50991
loc_FFF3B53E:
  ; XREF IN: 0xFFF3B537(Code_Near_Jump)
  FFF3B53E  052E5F01          bsr.a   sub_FFF5146C  ; XREF OUT: 0xFFF5146C:sub_FFF5146C
  FFF3B542  05466401          bsr.a   sub_FFF51988  ; XREF OUT: 0xFFF51988:sub_FFF51988
  FFF3B546  FB5228340000      mov.l   #byte_3428, r5  ; XREF OUT: 0x00003428:byte_3428
  FFF3B54C  D351              mov.w   r1, [r5]
  FFF3B54E  05275F01          bsr.a   sub_FFF51475  ; XREF OUT: 0xFFF51475:sub_FFF51475
  FFF3B552  6011              sub     #1, r1
  FFF3B554  FB422A340000      mov.l   #byte_342A, r4  ; XREF OUT: 0x0000342A:byte_342A
  FFF3B55A  D341              mov.w   r1, [r4]
  FFF3B55C  6611              mov.l   #1, r1
  FFF3B55E  054F03FF          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3B562  04833EFD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
