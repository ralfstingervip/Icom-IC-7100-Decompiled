; ============================================================================
; Function: sub_FFF37248
; Address:  0xFFF37248 - 0xFFF37277 (size=47 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF37286 (sub_FFF37277) [Code_Near_Call]
;   <- 0xFFF3729E (sub_FFF37293) [Code_Near_Call]
;   <- 0xFFF3730E (sub_FFF372A8) [Code_Near_Call]
; ============================================================================

sub_FFF37248:
  ; XREF IN: 0xFFF37286(Code_Near_Call), 0xFFF3729E(Code_Near_Call), 0xFFF3730E(Code_Near_Call)
  FFF37248  6E68              pushm   r6-r8
  FFF3724A  5B15              movu.b  r1, r5
  FFF3724C  FB8204FEF7FF      mov.l   #unk_FFF7FE04, r8  ; XREF OUT: 0xFFF7FE04:unk_FFF7FE04
  FFF37252  751530            mul     #30h, r5 ; '0'
  FFF37255  6607              mov.l   #0, r7
  FFF37257  4B58              add     r5, r8
  FFF37259  EF76              mov.l   r7, r6
  FFF3725B  2E10              bra.b   loc_FFF3726B  ; XREF OUT: 0xFFF3726B:loc_FFF3726B
loc_FFF3725D:
  ; XREF IN: 0xFFF37272(Code_Near_Jump)
  FFF3725D  ED8505            mov.l   14h[r8], r5
  FFF37260  EF61              mov.l   r6, r1
  FFF37262  7F15              jsr     r5
  FFF37264  6101              cmp     #0, r1
  FFF37266  1B                bne.s   loc_FFF37269  ; XREF OUT: 0xFFF37269:loc_FFF37269
  FFF37267  6217              add     #1, r7
loc_FFF37269:
  ; XREF IN: 0xFFF37266(Code_Near_Jump)
  FFF37269  6216              add     #1, r6
loc_FFF3726B:
  ; XREF IN: 0xFFF3725B(Code_Near_Jump)
  FFF3726B  5B66              movu.b  r6, r6
  FFF3726D  5B71              movu.b  r7, r1
  FFF3726F  458601            cmp     1[r8], r6
  FFF37272  2BEB              ble.b   loc_FFF3725D  ; XREF OUT: 0xFFF3725D:loc_FFF3725D
  FFF37274  3F6803            rtsd    #0Ch, r6-r8
