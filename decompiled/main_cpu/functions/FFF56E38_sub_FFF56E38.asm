; ============================================================================
; Function: sub_FFF56E38
; Address:  0xFFF56E38 - 0xFFF56E5D (size=37 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5665D (sub_FFF5665B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF56AAE (sub_FFF56AAE) [Code_Near_Call]
; ============================================================================

sub_FFF56E38:
  ; XREF IN: 0xFFF5665D(Code_Near_Call)
  FFF56E38  6E67              pushm   r6-r7
  FFF56E3A  6607              mov.l   #0, r7
  FFF56E3C  711601            add     #1, r1, r6
loc_FFF56E3F:
  ; XREF IN: 0xFFF56E4F(Code_Near_Jump)
  FFF56E3F  5B71              movu.b  r7, r1
  FFF56E41  396DFC            bsr.w   sub_FFF56AAE  ; XREF OUT: 0xFFF56AAE:sub_FFF56AAE
  FFF56E44  6101              cmp     #0, r1
  FFF56E46  1B                bne.s   loc_FFF56E49  ; XREF OUT: 0xFFF56E49:loc_FFF56E49
  FFF56E47  6016              sub     #1, r6
loc_FFF56E49:
  ; XREF IN: 0xFFF56E46(Code_Near_Jump)
  FFF56E49  5F66              movu.w  r6, r6
  FFF56E4B  6217              add     #1, r7
  FFF56E4D  6106              cmp     #0, r6
  FFF56E4F  21F0              bne.b   loc_FFF56E3F  ; XREF OUT: 0xFFF56E3F:loc_FFF56E3F
  FFF56E51  5B77              movu.b  r7, r7
  FFF56E53  6107              cmp     #0, r7
  FFF56E55  13                beq.s   loc_FFF56E58  ; XREF OUT: 0xFFF56E58:loc_FFF56E58
  FFF56E56  6017              sub     #1, r7
loc_FFF56E58:
  ; XREF IN: 0xFFF56E55(Code_Near_Jump)
  FFF56E58  5B71              movu.b  r7, r1
  FFF56E5A  3F6702            rtsd    #8, r6-r7
