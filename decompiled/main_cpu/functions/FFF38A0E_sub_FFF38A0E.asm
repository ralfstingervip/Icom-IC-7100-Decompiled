; ============================================================================
; Function: sub_FFF38A0E
; Address:  0xFFF38A0E - 0xFFF38A2C (size=30 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF50F43 (sub_FFF50F43) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38A0E:
  ; XREF IN: 0xFFF80BEC(Data_Offset)
  FFF38A0E  7EA6              push.l  r6
  FFF38A10  EF16              mov.l   r1, r6
  FFF38A12  6611              mov.l   #1, r1
  FFF38A14  052F8501          bsr.a   sub_FFF50F43  ; XREF OUT: 0xFFF50F43:sub_FFF50F43
  FFF38A18  6101              cmp     #0, r1
  FFF38A1A  1C                bne.s   loc_FFF38A1E  ; XREF OUT: 0xFFF38A1E:loc_FFF38A1E
  FFF38A1B  F86403            mov.b   #3, [r6]
loc_FFF38A1E:
  ; XREF IN: 0xFFF38A1A(Code_Near_Jump)
  FFF38A1E  FB123A74F3FF      mov.l   #sub_FFF3743A, r1  ; XREF OUT: 0xFFF3743A:sub_FFF3743A
  FFF38A24  3938EB            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38A27  6611              mov.l   #1, r1
  FFF38A29  3F6601            rtsd    #4, r6-r6
