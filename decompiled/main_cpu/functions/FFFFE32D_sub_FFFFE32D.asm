; ============================================================================
; Function: sub_FFFFE32D
; Address:  0xFFFFE32D - 0xFFFFE353 (size=38 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFE317 (sub_FFFFE0D4) [Code_Near_Call]
; Callees (1):
;   -> 0xFFFFE291 (sub_FFFFE0D4) [Code_Near_Call]
; ============================================================================

sub_FFFFE32D:
  ; XREF IN: 0xFFFFE317(Code_Near_Call)
  FFFFE32D  7EA6              push.l  r6
  FFFFE32F  EF16              mov.l   r1, r6
loc_FFFFE331:
  ; XREF IN: 0xFFFFE349(Code_Near_Jump), 0xFFFFE34E(Code_Near_Jump)
  FFFFE331  B0E5              movu.b  2[r6], r5
  FFFFE333  6105              cmp     #0, r5
  FFFFE335  201B              beq.b   loc_FFFFE350  ; XREF OUT: 0xFFFFE350:loc_FFFFE350
  FFFFE337  5C61              movu.w  [r6], r1
  FFFFE339  3958FF            bsr.w   loc_FFFFE291  ; XREF OUT: 0xFFFFE291:loc_FFFFE291
  FFFFE33C  6101              cmp     #0, r1
  FFFFE33E  2012              beq.b   loc_FFFFE350  ; XREF OUT: 0xFFFFE350:loc_FFFFE350
  FFFFE340  6111              cmp     #1, r1
  FFFFE342  19                bne.s   loc_FFFFE34B  ; XREF OUT: 0xFFFFE34B:loc_FFFFE34B
  FFFFE343  B0E5              movu.b  2[r6], r5
  FFFFE345  6015              sub     #1, r5
  FFFFE347  80E5              mov.b   r5, 2[r6]
  FFFFE349  2EE8              bra.b   loc_FFFFE331  ; XREF OUT: 0xFFFFE331:loc_FFFFE331
loc_FFFFE34B:
  ; XREF IN: 0xFFFFE342(Code_Near_Jump)
  FFFFE34B  3C6200            mov.b   #0, 2[r6]
  FFFFE34E  2EE3              bra.b   loc_FFFFE331  ; XREF OUT: 0xFFFFE331:loc_FFFFE331
loc_FFFFE350:
  ; XREF IN: 0xFFFFE335(Code_Near_Jump), 0xFFFFE33E(Code_Near_Jump)
  FFFFE350  3F6601            rtsd    #4, r6-r6
