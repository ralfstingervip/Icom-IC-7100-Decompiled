; ============================================================================
; Function: sub_FFF3B71C
; Address:  0xFFF3B71C - 0xFFF3B75A (size=62 bytes, chunks=1)
; Callees (7):
;   -> 0xFFF50991 (sub_FFF50991) [Code_Near_Call]
;   -> 0xFFF51A23 (sub_FFF51A23) [Code_Near_Call]
;   -> 0xFFF5146C (sub_FFF5146C) [Code_Near_Call]
;   -> 0xFFF51988 (sub_FFF51988) [Code_Near_Call]
;   -> 0xFFF51475 (sub_FFF51475) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3B71C:
  ; XREF IN: 0xFFF86D18(Data_Offset)
  FFF3B71C  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B722  5845              movu.b  [r4], r5
  FFF3B724  6105              cmp     #0, r5
  FFF3B726  18                bne.s   loc_FFF3B72E  ; XREF OUT: 0xFFF3B72E:loc_FFF3B72E
  FFF3B727  6621              mov.l   #2, r1
  FFF3B729  05685201          bsr.a   sub_FFF50991  ; XREF OUT: 0xFFF50991:sub_FFF50991
  FFF3B72D  0D                bra.s   loc_FFF3B732  ; XREF OUT: 0xFFF3B732:loc_FFF3B732
loc_FFF3B72E:
  ; XREF IN: 0xFFF3B726(Code_Near_Jump)
  FFF3B72E  05F56201          bsr.a   sub_FFF51A23  ; XREF OUT: 0xFFF51A23:sub_FFF51A23
loc_FFF3B732:
  ; XREF IN: 0xFFF3B72D(Code_Near_Jump)
  FFF3B732  053A5D01          bsr.a   sub_FFF5146C  ; XREF OUT: 0xFFF5146C:sub_FFF5146C
  FFF3B736  05526201          bsr.a   sub_FFF51988  ; XREF OUT: 0xFFF51988:sub_FFF51988
  FFF3B73A  FB5228340000      mov.l   #byte_3428, r5  ; XREF OUT: 0x00003428:byte_3428
  FFF3B740  D351              mov.w   r1, [r5]
  FFF3B742  05335D01          bsr.a   sub_FFF51475  ; XREF OUT: 0xFFF51475:sub_FFF51475
  FFF3B746  6011              sub     #1, r1
  FFF3B748  FB422A340000      mov.l   #byte_342A, r4  ; XREF OUT: 0x0000342A:byte_342A
  FFF3B74E  D341              mov.w   r1, [r4]
  FFF3B750  6611              mov.l   #1, r1
  FFF3B752  055B01FF          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3B756  048F3CFD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
