; ============================================================================
; Function: sub_FFF45F0B
; Address:  0xFFF45F0B - 0xFFF45F56 (size=75 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF45F70 (sub_FFF45F56) [Code_Near_Call]
;   <- 0xFFF45FAF (sub_FFF45F85) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF45D3A (sub_FFF45D3A) [Code_Near_Call]
; ============================================================================

sub_FFF45F0B:
  ; XREF IN: 0xFFF45F70(Code_Near_Call), 0xFFF45FAF(Code_Near_Call)
  FFF45F0B  6E68              pushm   r6-r8
  FFF45F0D  FB42D63F0000      mov.l   #byte_3FD6, r4  ; XREF OUT: 0x00003FD6:byte_3FD6
  FFF45F13  D342              mov.w   r2, [r4]
  FFF45F15  EF17              mov.l   r1, r7
  FFF45F17  6616              mov.l   #1, r6
  FFF45F19  FB82D2370000      mov.l   #byte_37D2, r8  ; XREF OUT: 0x000037D2:byte_37D2
loc_FFF45F1F:
  ; XREF IN: 0xFFF45F39(Code_Near_Jump)
  FFF45F1F  FB42D63F0000      mov.l   #byte_3FD6, r4  ; XREF OUT: 0x00003FD6:byte_3FD6
  FFF45F25  5C45              movu.w  [r4], r5
  FFF45F27  6105              cmp     #0, r5
  FFF45F29  2028              beq.b   loc_FFF45F51  ; XREF OUT: 0xFFF45F51:loc_FFF45F51
  FFF45F2B  598503            movu.b  3[r8], r5
  FFF45F2E  6105              cmp     #0, r5
  FFF45F30  14                beq.s   loc_FFF45F34  ; XREF OUT: 0xFFF45F34:loc_FFF45F34
  FFF45F31  3909FE            bsr.w   sub_FFF45D3A  ; XREF OUT: 0xFFF45D3A:sub_FFF45D3A
loc_FFF45F34:
  ; XREF IN: 0xFFF45F30(Code_Near_Jump)
  FFF45F34  598506            movu.b  6[r8], r5
  FFF45F37  6105              cmp     #0, r5
  FFF45F39  20E6              beq.b   loc_FFF45F1F  ; XREF OUT: 0xFFF45F1F:loc_FFF45F1F
  FFF45F3B  5C83              movu.w  [r8], r3
  FFF45F3D  6123              cmp     #2, r3
  FFF45F3F  210E              bne.b   loc_FFF45F4D  ; XREF OUT: 0xFFF45F4D:loc_FFF45F4D
  FFF45F41  EF71              mov.l   r7, r1
  FFF45F43  FB22A5370000      mov.l   #byte_37A5, r2  ; XREF OUT: 0x000037A5:byte_37A5
  FFF45F49  7F8F              smovf
  FFF45F4B  6606              mov.l   #0, r6
loc_FFF45F4D:
  ; XREF IN: 0xFFF45F3F(Code_Near_Jump)
  FFF45F4D  F9840600          mov.b   #0, 6[r8]
loc_FFF45F51:
  ; XREF IN: 0xFFF45F29(Code_Near_Jump)
  FFF45F51  EF61              mov.l   r6, r1
  FFF45F53  3F6803            rtsd    #0Ch, r6-r8
