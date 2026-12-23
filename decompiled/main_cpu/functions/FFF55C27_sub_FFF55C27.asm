; ============================================================================
; Function: sub_FFF55C27
; Address:  0xFFF55C27 - 0xFFF55C5C (size=53 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5509D (sub_FFF5509B) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5589B (sub_FFF5589B) [Code_Near_Call]
;   -> 0xFFF55CB0 (sub_FFF55CB0) [Code_Near_Call]
; ============================================================================

sub_FFF55C27:
  ; XREF IN: 0xFFF5509D(Code_Near_Call)
  FFF55C27  6E67              pushm   r6-r7
  FFF55C29  EF17              mov.l   r1, r7
  FFF55C2B  3970FC            bsr.w   sub_FFF5589B  ; XREF OUT: 0xFFF5589B:sub_FFF5589B
  FFF55C2E  6606              mov.l   #0, r6
  FFF55C30  6111              cmp     #1, r1
  FFF55C32  16                beq.s   loc_FFF55C38  ; XREF OUT: 0xFFF55C38:loc_FFF55C38
  FFF55C33  6161              cmp     #6, r1
  FFF55C35  17                beq.s   loc_FFF55C3C  ; XREF OUT: 0xFFF55C3C:loc_FFF55C3C
  FFF55C36  2E21              bra.b   loc_FFF55C57  ; XREF OUT: 0xFFF55C57:loc_FFF55C57
loc_FFF55C38:
  ; XREF IN: 0xFFF55C32(Code_Near_Jump)
  FFF55C38  EF76              mov.l   r7, r6
  FFF55C3A  2E1D              bra.b   loc_FFF55C57  ; XREF OUT: 0xFFF55C57:loc_FFF55C57
loc_FFF55C3C:
  ; XREF IN: 0xFFF55C35(Code_Near_Jump)
  FFF55C3C  6217              add     #1, r7
loc_FFF55C3E:
  ; XREF IN: 0xFFF55C4E(Code_Near_Jump)
  FFF55C3E  5B61              movu.b  r6, r1
  FFF55C40  397000            bsr.w   sub_FFF55CB0  ; XREF OUT: 0xFFF55CB0:sub_FFF55CB0
  FFF55C43  6101              cmp     #0, r1
  FFF55C45  1B                bne.s   loc_FFF55C48  ; XREF OUT: 0xFFF55C48:loc_FFF55C48
  FFF55C46  6017              sub     #1, r7
loc_FFF55C48:
  ; XREF IN: 0xFFF55C45(Code_Near_Jump)
  FFF55C48  5B77              movu.b  r7, r7
  FFF55C4A  6216              add     #1, r6
  FFF55C4C  6107              cmp     #0, r7
  FFF55C4E  21F0              bne.b   loc_FFF55C3E  ; XREF OUT: 0xFFF55C3E:loc_FFF55C3E
  FFF55C50  5B66              movu.b  r6, r6
  FFF55C52  6106              cmp     #0, r6
  FFF55C54  13                beq.s   loc_FFF55C57  ; XREF OUT: 0xFFF55C57:loc_FFF55C57
  FFF55C55  6016              sub     #1, r6
loc_FFF55C57:
  ; XREF IN: 0xFFF55C36(Code_Near_Jump), 0xFFF55C3A(Code_Near_Jump), 0xFFF55C54(Code_Near_Jump)
  FFF55C57  5B61              movu.b  r6, r1
  FFF55C59  3F6702            rtsd    #8, r6-r7
