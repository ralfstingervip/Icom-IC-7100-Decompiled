; ============================================================================
; Function: sub_FFF3ADF7
; Address:  0xFFF3ADF7 - 0xFFF3AE1C (size=37 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3ACC0 (sub_FFF3AC5E) [Code_Near_Call]
;   <- 0xFFF3ADE1 (sub_FFF3AD60) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF3AE65 (sub_FFF3AE65) [Code_Near_Call]
;   -> 0xFFF3AEAF (sub_FFF3AEAF) [Code_Near_Call]
;   -> 0xFFF3AE1C (sub_FFF3AE1C) [Code_Near_Call]
; ============================================================================

sub_FFF3ADF7:
  ; XREF IN: 0xFFF3ACC0(Code_Near_Call), 0xFFF3ADE1(Code_Near_Call)
  FFF3ADF7  6E67              pushm   r6-r7
  FFF3ADF9  FB72AC080000      mov.l   #byte_8AC, r7  ; XREF OUT: 0x000008AC:byte_8AC
  FFF3ADFF  3C7300            mov.b   #0, 3[r7]
  FFF3AE02  EF16              mov.l   r1, r6
  FFF3AE04  396100            bsr.w   sub_FFF3AE65  ; XREF OUT: 0xFFF3AE65:sub_FFF3AE65
  FFF3AE07  A0F1              mov.l   r1, 8[r7]
  FFF3AE09  39A600            bsr.w   sub_FFF3AEAF  ; XREF OUT: 0xFFF3AEAF:sub_FFF3AEAF
  FFF3AE0C  5B66              movu.b  r6, r6
  FFF3AE0E  A0F9              mov.l   r1, 0Ch[r7]
  FFF3AE10  6106              cmp     #0, r6
  FFF3AE12  1F                bne.s   loc_FFF3AE19  ; XREF OUT: 0xFFF3AE19:loc_FFF3AE19
  FFF3AE13  3C7201            mov.b   #1, 2[r7]
  FFF3AE16  390600            bsr.w   sub_FFF3AE1C  ; XREF OUT: 0xFFF3AE1C:sub_FFF3AE1C
loc_FFF3AE19:
  ; XREF IN: 0xFFF3AE12(Code_Near_Jump)
  FFF3AE19  3F6702            rtsd    #8, r6-r7
