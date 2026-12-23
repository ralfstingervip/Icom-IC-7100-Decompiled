; ============================================================================
; Function: sub_FFF2935B
; Address:  0xFFF2935B - 0xFFF29371 (size=22 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2937D (sub_FFF29371) [Code_Near_Call]
;   <- 0xFFF2941F (sub_FFF29417) [Code_Near_Call]
;   <- 0xFFF2948F (sub_FFF29487) [Code_Near_Call]
; ============================================================================

sub_FFF2935B:
  ; XREF IN: 0xFFF2937D(Code_Near_Call), 0xFFF2941F(Code_Near_Call), 0xFFF2948F(Code_Near_Call)
  FFF2935B  6040              sub     #4, sp
  FFF2935D  E301              mov.l   r1, 4+var_4[sp]
  FFF2935F  6601              mov.l   #0, r1
  FFF29361  F50702            btst    #7, 4+var_2[sp].b
  FFF29364  1D                bne.s   loc_FFF29369  ; XREF OUT: 0xFFF29369:loc_FFF29369
  FFF29365  6621              mov.l   #2, r1
  FFF29367  6701              rtsd    #1
loc_FFF29369:
  ; XREF IN: 0xFFF29364(Code_Near_Jump)
  FFF29369  F50001            btst    #0, 4+var_3[sp].b
  FFF2936C  1B                bne.s   loc_FFF2936F  ; XREF OUT: 0xFFF2936F:loc_FFF2936F
  FFF2936D  6611              mov.l   #1, r1
loc_FFF2936F:
  ; XREF IN: 0xFFF2936C(Code_Near_Jump)
  FFF2936F  6701              rtsd    #1
