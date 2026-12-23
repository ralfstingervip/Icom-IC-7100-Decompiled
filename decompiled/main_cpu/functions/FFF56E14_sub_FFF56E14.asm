; ============================================================================
; Function: sub_FFF56E14
; Address:  0xFFF56E14 - 0xFFF56E38 (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B5E2 (sub_FFF3B5DE) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF56AAE (sub_FFF56AAE) [Code_Near_Call]
; ============================================================================

sub_FFF56E14:
  ; XREF IN: 0xFFF3B5E2(Code_Near_Call)
  FFF56E14  6E67              pushm   r6-r7
  FFF56E16  EF17              mov.l   r1, r7
  FFF56E18  6606              mov.l   #0, r6
loc_FFF56E1A:
  ; XREF IN: 0xFFF56E2A(Code_Near_Jump)
  FFF56E1A  5B71              movu.b  r7, r1
  FFF56E1C  3992FC            bsr.w   sub_FFF56AAE  ; XREF OUT: 0xFFF56AAE:sub_FFF56AAE
  FFF56E1F  6101              cmp     #0, r1
  FFF56E21  1B                bne.s   loc_FFF56E24  ; XREF OUT: 0xFFF56E24:loc_FFF56E24
  FFF56E22  6216              add     #1, r6
loc_FFF56E24:
  ; XREF IN: 0xFFF56E21(Code_Near_Jump)
  FFF56E24  5B75              movu.b  r7, r5
  FFF56E26  6017              sub     #1, r7
  FFF56E28  6105              cmp     #0, r5
  FFF56E2A  21F0              bne.b   loc_FFF56E1A  ; XREF OUT: 0xFFF56E1A:loc_FFF56E1A
  FFF56E2C  5F66              movu.w  r6, r6
  FFF56E2E  6106              cmp     #0, r6
  FFF56E30  13                beq.s   loc_FFF56E33  ; XREF OUT: 0xFFF56E33:loc_FFF56E33
  FFF56E31  6016              sub     #1, r6
loc_FFF56E33:
  ; XREF IN: 0xFFF56E30(Code_Near_Jump)
  FFF56E33  5F61              movu.w  r6, r1
  FFF56E35  3F6702            rtsd    #8, r6-r7
