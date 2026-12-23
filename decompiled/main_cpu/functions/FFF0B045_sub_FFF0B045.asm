; ============================================================================
; Function: sub_FFF0B045
; Address:  0xFFF0B045 - 0xFFF0B055 (size=16 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1ED5E (sub_FFF1ED5E) [Code_Near_Call]
; ============================================================================

sub_FFF0B045:
  ; XREF IN: 0xFFF7D9A8(Data_Offset)
  FFF0B045  7EA6              push.l  r6
  FFF0B047  EF16              mov.l   r1, r6
  FFF0B049  05153D01          bsr.a   sub_FFF1ED5E  ; XREF OUT: 0xFFF1ED5E:sub_FFF1ED5E
  FFF0B04D  C361              mov.b   r1, [r6]
  FFF0B04F  716101            add     #1, r6, r1
  FFF0B052  3F6601            rtsd    #4, r6-r6
