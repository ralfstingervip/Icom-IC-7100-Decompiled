; ============================================================================
; Function: sub_FFF39101
; Address:  0xFFF39101 - 0xFFF39123 (size=34 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
;   -> 0xFFF2CE54 (sub_FFF2CE54) [Code_Near_Call]
; ============================================================================

sub_FFF39101:
  ; XREF IN: 0xFFF8160C(Data_Offset)
  FFF39101  7EA6              push.l  r6
  FFF39103  EF16              mov.l   r1, r6
  FFF39105  FB12F890F3FF      mov.l   #sub_FFF390F8, r1  ; XREF OUT: 0xFFF390F8:sub_FFF390F8
  FFF3910B  3951E4            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF3910E  6601              mov.l   #0, r1
  FFF39110  05443DFF          bsr.a   sub_FFF2CE54  ; XREF OUT: 0xFFF2CE54:sub_FFF2CE54
  FFF39114  6101              cmp     #0, r1
  FFF39116  1D                bne.s   loc_FFF3911B  ; XREF OUT: 0xFFF3911B:loc_FFF3911B
  FFF39117  F86401            mov.b   #1, [r6]
  FFF3911A  0C                bra.s   loc_FFF3911E  ; XREF OUT: 0xFFF3911E:loc_FFF3911E
loc_FFF3911B:
  ; XREF IN: 0xFFF39116(Code_Near_Jump)
  FFF3911B  F86402            mov.b   #2, [r6]
loc_FFF3911E:
  ; XREF IN: 0xFFF3911A(Code_Near_Jump)
  FFF3911E  6611              mov.l   #1, r1
  FFF39120  3F6601            rtsd    #4, r6-r6
