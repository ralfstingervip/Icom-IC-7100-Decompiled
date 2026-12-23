; ============================================================================
; Function: sub_FFF3897E
; Address:  0xFFF3897E - 0xFFF38996 (size=24 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF50F09 (sub_FFF50F09) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF3897E:
  ; XREF IN: 0xFFF80B2C(Data_Offset)
  FFF3897E  7EA6              push.l  r6
  FFF38980  EF16              mov.l   r1, r6
  FFF38982  05878501          bsr.a   sub_FFF50F09  ; XREF OUT: 0xFFF50F09:sub_FFF50F09
  FFF38986  C361              mov.b   r1, [r6]
  FFF38988  FB123A74F3FF      mov.l   #sub_FFF3743A, r1  ; XREF OUT: 0xFFF3743A:sub_FFF3743A
  FFF3898E  39CEEB            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38991  6611              mov.l   #1, r1
  FFF38993  3F6601            rtsd    #4, r6-r6
