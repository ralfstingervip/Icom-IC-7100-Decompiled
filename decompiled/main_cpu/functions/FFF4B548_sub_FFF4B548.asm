; ============================================================================
; Function: sub_FFF4B548
; Address:  0xFFF4B548 - 0xFFF4B5A4 (size=92 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF371EA (sub_FFF37194) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF59FB1 (sub_FFF59FB1) [Code_Near_Call]
;   -> 0xFFF4BC1B (sub_FFF4BC1B) [Code_Near_Call]
;   -> 0xFFF4F9D2 (sub_FFF4F9D2) [Code_Near_Call]
; ============================================================================

sub_FFF4B548:
  ; XREF IN: 0xFFF371EA(Code_Near_Call)
  FFF4B548  7EA6              push.l  r6
  FFF4B54A  6040              sub     #4, sp
  FFF4B54C  0565EA00          bsr.a   sub_FFF59FB1  ; XREF OUT: 0xFFF59FB1:sub_FFF59FB1
  FFF4B550  6606              mov.l   #0, r6
  FFF4B552  6101              cmp     #0, r1
  FFF4B554  204B              beq.b   loc_FFF4B59F  ; XREF OUT: 0xFFF4B59F:loc_FFF4B59F
  FFF4B556  39C506            bsr.w   sub_FFF4BC1B  ; XREF OUT: 0xFFF4BC1B:sub_FFF4BC1B
  FFF4B559  7546FF            mov.l   #-1, r6
  FFF4B55C  6101              cmp     #0, r1
  FFF4B55E  2141              bne.b   loc_FFF4B59F  ; XREF OUT: 0xFFF4B59F:loc_FFF4B59F
  FFF4B560  FB42D5E60000      mov.l   #byte_E6D5, r4  ; XREF OUT: 0x0000E6D5:byte_E6D5
  FFF4B566  F84401            mov.b   #1, [r4]
  FFF4B569  FB42A2340000      mov.l   #byte_34A2, r4  ; XREF OUT: 0x000034A2:byte_34A2
  FFF4B56F  FB62C8390000      mov.l   #byte_39C8, r6  ; XREF OUT: 0x000039C8:byte_39C8
  FFF4B575  C046              mov.b   [r4], [r6]
  FFF4B577  FB22A6340000      mov.l   #byte_34A6, r2  ; XREF OUT: 0x000034A6:byte_34A6
  FFF4B57D  FB12C9390000      mov.l   #byte_39C9, r1  ; XREF OUT: 0x000039C9:byte_39C9
  FFF4B583  75432E            mov.l   #2Eh, r3 ; '.'
  FFF4B586  7F8F              smovf
  FFF4B588  054A4400          bsr.a   sub_FFF4F9D2  ; XREF OUT: 0xFFF4F9D2:sub_FFF4F9D2
  FFF4B58C  E301              mov.l   r1, 4+var_4[sp]
  FFF4B58E  5805              movu.b  4+var_4[sp], r5
  FFF4B590  6125              cmp     #2, r5
  FFF4B592  1E                bne.s   loc_FFF4B598  ; XREF OUT: 0xFFF4B598:loc_FFF4B598
  FFF4B593  D5060118          mov.w   4+var_2[sp], 30h[r6]
  FFF4B597  0E                bra.s   loc_FFF4B59D  ; XREF OUT: 0xFFF4B59D:loc_FFF4B59D
loc_FFF4B598:
  ; XREF IN: 0xFFF4B592(Code_Near_Jump)
  FFF4B598  F96918FFFF        mov.w   #-1, 30h[r6]
loc_FFF4B59D:
  ; XREF IN: 0xFFF4B597(Code_Near_Jump)
  FFF4B59D  6656              mov.l   #5, r6
loc_FFF4B59F:
  ; XREF IN: 0xFFF4B554(Code_Near_Jump), 0xFFF4B55E(Code_Near_Jump)
  FFF4B59F  EF61              mov.l   r6, r1
  FFF4B5A1  3F6602            rtsd    #8, r6-r6
