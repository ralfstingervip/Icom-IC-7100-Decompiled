; ============================================================================
; Function: sub_FFF3C603
; Address:  0xFFF3C603 - 0xFFF3C620 (size=29 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF6B3C0 (sub_FFF6B3C0) [Code_Near_Call]
;   -> 0xFFF6B3F3 (sub_FFF6B3F3) [Code_Near_Call]
; ============================================================================

sub_FFF3C603:
  ; XREF IN: 0xFFF869EC(Data_Offset)
  FFF3C603  6E67              pushm   r6-r7
  FFF3C605  EF17              mov.l   r1, r7
  FFF3C607  66E1              mov.l   #0Eh, r1
  FFF3C609  05B7ED02          bsr.a   sub_FFF6B3C0  ; XREF OUT: 0xFFF6B3C0:sub_FFF6B3C0
  FFF3C60D  6606              mov.l   #0, r6
  FFF3C60F  6101              cmp     #0, r1
  FFF3C611  12                beq.s   loc_FFF3C61B  ; XREF OUT: 0xFFF3C61B:loc_FFF3C61B
  FFF3C612  05E1ED02          bsr.a   sub_FFF6B3F3  ; XREF OUT: 0xFFF6B3F3:sub_FFF6B3F3
  FFF3C616  F87402            mov.b   #2, [r7]
  FFF3C619  6616              mov.l   #1, r6
loc_FFF3C61B:
  ; XREF IN: 0xFFF3C611(Code_Near_Jump)
  FFF3C61B  EF61              mov.l   r6, r1
  FFF3C61D  3F6702            rtsd    #8, r6-r7
