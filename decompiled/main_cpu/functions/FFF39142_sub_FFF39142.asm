; ============================================================================
; Function: sub_FFF39142
; Address:  0xFFF39142 - 0xFFF39160 (size=30 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF659E5 (sub_FFF659E5) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF39142:
  ; XREF IN: 0xFFF39164(Data_Offset)
  FFF39142  05A3C802          bsr.a   sub_FFF659E5  ; XREF OUT: 0xFFF659E5:sub_FFF659E5
  FFF39146  6101              cmp     #0, r1
  FFF39148  200E              beq.b   loc_FFF39156  ; XREF OUT: 0xFFF39156:loc_FFF39156
  FFF3914A  6603              mov.l   #0, r3
  FFF3914C  6612              mov.l   #1, r2
  FFF3914E  75413E            mov.l   #3Eh, r1 ; '>'
  FFF39151  055D7EFD          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
  FFF39155  08                bra.s   loc_FFF3915D  ; XREF OUT: 0xFFF3915D:loc_FFF3915D
loc_FFF39156:
  ; XREF IN: 0xFFF39148(Code_Near_Jump)
  FFF39156  754139            mov.l   #39h, r1 ; '9'
  FFF39159  05942F00          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF3915D:
  ; XREF IN: 0xFFF39155(Code_Near_Jump)
  FFF3915D  3881E2            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
