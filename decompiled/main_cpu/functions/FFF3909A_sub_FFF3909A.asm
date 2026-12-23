; ============================================================================
; Function: sub_FFF3909A
; Address:  0xFFF3909A - 0xFFF390BA (size=32 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
;   -> 0xFFF659E5 (sub_FFF659E5) [Code_Near_Call]
; ============================================================================

sub_FFF3909A:
  ; XREF IN: 0xFFF8151C(Data_Offset)
  FFF3909A  7EA6              push.l  r6
  FFF3909C  EF16              mov.l   r1, r6
  FFF3909E  FB127690F3FF      mov.l   #sub_FFF39076, r1  ; XREF OUT: 0xFFF39076:sub_FFF39076
  FFF390A4  39B8E4            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF390A7  053EC902          bsr.a   sub_FFF659E5  ; XREF OUT: 0xFFF659E5:sub_FFF659E5
  FFF390AB  6101              cmp     #0, r1
  FFF390AD  15                beq.s   loc_FFF390B2  ; XREF OUT: 0xFFF390B2:loc_FFF390B2
  FFF390AE  F86402            mov.b   #2, [r6]
  FFF390B1  0C                bra.s   loc_FFF390B5  ; XREF OUT: 0xFFF390B5:loc_FFF390B5
loc_FFF390B2:
  ; XREF IN: 0xFFF390AD(Code_Near_Jump)
  FFF390B2  F86401            mov.b   #1, [r6]
loc_FFF390B5:
  ; XREF IN: 0xFFF390B1(Code_Near_Jump)
  FFF390B5  6611              mov.l   #1, r1
  FFF390B7  3F6601            rtsd    #4, r6-r6
