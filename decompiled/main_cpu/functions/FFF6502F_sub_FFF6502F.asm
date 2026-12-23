; ============================================================================
; Function: sub_FFF6502F
; Address:  0xFFF6502F - 0xFFF6505E (size=47 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1AE70 (sub_FFF1AE70) [Code_Near_Call]
; ============================================================================

sub_FFF6502F:
  FFF6502F  6E67              pushm   r6-r7
  FFF65031  6682              mov.l   #8, r2
  FFF65033  EF16              mov.l   r1, r6
  FFF65035  053B5EFB          bsr.a   sub_FFF1AE70  ; XREF OUT: 0xFFF1AE70:sub_FFF1AE70
  FFF65039  6607              mov.l   #0, r7
  FFF6503B  6101              cmp     #0, r1
  FFF6503D  201C              beq.b   loc_FFF65059  ; XREF OUT: 0xFFF65059:loc_FFF65059
  FFF6503F  B265              movu.b  8[r6], r5
  FFF65041  6684              mov.l   #8, r4
  FFF65043  6214              add     #1, r4
  FFF65045  75555F            cmp     #5Fh, r5 ; '_'
  FFF65048  2111              bne.b   loc_FFF65059  ; XREF OUT: 0xFFF65059:loc_FFF65059
  FFF6504A  5B41              movu.b  r4, r1
  FFF6504C  4B61              add     r6, r1
  FFF6504E  6662              mov.l   #6, r2
  FFF65050  05205EFB          bsr.a   sub_FFF1AE70  ; XREF OUT: 0xFFF1AE70:sub_FFF1AE70
  FFF65054  6101              cmp     #0, r1
  FFF65056  13                beq.s   loc_FFF65059  ; XREF OUT: 0xFFF65059:loc_FFF65059
  FFF65057  6617              mov.l   #1, r7
loc_FFF65059:
  ; XREF IN: 0xFFF6503D(Code_Near_Jump), 0xFFF65048(Code_Near_Jump), 0xFFF65056(Code_Near_Jump)
  FFF65059  EF71              mov.l   r7, r1
  FFF6505B  3F6702            rtsd    #8, r6-r7
