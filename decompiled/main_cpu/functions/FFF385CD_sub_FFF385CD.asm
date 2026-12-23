; ============================================================================
; Function: sub_FFF385CD
; Address:  0xFFF385CD - 0xFFF385EF (size=34 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
;   -> 0xFFF4B706 (sub_FFF4B706) [Code_Near_Call]
; ============================================================================

sub_FFF385CD:
  ; XREF IN: 0xFFF8076C(Data_Offset)
  FFF385CD  7EA6              push.l  r6
  FFF385CF  EF16              mov.l   r1, r6
  FFF385D1  FB12C485F3FF      mov.l   #sub_FFF385C4, r1  ; XREF OUT: 0xFFF385C4:sub_FFF385C4
  FFF385D7  3985EF            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF385DA  6601              mov.l   #0, r1
  FFF385DC  052A3101          bsr.a   sub_FFF4B706  ; XREF OUT: 0xFFF4B706:sub_FFF4B706
  FFF385E0  6101              cmp     #0, r1
  FFF385E2  1D                bne.s   loc_FFF385E7  ; XREF OUT: 0xFFF385E7:loc_FFF385E7
  FFF385E3  F86401            mov.b   #1, [r6]
  FFF385E6  0C                bra.s   loc_FFF385EA  ; XREF OUT: 0xFFF385EA:loc_FFF385EA
loc_FFF385E7:
  ; XREF IN: 0xFFF385E2(Code_Near_Jump)
  FFF385E7  F86402            mov.b   #2, [r6]
loc_FFF385EA:
  ; XREF IN: 0xFFF385E6(Code_Near_Jump)
  FFF385EA  6611              mov.l   #1, r1
  FFF385EC  3F6601            rtsd    #4, r6-r6
