; ============================================================================
; Function: sub_FFF38574
; Address:  0xFFF38574 - 0xFFF3859C (size=40 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF4B46E (sub_FFF4B46E) [Code_Near_Call]
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38574:
  ; XREF IN: 0xFFF8070C(Data_Offset)
  FFF38574  7EA6              push.l  r6
  FFF38576  FB421AD60000      mov.l   #byte_D61A, r4  ; XREF OUT: 0x0000D61A:byte_D61A
  FFF3857C  3C4101            mov.b   #1, 1[r4]
  FFF3857F  EF16              mov.l   r1, r6
  FFF38581  05ED2E01          bsr.a   sub_FFF4B46E  ; XREF OUT: 0xFFF4B46E:sub_FFF4B46E
  FFF38585  6601              mov.l   #0, r1
  FFF38587  05D201FF          bsr.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
  FFF3858B  FB123A74F3FF      mov.l   #sub_FFF3743A, r1  ; XREF OUT: 0xFFF3743A:sub_FFF3743A
  FFF38591  39CBEF            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38594  F86404            mov.b   #4, [r6]
  FFF38597  6611              mov.l   #1, r1
  FFF38599  3F6601            rtsd    #4, r6-r6
