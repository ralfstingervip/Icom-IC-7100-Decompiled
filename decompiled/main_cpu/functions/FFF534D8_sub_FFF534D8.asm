; ============================================================================
; Function: sub_FFF534D8
; Address:  0xFFF534D8 - 0xFFF53500 (size=40 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF5307A (sub_FFF53078) [Code_Near_Call]
;   <- 0xFFF5312F (sub_FFF5310F) [Code_Near_Call]
;   <- 0xFFF5313A (sub_FFF5310F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF53526 (sub_FFF53526) [Code_Near_Call]
; ============================================================================

sub_FFF534D8:
  ; XREF IN: 0xFFF5307A(Code_Near_Call), 0xFFF5312F(Code_Near_Call), 0xFFF5313A(Code_Near_Call)
  FFF534D8  6E67              pushm   r6-r7
  FFF534DA  6607              mov.l   #0, r7
  FFF534DC  711601            add     #1, r1, r6
loc_FFF534DF:
  ; XREF IN: 0xFFF534F4(Code_Near_Jump)
  FFF534DF  EF71              mov.l   r7, r1
  FFF534E1  394500            bsr.w   sub_FFF53526  ; XREF OUT: 0xFFF53526:sub_FFF53526
  FFF534E4  6101              cmp     #0, r1
  FFF534E6  13                beq.s   loc_FFF534E9  ; XREF OUT: 0xFFF534E9:loc_FFF534E9
  FFF534E7  6016              sub     #1, r6
loc_FFF534E9:
  ; XREF IN: 0xFFF534E6(Code_Near_Jump)
  FFF534E9  6217              add     #1, r7
  FFF534EB  5F66              movu.w  r6, r6
  FFF534ED  5B77              movu.b  r7, r7
  FFF534EF  6106              cmp     #0, r6
  FFF534F1  15                beq.s   loc_FFF534F6  ; XREF OUT: 0xFFF534F6:loc_FFF534F6
  FFF534F2  6107              cmp     #0, r7
  FFF534F4  21EB              bne.b   loc_FFF534DF  ; XREF OUT: 0xFFF534DF:loc_FFF534DF
loc_FFF534F6:
  ; XREF IN: 0xFFF534F1(Code_Near_Jump)
  FFF534F6  6107              cmp     #0, r7
  FFF534F8  13                beq.s   loc_FFF534FB  ; XREF OUT: 0xFFF534FB:loc_FFF534FB
  FFF534F9  6017              sub     #1, r7
loc_FFF534FB:
  ; XREF IN: 0xFFF534F8(Code_Near_Jump)
  FFF534FB  5B71              movu.b  r7, r1
  FFF534FD  3F6702            rtsd    #8, r6-r7
