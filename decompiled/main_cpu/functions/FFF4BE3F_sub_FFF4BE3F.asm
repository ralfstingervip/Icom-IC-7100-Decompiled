; ============================================================================
; Function: sub_FFF4BE3F
; Address:  0xFFF4BE3F - 0xFFF4BE64 (size=37 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4BD38 (sub_FFF4BD36) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4BD5F (sub_FFF4BD5F) [Code_Near_Call]
; ============================================================================

sub_FFF4BE3F:
  ; XREF IN: 0xFFF4BD38(Code_Near_Call)
  FFF4BE3F  6E67              pushm   r6-r7
  FFF4BE41  6607              mov.l   #0, r7
  FFF4BE43  711601            add     #1, r1, r6
loc_FFF4BE46:
  ; XREF IN: 0xFFF4BE56(Code_Near_Jump)
  FFF4BE46  5F71              movu.w  r7, r1
  FFF4BE48  3917FF            bsr.w   sub_FFF4BD5F  ; XREF OUT: 0xFFF4BD5F:sub_FFF4BD5F
  FFF4BE4B  6101              cmp     #0, r1
  FFF4BE4D  1B                bne.s   loc_FFF4BE50  ; XREF OUT: 0xFFF4BE50:loc_FFF4BE50
  FFF4BE4E  6016              sub     #1, r6
loc_FFF4BE50:
  ; XREF IN: 0xFFF4BE4D(Code_Near_Jump)
  FFF4BE50  5F66              movu.w  r6, r6
  FFF4BE52  6217              add     #1, r7
  FFF4BE54  6106              cmp     #0, r6
  FFF4BE56  21F0              bne.b   loc_FFF4BE46  ; XREF OUT: 0xFFF4BE46:loc_FFF4BE46
  FFF4BE58  5F77              movu.w  r7, r7
  FFF4BE5A  6107              cmp     #0, r7
  FFF4BE5C  13                beq.s   loc_FFF4BE5F  ; XREF OUT: 0xFFF4BE5F:loc_FFF4BE5F
  FFF4BE5D  6017              sub     #1, r7
loc_FFF4BE5F:
  ; XREF IN: 0xFFF4BE5C(Code_Near_Jump)
  FFF4BE5F  5F71              movu.w  r7, r1
  FFF4BE61  3F6702            rtsd    #8, r6-r7
