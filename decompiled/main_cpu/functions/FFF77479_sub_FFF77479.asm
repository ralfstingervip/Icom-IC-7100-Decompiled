; ============================================================================
; Function: sub_FFF77479
; Address:  0xFFF77479 - 0xFFF774A0 (size=39 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF738F8 (sub_FFF738C0) [Code_Near_Call]
;   <- 0xFFF74F79 (sub_FFF74EB4) [Code_Near_Call]
;   <- 0xFFF75663 (sub_FFF7563D) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF7741B (sub_FFF7741B) [Code_Near_Call]
;   -> 0xFFF76EA5 (sub_FFF76EA5) [Code_Near_Call]
;   -> 0xFFF773E7 (sub_FFF773E7) [Code_Near_Call]
; ============================================================================

sub_FFF77479:
  ; XREF IN: 0xFFF738F8(Code_Near_Call), 0xFFF74F79(Code_Near_Call), 0xFFF75663(Code_Near_Call)
  FFF77479  7EA6              push.l  r6
  FFF7747B  EF16              mov.l   r1, r6
  FFF7747D  2E16              bra.b   loc_FFF77493  ; XREF OUT: 0xFFF77493:loc_FFF77493
loc_FFF7747F:
  ; XREF IN: 0xFFF77497(Code_Near_Jump)
  FFF7747F  78E4              bset    #0Eh, r4
  FFF77481  906C              mov.w   r4, 2[r6]
  FFF77483  EF61              mov.l   r6, r1
  FFF77485  3996FF            bsr.w   sub_FFF7741B  ; XREF OUT: 0xFFF7741B:sub_FFF7741B
  FFF77488  716102            add     #2, r6, r1
  FFF7748B  391AFA            bsr.w   sub_FFF76EA5  ; XREF OUT: 0xFFF76EA5:sub_FFF76EA5
  FFF7748E  EF61              mov.l   r6, r1
  FFF77490  3957FF            bsr.w   sub_FFF773E7  ; XREF OUT: 0xFFF773E7:sub_FFF773E7
loc_FFF77493:
  ; XREF IN: 0xFFF7747D(Code_Near_Jump)
  FFF77493  B86C              movu.w  2[r6], r4
  FFF77495  7C94              btst    #9, r4
  FFF77497  21E8              bne.b   loc_FFF7747F  ; XREF OUT: 0xFFF7747F:loc_FFF7747F
  FFF77499  7894              bset    #9, r4
  FFF7749B  906C              mov.w   r4, 2[r6]
  FFF7749D  3F6601            rtsd    #4, r6-r6
