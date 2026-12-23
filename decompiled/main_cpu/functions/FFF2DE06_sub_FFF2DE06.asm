; ============================================================================
; Function: sub_FFF2DE06
; Address:  0xFFF2DE06 - 0xFFF2DE2F (size=41 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2DBDA (sub_FFF2DBDA) [Code_Near_Call]
;   -> 0xFFF3F409 (sub_FFF3F409) [Code_Near_Call]
; ============================================================================

sub_FFF2DE06:
  ; XREF IN: 0xFFF85BB8(Data_Offset)
  FFF2DE06  6E67              pushm   r6-r7
  FFF2DE08  6040              sub     #4, sp
  FFF2DE0A  EF12              mov.l   r1, r2
  FFF2DE0C  6606              mov.l   #0, r6
  FFF2DE0E  F84404            mov.b   #4, [r4]
  FFF2DE11  EF01              mov.l   sp, r1
  FFF2DE13  6613              mov.l   #1, r3
  FFF2DE15  EF47              mov.l   r4, r7
  FFF2DE17  39C3FD            bsr.w   sub_FFF2DBDA  ; XREF OUT: 0xFFF2DBDA:sub_FFF2DBDA
  FFF2DE1A  EF61              mov.l   r6, r1
  FFF2DE1C  05ED1501          bsr.a   sub_FFF3F409  ; XREF OUT: 0xFFF3F409:sub_FFF3F409
  FFF2DE20  068401            cmp     [sp].l, r1
  FFF2DE23  2207              bgeu.b  loc_FFF2DE2A  ; XREF OUT: 0xFFF2DE2A:loc_FFF2DE2A
  FFF2DE25  6616              mov.l   #1, r6
  FFF2DE27  F87402            mov.b   #2, [r7]
loc_FFF2DE2A:
  ; XREF IN: 0xFFF2DE23(Code_Near_Jump)
  FFF2DE2A  EF61              mov.l   r6, r1
  FFF2DE2C  3F6703            rtsd    #0Ch, r6-r7
