; ============================================================================
; Function: sub_FFF06B54
; Address:  0xFFF06B54 - 0xFFF06B8E (size=58 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF06AD5 (sub_FFF06AB2) [Code_Near_Call]
;   <- 0xFFF06AE9 (sub_FFF06AB2) [Code_Near_Call]
;   <- 0xFFF06BBE (sub_FFF06BB6) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF0C17D (sub_FFF0C17D) [Code_Near_Call]
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
; ============================================================================

sub_FFF06B54:
  ; XREF IN: 0xFFF06AD5(Code_Near_Call), 0xFFF06AE9(Code_Near_Call), 0xFFF06BBE(Code_Near_Call)
  FFF06B54  6E67              pushm   r6-r7
  FFF06B56  5B17              movu.b  r1, r7
  FFF06B58  05255600          bsr.a   sub_FFF0C17D  ; XREF OUT: 0xFFF0C17D:sub_FFF0C17D
  FFF06B5C  6101              cmp     #0, r1
  FFF06B5E  210D              bne.b   loc_FFF06B6B  ; XREF OUT: 0xFFF06B6B:loc_FFF06B6B
  FFF06B60  FB4207BC0000      mov.l   #byte_BC07, r4  ; XREF OUT: 0x0000BC07:byte_BC07
  FFF06B66  FEC745            movu.b  [r7, r4], r5
  FFF06B69  2E1C              bra.b   loc_FFF06B85  ; XREF OUT: 0xFFF06B85:loc_FFF06B85
loc_FFF06B6B:
  ; XREF IN: 0xFFF06B5E(Code_Near_Jump)
  FFF06B6B  6605              mov.l   #0, r5
  FFF06B6D  FB62C3890000      mov.l   #byte_89C3, r6  ; XREF OUT: 0x000089C3:byte_89C3
  FFF06B73  735125C601        add     #1C625h, r5, r1
  FFF06B78  4351              sub     r5, r1
  FFF06B7A  66D3              mov.l   #0Dh, r3
  FFF06B7C  EF62              mov.l   r6, r2
  FFF06B7E  05300A01          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF06B82  FEC765            movu.b  [r7, r6], r5
loc_FFF06B85:
  ; XREF IN: 0xFFF06B69(Code_Near_Jump)
  FFF06B85  FD745502          min     #2, r5
  FFF06B89  5B51              movu.b  r5, r1
  FFF06B8B  3F6702            rtsd    #8, r6-r7
