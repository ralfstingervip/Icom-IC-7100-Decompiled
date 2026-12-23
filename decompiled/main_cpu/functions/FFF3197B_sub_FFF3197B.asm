; ============================================================================
; Function: sub_FFF3197B
; Address:  0xFFF3197B - 0xFFF31981 (size=6 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF31981 (sub_FFF31981) [Code_Near_Call]
;   -> 0xFFF2E6C3 (sub_FFF2E6C3) [Code_Near_Jump]
; ============================================================================

sub_FFF3197B:
  ; XREF IN: 0xFFF81A74(Data_Offset)
  FFF3197B  390600            bsr.w   sub_FFF31981  ; XREF OUT: 0xFFF31981:sub_FFF31981
  FFF3197E  3845CD            bra.w   sub_FFF2E6C3  ; XREF OUT: 0xFFF2E6C3:sub_FFF2E6C3
