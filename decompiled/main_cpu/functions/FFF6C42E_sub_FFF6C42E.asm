; ============================================================================
; Function: sub_FFF6C42E
; Address:  0xFFF6C42E - 0xFFF6C43E (size=16 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6C845 (sub_FFF6C83B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6BFB8 (sub_FFF6BFB8) [Code_Near_Jump]
; ============================================================================

sub_FFF6C42E:
  ; XREF IN: 0xFFF6C845(Code_Near_Call)
  FFF6C42E  5B22              movu.b  r2, r2
  FFF6C430  6102              cmp     #0, r2
  FFF6C432  13                beq.s   loc_FFF6C435  ; XREF OUT: 0xFFF6C435:loc_FFF6C435
  FFF6C433  6612              mov.l   #1, r2
loc_FFF6C435:
  ; XREF IN: 0xFFF6C432(Code_Near_Jump)
  FFF6C435  FB32907AF8FF      mov.l   #byte_FFF87A90, r3; BE32 data -> 0xFFF9F354  ; XREF OUT: 0xFFF87A90:byte_FFF87A90
  FFF6C43B  387DFB            bra.w   sub_FFF6BFB8  ; XREF OUT: 0xFFF6BFB8:sub_FFF6BFB8
