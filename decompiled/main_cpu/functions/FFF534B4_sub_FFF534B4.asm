; ============================================================================
; Function: sub_FFF534B4
; Address:  0xFFF534B4 - 0xFFF534D8 (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B608 (sub_FFF3B604) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF53526 (sub_FFF53526) [Code_Near_Call]
; ============================================================================

sub_FFF534B4:
  ; XREF IN: 0xFFF3B608(Code_Near_Call)
  FFF534B4  6E67              pushm   r6-r7
  FFF534B6  EF17              mov.l   r1, r7
  FFF534B8  6606              mov.l   #0, r6
loc_FFF534BA:
  ; XREF IN: 0xFFF534CA(Code_Near_Jump)
  FFF534BA  5B71              movu.b  r7, r1
  FFF534BC  396A00            bsr.w   sub_FFF53526  ; XREF OUT: 0xFFF53526:sub_FFF53526
  FFF534BF  6101              cmp     #0, r1
  FFF534C1  13                beq.s   loc_FFF534C4  ; XREF OUT: 0xFFF534C4:loc_FFF534C4
  FFF534C2  6216              add     #1, r6
loc_FFF534C4:
  ; XREF IN: 0xFFF534C1(Code_Near_Jump)
  FFF534C4  5B75              movu.b  r7, r5
  FFF534C6  6017              sub     #1, r7
  FFF534C8  6105              cmp     #0, r5
  FFF534CA  21F0              bne.b   loc_FFF534BA  ; XREF OUT: 0xFFF534BA:loc_FFF534BA
  FFF534CC  5F66              movu.w  r6, r6
  FFF534CE  6106              cmp     #0, r6
  FFF534D0  13                beq.s   loc_FFF534D3  ; XREF OUT: 0xFFF534D3:loc_FFF534D3
  FFF534D1  6016              sub     #1, r6
loc_FFF534D3:
  ; XREF IN: 0xFFF534D0(Code_Near_Jump)
  FFF534D3  5F61              movu.w  r6, r1
  FFF534D5  3F6702            rtsd    #8, r6-r7
