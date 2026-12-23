; ============================================================================
; Function: sub_FFF38507
; Address:  0xFFF38507 - 0xFFF3851C (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38507:
  ; XREF IN: 0xFFF8067C(Data_Offset)
  FFF38507  7EA6              push.l  r6
  FFF38509  EF16              mov.l   r1, r6
  FFF3850B  FB12F484F3FF      mov.l   #sub_FFF384F4, r1  ; XREF OUT: 0xFFF384F4:sub_FFF384F4
  FFF38511  394BF0            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38514  F86401            mov.b   #1, [r6]
  FFF38517  6611              mov.l   #1, r1
  FFF38519  3F6601            rtsd    #4, r6-r6
