; ============================================================================
; Function: sub_FFF386F1
; Address:  0xFFF386F1 - 0xFFF38706 (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF386F1:
  ; XREF IN: 0xFFF8085C(Data_Offset)
  FFF386F1  7EA6              push.l  r6
  FFF386F3  EF16              mov.l   r1, r6
  FFF386F5  FB12EA86F3FF      mov.l   #sub_FFF386EA, r1  ; XREF OUT: 0xFFF386EA:sub_FFF386EA
  FFF386FB  3961EE            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF386FE  F86401            mov.b   #1, [r6]
  FFF38701  6611              mov.l   #1, r1
  FFF38703  3F6601            rtsd    #4, r6-r6
