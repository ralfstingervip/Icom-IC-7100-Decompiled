; ============================================================================
; Function: sub_FFF389F3
; Address:  0xFFF389F3 - 0xFFF38A0E (size=27 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF50F43 (sub_FFF50F43) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF389F3:
  ; XREF IN: 0xFFF80BBC(Data_Offset)
  FFF389F3  7EA6              push.l  r6
  FFF389F5  EF16              mov.l   r1, r6
  FFF389F7  6601              mov.l   #0, r1
  FFF389F9  054A8501          bsr.a   sub_FFF50F43  ; XREF OUT: 0xFFF50F43:sub_FFF50F43
  FFF389FD  FB123A74F3FF      mov.l   #sub_FFF3743A, r1  ; XREF OUT: 0xFFF3743A:sub_FFF3743A
  FFF38A03  3959EB            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38A06  F86403            mov.b   #3, [r6]
  FFF38A09  6611              mov.l   #1, r1
  FFF38A0B  3F6601            rtsd    #4, r6-r6
