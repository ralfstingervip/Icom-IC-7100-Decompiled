; ============================================================================
; Function: sub_FFF4BE1B
; Address:  0xFFF4BE1B - 0xFFF4BE3F (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B4C7 (sub_FFF3B4A0) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4BD5F (sub_FFF4BD5F) [Code_Near_Call]
; ============================================================================

sub_FFF4BE1B:
  ; XREF IN: 0xFFF3B4C7(Code_Near_Call)
  FFF4BE1B  6E67              pushm   r6-r7
  FFF4BE1D  EF17              mov.l   r1, r7
  FFF4BE1F  6606              mov.l   #0, r6
loc_FFF4BE21:
  ; XREF IN: 0xFFF4BE31(Code_Near_Jump)
  FFF4BE21  5F71              movu.w  r7, r1
  FFF4BE23  393CFF            bsr.w   sub_FFF4BD5F  ; XREF OUT: 0xFFF4BD5F:sub_FFF4BD5F
  FFF4BE26  6101              cmp     #0, r1
  FFF4BE28  1B                bne.s   loc_FFF4BE2B  ; XREF OUT: 0xFFF4BE2B:loc_FFF4BE2B
  FFF4BE29  6216              add     #1, r6
loc_FFF4BE2B:
  ; XREF IN: 0xFFF4BE28(Code_Near_Jump)
  FFF4BE2B  5F75              movu.w  r7, r5
  FFF4BE2D  6017              sub     #1, r7
  FFF4BE2F  6105              cmp     #0, r5
  FFF4BE31  21F0              bne.b   loc_FFF4BE21  ; XREF OUT: 0xFFF4BE21:loc_FFF4BE21
  FFF4BE33  5F66              movu.w  r6, r6
  FFF4BE35  6106              cmp     #0, r6
  FFF4BE37  13                beq.s   loc_FFF4BE3A  ; XREF OUT: 0xFFF4BE3A:loc_FFF4BE3A
  FFF4BE38  6016              sub     #1, r6
loc_FFF4BE3A:
  ; XREF IN: 0xFFF4BE37(Code_Near_Jump)
  FFF4BE3A  5F61              movu.w  r6, r1
  FFF4BE3C  3F6702            rtsd    #8, r6-r7
