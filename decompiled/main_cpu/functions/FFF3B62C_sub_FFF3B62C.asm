; ============================================================================
; Function: sub_FFF3B62C
; Address:  0xFFF3B62C - 0xFFF3B63F (size=37 bytes, chunks=2)
; Callees (3):
;   -> 0xFFF4B46E (sub_FFF4B46E) [Code_Near_Jump]
;   -> 0xFFF4B46E (sub_FFF4B46E) [Code_Near_Call]
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF3B62C..0xFFF3B63F ---
sub_FFF3B62C:
  ; XREF IN: 0xFFF86BE0(Data_Offset)
  FFF3B62C  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B632  5845              movu.b  [r4], r5
  FFF3B634  6105              cmp     #0, r5
  FFF3B636  15                beq.s   loc_FFF3B63B  ; XREF OUT: 0xFFF3B63B:loc_FFF3B63B
  FFF3B637  0437FE00          bra.a   sub_FFF4B46E  ; XREF OUT: 0xFFF4B46E:sub_FFF4B46E
loc_FFF3B63B:
  ; XREF IN: 0xFFF3B636(Code_Near_Jump)
  FFF3B63B  0406FD00          bra.a   loc_FFF4B341  ; XREF OUT: 0xFFF4B341:loc_FFF4B341
; --- Chunk 0xFFF4B341..0xFFF4B353 ---
loc_FFF4B341:
  ; XREF IN: 0xFFF3B63B(Code_Near_Jump)
  FFF4B341  FB421AD60000      mov.l   #byte_D61A, r4  ; XREF OUT: 0x0000D61A:byte_D61A
  FFF4B347  F84500            mov.w   #0, [r4]
  FFF4B34A  392401            bsr.w   sub_FFF4B46E  ; XREF OUT: 0xFFF4B46E:sub_FFF4B46E
  FFF4B34D  6601              mov.l   #0, r1
  FFF4B34F  040AD4FD          bra.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
