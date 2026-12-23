; ============================================================================
; Function: sub_FFF4D50E
; Address:  0xFFF4D50E - 0xFFF4D54B (size=61 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF53437 (sub_FFF533BF) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4FA9E (sub_FFF4FA9E) [Code_Near_Call]
;   -> 0xFFF5AE5E (sub_FFF5AE5E) [Code_Near_Call]
;   -> 0xFFF58E4E (sub_FFF58E4E) [Code_Near_Call]
; ============================================================================

sub_FFF4D50E:
  ; XREF IN: 0xFFF53437(Code_Near_Call)
  FFF4D50E  7EA6              push.l  r6
  FFF4D510  6040              sub     #4, sp
  FFF4D512  EF16              mov.l   r1, r6
  FFF4D514  5B21              movu.b  r2, r1
  FFF4D516  05882500          bsr.a   sub_FFF4FA9E  ; XREF OUT: 0xFFF4FA9E:sub_FFF4FA9E
  FFF4D51A  E301              mov.l   r1, 4+var_4[sp]
  FFF4D51C  5805              movu.b  4+var_4[sp], r5
  FFF4D51E  6125              cmp     #2, r5
  FFF4D520  2020              beq.b   loc_FFF4D540  ; XREF OUT: 0xFFF4D540:loc_FFF4D540
  FFF4D522  6115              cmp     #1, r5
  FFF4D524  210F              bne.b   loc_FFF4D533  ; XREF OUT: 0xFFF4D533:loc_FFF4D533
  FFF4D526  B80D              movu.w  4+var_2[sp], r5
  FFF4D528  EF61              mov.l   r6, r1
  FFF4D52A  5B52              movu.b  r5, r2
  FFF4D52C  0532D900          bsr.a   sub_FFF5AE5E  ; XREF OUT: 0xFFF5AE5E:sub_FFF5AE5E
  FFF4D530  3F6602            rtsd    #8, r6-r6
loc_FFF4D533:
  ; XREF IN: 0xFFF4D524(Code_Near_Jump)
  FFF4D533  EF61              mov.l   r6, r1
  FFF4D535  754310            mov.l   #10h, r3
  FFF4D538  754220            mov.l   #20h, r2 ; ' '
  FFF4D53B  7F88              sstr.b
  FFF4D53D  3F6602            rtsd    #8, r6-r6
loc_FFF4D540:
  ; XREF IN: 0xFFF4D520(Code_Near_Jump)
  FFF4D540  B80A              movu.w  4+var_2[sp], r2
  FFF4D542  EF61              mov.l   r6, r1
  FFF4D544  050AB900          bsr.a   sub_FFF58E4E  ; XREF OUT: 0xFFF58E4E:sub_FFF58E4E
  FFF4D548  3F6602            rtsd    #8, r6-r6
