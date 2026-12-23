; ============================================================================
; Function: sub_FFF38814
; Address:  0xFFF38814 - 0xFFF38826 (size=18 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF55CF4 (sub_FFF55CF4) [Code_Near_Call]
;   -> 0xFFF3C300 (sub_FFF3C300) [Code_Near_Call]
;   -> 0xFFF3BA87 (sub_FFF3BA87) [Code_Near_Jump]
; ============================================================================

sub_FFF38814:
  ; XREF IN: 0xFFF3882A(Data_Offset)
  FFF38814  39CAEB            bsr.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF38817  05DDD401          bsr.a   sub_FFF55CF4  ; XREF OUT: 0xFFF55CF4:sub_FFF55CF4
  FFF3881B  75415B            mov.l   #5Bh, r1 ; '['
  FFF3881E  05E23A00          bsr.a   sub_FFF3C300  ; XREF OUT: 0xFFF3C300:sub_FFF3C300
  FFF38822  04653200          bra.a   sub_FFF3BA87  ; XREF OUT: 0xFFF3BA87:sub_FFF3BA87
