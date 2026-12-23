; ============================================================================
; Function: sub_FFF38E3D
; Address:  0xFFF38E3D - 0xFFF38E64 (size=39 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2C63C (sub_FFF2C63C) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38E3D:
  ; XREF IN: 0xFFF813CC(Data_Offset)
  FFF38E3D  7EA6              push.l  r6
  FFF38E3F  EF16              mov.l   r1, r6
  FFF38E41  05FB37FF          bsr.a   sub_FFF2C63C  ; XREF OUT: 0xFFF2C63C:sub_FFF2C63C
  FFF38E45  6101              cmp     #0, r1
  FFF38E47  210C              bne.b   loc_FFF38E53  ; XREF OUT: 0xFFF38E53:loc_FFF38E53
  FFF38E49  F86402            mov.b   #2, [r6]
  FFF38E4C  FB123A74F3FF      mov.l   #sub_FFF3743A, r1  ; XREF OUT: 0xFFF3743A:sub_FFF3743A
  FFF38E52  0A                bra.s   loc_FFF38E5C  ; XREF OUT: 0xFFF38E5C:loc_FFF38E5C
loc_FFF38E53:
  ; XREF IN: 0xFFF38E47(Code_Near_Jump)
  FFF38E53  F86401            mov.b   #1, [r6]
  FFF38E56  FB12368EF3FF      mov.l   #sub_FFF38E36, r1  ; XREF OUT: 0xFFF38E36:sub_FFF38E36
loc_FFF38E5C:
  ; XREF IN: 0xFFF38E52(Code_Near_Jump)
  FFF38E5C  3900E7            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38E5F  6611              mov.l   #1, r1
  FFF38E61  3F6601            rtsd    #4, r6-r6
