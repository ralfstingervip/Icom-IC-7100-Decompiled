; ============================================================================
; Function: sub_FFF0B714
; Address:  0xFFF0B714 - 0xFFF0B727 (size=19 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF0A920 (sub_FFF0A920) [Code_Near_Call]
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
; ============================================================================

sub_FFF0B714:
  ; XREF IN: 0xFFF7DC98(Data_Offset)
  FFF0B714  7EA6              push.l  r6
  FFF0B716  EF16              mov.l   r1, r6
  FFF0B718  3908F2            bsr.w   sub_FFF0A920  ; XREF OUT: 0xFFF0A920:sub_FFF0A920
  FFF0B71B  05AEF200          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF0B71F  C361              mov.b   r1, [r6]
  FFF0B721  716101            add     #1, r6, r1
  FFF0B724  3F6601            rtsd    #4, r6-r6
