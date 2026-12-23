; ============================================================================
; Function: sub_FFF3859C
; Address:  0xFFF3859C - 0xFFF385C4 (size=40 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF4B46E (sub_FFF4B46E) [Code_Near_Call]
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF3859C:
  ; XREF IN: 0xFFF8073C(Data_Offset)
  FFF3859C  7EA6              push.l  r6
  FFF3859E  FB421AD60000      mov.l   #byte_D61A, r4  ; XREF OUT: 0x0000D61A:byte_D61A
  FFF385A4  3C4100            mov.b   #0, 1[r4]
  FFF385A7  EF16              mov.l   r1, r6
  FFF385A9  05C52E01          bsr.a   sub_FFF4B46E  ; XREF OUT: 0xFFF4B46E:sub_FFF4B46E
  FFF385AD  6601              mov.l   #0, r1
  FFF385AF  05AA01FF          bsr.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
  FFF385B3  FB123A74F3FF      mov.l   #sub_FFF3743A, r1  ; XREF OUT: 0xFFF3743A:sub_FFF3743A
  FFF385B9  39A3EF            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF385BC  F86404            mov.b   #4, [r6]
  FFF385BF  6611              mov.l   #1, r1
  FFF385C1  3F6601            rtsd    #4, r6-r6
