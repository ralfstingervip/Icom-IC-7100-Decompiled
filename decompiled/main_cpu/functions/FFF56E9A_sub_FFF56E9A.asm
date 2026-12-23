; ============================================================================
; Function: sub_FFF56E9A
; Address:  0xFFF56E9A - 0xFFF56ED0 (size=54 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF565C3 (sub_FFF565B0) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF59C5E (sub_FFF59C5E) [Code_Near_Call]
; ============================================================================

sub_FFF56E9A:
  ; XREF IN: 0xFFF565C3(Code_Near_Call)
  FFF56E9A  FB5202F70000      mov.l   #byte_F702, r5  ; XREF OUT: 0x0000F702:byte_F702
  FFF56EA0  7EA5              push.l  r5
  FFF56EA2  FB52FBF60000      mov.l   #byte_F6FB, r5  ; XREF OUT: 0x0000F6FB:byte_F6FB
  FFF56EA8  7EA5              push.l  r5
  FFF56EAA  FB52C9F60000      mov.l   #byte_F6C9, r5  ; XREF OUT: 0x0000F6C9:byte_F6C9
  FFF56EB0  7EA5              push.l  r5
  FFF56EB2  FB426BF50000      mov.l   #byte_F56B, r4  ; XREF OUT: 0x0000F56B:byte_F56B
  FFF56EB8  FB320DF40000      mov.l   #byte_F40D, r3  ; XREF OUT: 0x0000F40D:byte_F40D
  FFF56EBE  FB22FFF30000      mov.l   #byte_F3FF, r2  ; XREF OUT: 0x0000F3FF:byte_F3FF
  FFF56EC4  FB12A1F20000      mov.l   #byte_F2A1, r1  ; XREF OUT: 0x0000F2A1:byte_F2A1
  FFF56ECA  05942D00          bsr.a   sub_FFF59C5E  ; XREF OUT: 0xFFF59C5E:sub_FFF59C5E
  FFF56ECE  6703              rtsd    #3
