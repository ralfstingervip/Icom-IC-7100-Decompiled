; ============================================================================
; Function: sub_FFF4EAF2
; Address:  0xFFF4EAF2 - 0xFFF4EB2B (size=57 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4ECCE (sub_FFF4EBC0) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF4DE39 (sub_FFF4DE39) [Code_Near_Call]
;   -> 0xFFF44540 (sub_FFF44540) [Code_Near_Call]
;   -> 0xFFF4DE82 (sub_FFF4DE82) [Code_Near_Call]
;   -> 0xFFF4EE84 (sub_FFF4EE84) [Code_Near_Call]
; ============================================================================

sub_FFF4EAF2:
  ; XREF IN: 0xFFF4ECCE(Code_Near_Call)
  FFF4EAF2  6E67              pushm   r6-r7
  FFF4EAF4  FB72E7E60000      mov.l   #byte_E6E7, r7  ; XREF OUT: 0x0000E6E7:byte_E6E7
  FFF4EAFA  5876              movu.b  [r7], r6
  FFF4EAFC  053DF3FF          bsr.a   sub_FFF4DE39  ; XREF OUT: 0xFFF4DE39:sub_FFF4DE39
  FFF4EB00  4716              cmp     r1, r6
  FFF4EB02  200C              beq.b   loc_FFF4EB0E  ; XREF OUT: 0xFFF4EB0E:loc_FFF4EB0E
  FFF4EB04  0535F3FF          bsr.a   sub_FFF4DE39  ; XREF OUT: 0xFFF4DE39:sub_FFF4DE39
  FFF4EB08  C371              mov.b   r1, [r7]
  FFF4EB0A  05365AFF          bsr.a   sub_FFF44540  ; XREF OUT: 0xFFF44540:sub_FFF44540
loc_FFF4EB0E:
  ; XREF IN: 0xFFF4EB02(Code_Near_Jump)
  FFF4EB0E  B07E              movu.b  1[r7], r6
  FFF4EB10  0572F3FF          bsr.a   sub_FFF4DE82  ; XREF OUT: 0xFFF4DE82:sub_FFF4DE82
  FFF4EB14  4716              cmp     r1, r6
  FFF4EB16  2012              beq.b   loc_FFF4EB28  ; XREF OUT: 0xFFF4EB28:loc_FFF4EB28
  FFF4EB18  056AF3FF          bsr.a   sub_FFF4DE82  ; XREF OUT: 0xFFF4DE82:sub_FFF4DE82
  FFF4EB1C  8079              mov.b   r1, 1[r7]
  FFF4EB1E  396603            bsr.w   sub_FFF4EE84  ; XREF OUT: 0xFFF4EE84:sub_FFF4EE84
  FFF4EB21  6121              cmp     #2, r1
  FFF4EB23  1D                bne.s   loc_FFF4EB28  ; XREF OUT: 0xFFF4EB28:loc_FFF4EB28
  FFF4EB24  051C5AFF          bsr.a   sub_FFF44540  ; XREF OUT: 0xFFF44540:sub_FFF44540
loc_FFF4EB28:
  ; XREF IN: 0xFFF4EB16(Code_Near_Jump), 0xFFF4EB23(Code_Near_Jump)
  FFF4EB28  3F6702            rtsd    #8, r6-r7
