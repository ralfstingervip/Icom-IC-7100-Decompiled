; ============================================================================
; Function: sub_FFF56755
; Address:  0xFFF56755 - 0xFFF5677A (size=37 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF565B0 (sub_FFF565B0) [Code_Near_Call]
;   -> 0xFFF5677A (sub_FFF5677A) [Code_Near_Call]
; ============================================================================

sub_FFF56755:
  FFF56755  7EA6              push.l  r6
  FFF56757  FB52C4420000      mov.l   #byte_42C4, r5  ; XREF OUT: 0x000042C4:byte_42C4
  FFF5675D  EF16              mov.l   r1, r6
  FFF5675F  5851              movu.b  [r5], r1
  FFF56761  394FFE            bsr.w   sub_FFF565B0  ; XREF OUT: 0xFFF565B0:sub_FFF565B0
  FFF56764  2E0D              bra.b   loc_FFF56771  ; XREF OUT: 0xFFF56771:loc_FFF56771
loc_FFF56766:
  ; XREF IN: 0xFFF5676D(Code_Near_Jump), 0xFFF56775(Code_Near_Jump)
  FFF56766  6611              mov.l   #1, r1
  FFF56768  391200            bsr.w   sub_FFF5677A  ; XREF OUT: 0xFFF5677A:sub_FFF5677A
  FFF5676B  6101              cmp     #0, r1
  FFF5676D  20F9              beq.b   loc_FFF56766  ; XREF OUT: 0xFFF56766:loc_FFF56766
  FFF5676F  6016              sub     #1, r6
loc_FFF56771:
  ; XREF IN: 0xFFF56764(Code_Near_Jump)
  FFF56771  5B66              movu.b  r6, r6
  FFF56773  6106              cmp     #0, r6
  FFF56775  21F1              bne.b   loc_FFF56766  ; XREF OUT: 0xFFF56766:loc_FFF56766
  FFF56777  3F6601            rtsd    #4, r6-r6
