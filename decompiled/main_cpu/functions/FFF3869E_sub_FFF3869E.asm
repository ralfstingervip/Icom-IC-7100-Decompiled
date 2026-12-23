; ============================================================================
; Function: sub_FFF3869E
; Address:  0xFFF3869E - 0xFFF386B3 (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF3869E:
  ; XREF IN: 0xFFF807FC(Data_Offset)
  FFF3869E  7EA6              push.l  r6
  FFF386A0  EF16              mov.l   r1, r6
  FFF386A2  FB129486F3FF      mov.l   #sub_FFF38694, r1  ; XREF OUT: 0xFFF38694:sub_FFF38694
  FFF386A8  39B4EE            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF386AB  F86401            mov.b   #1, [r6]
  FFF386AE  6611              mov.l   #1, r1
  FFF386B0  3F6601            rtsd    #4, r6-r6
