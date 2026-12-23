; ============================================================================
; Function: sub_FFF5409D
; Address:  0xFFF5409D - 0xFFF540CC (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5361F (sub_FFF5361D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5AEB1 (sub_FFF5AEB1) [Code_Near_Call]
; ============================================================================

sub_FFF5409D:
  ; XREF IN: 0xFFF5361F(Code_Near_Call)
  FFF5409D  6E67              pushm   r6-r7
  FFF5409F  6607              mov.l   #0, r7
  FFF540A1  711601            add     #1, r1, r6
loc_FFF540A4:
  ; XREF IN: 0xFFF540BE(Code_Near_Jump)
  FFF540A4  5B77              movu.b  r7, r7
  FFF540A6  FB5244CF0000      mov.l   #byte_CF44, r5  ; XREF OUT: 0x0000CF44:byte_CF44
  FFF540AC  FEC751            movu.b  [r7, r5], r1
  FFF540AF  05026E00          bsr.a   sub_FFF5AEB1  ; XREF OUT: 0xFFF5AEB1:sub_FFF5AEB1
  FFF540B3  6101              cmp     #0, r1
  FFF540B5  13                beq.s   loc_FFF540B8  ; XREF OUT: 0xFFF540B8:loc_FFF540B8
  FFF540B6  6016              sub     #1, r6
loc_FFF540B8:
  ; XREF IN: 0xFFF540B5(Code_Near_Jump)
  FFF540B8  5B66              movu.b  r6, r6
  FFF540BA  6217              add     #1, r7
  FFF540BC  6106              cmp     #0, r6
  FFF540BE  21E6              bne.b   loc_FFF540A4  ; XREF OUT: 0xFFF540A4:loc_FFF540A4
  FFF540C0  5B77              movu.b  r7, r7
  FFF540C2  6107              cmp     #0, r7
  FFF540C4  13                beq.s   loc_FFF540C7  ; XREF OUT: 0xFFF540C7:loc_FFF540C7
  FFF540C5  6017              sub     #1, r7
loc_FFF540C7:
  ; XREF IN: 0xFFF540C4(Code_Near_Jump)
  FFF540C7  5B71              movu.b  r7, r1
  FFF540C9  3F6702            rtsd    #8, r6-r7
