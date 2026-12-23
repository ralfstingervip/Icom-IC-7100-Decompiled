; ============================================================================
; Function: sub_FFF216C7
; Address:  0xFFF216C7 - 0xFFF21736 (size=111 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF216BA (sub_FFF2168C) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF2165E (sub_FFF2165E) [Code_Near_Call]
;   -> 0xFFF3BD44 (sub_FFF3BD44) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF24EDF (sub_FFF24EDF) [Code_Near_Call]
;   -> 0xFFF212A4 (sub_FFF212A4) [Code_Near_Call]
;   -> 0xFFF212DC (sub_FFF212DC) [Code_Near_Call]
;   -> 0xFFF24F2D (sub_FFF24F2D) [Code_Near_Call]
;   -> 0xFFF212F5 (sub_FFF212F5) [Code_Near_Call]
;   -> 0xFFF21631 (sub_FFF21631) [Code_Near_Call]
; ============================================================================

sub_FFF216C7:
  ; XREF IN: 0xFFF216BA(Code_Near_Call), 0xFFF216AB(Data_Offset)
  FFF216C7  6E67              pushm   r6-r7
  FFF216C9  3995FF            bsr.w   sub_FFF2165E  ; XREF OUT: 0xFFF2165E:sub_FFF2165E
  FFF216CC  6607              mov.l   #0, r7
  FFF216CE  EF16              mov.l   r1, r6
  FFF216D0  6101              cmp     #0, r1
  FFF216D2  213A              bne.b   loc_FFF2170C  ; XREF OUT: 0xFFF2170C:loc_FFF2170C
  FFF216D4  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF216DA  B959              movu.w  0Ah[r5], r1
  FFF216DC  0568A601          bsr.a   sub_FFF3BD44  ; XREF OUT: 0xFFF3BD44:sub_FFF3BD44
  FFF216E0  6101              cmp     #0, r1
  FFF216E2  17                beq.s   loc_FFF216E9  ; XREF OUT: 0xFFF216E9:loc_FFF216E9
  FFF216E3  058CA801          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF216E7  6647              mov.l   #4, r7
loc_FFF216E9:
  ; XREF IN: 0xFFF216E2(Code_Near_Jump)
  FFF216E9  754246            mov.l   #46h, r2 ; 'F'
  FFF216EC  6621              mov.l   #2, r1
  FFF216EE  05F13700          bsr.a   sub_FFF24EDF  ; XREF OUT: 0xFFF24EDF:sub_FFF24EDF
  FFF216F2  39B2FB            bsr.w   sub_FFF212A4  ; XREF OUT: 0xFFF212A4:sub_FFF212A4
  FFF216F5  FB520AAB0000      mov.l   #byte_AB0A, r5  ; XREF OUT: 0x0000AB0A:byte_AB0A
  FFF216FB  C351              mov.b   r1, [r5]
  FFF216FD  6621              mov.l   #2, r1
  FFF216FF  39DDFB            bsr.w   sub_FFF212DC  ; XREF OUT: 0xFFF212DC:sub_FFF212DC
  FFF21702  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF21708  F055              bset    #5, [r5].b
  FFF2170A  2E14              bra.b   loc_FFF2171E  ; XREF OUT: 0xFFF2171E:loc_FFF2171E
loc_FFF2170C:
  ; XREF IN: 0xFFF216D2(Code_Near_Jump)
  FFF2170C  FB42FAAE0000      mov.l   #byte_AEFA, r4  ; XREF OUT: 0x0000AEFA:byte_AEFA
  FFF21712  5845              movu.b  [r4], r5
  FFF21714  6125              cmp     #2, r5
  FFF21716  1D                bne.s   loc_FFF2171B  ; XREF OUT: 0xFFF2171B:loc_FFF2171B
  FFF21717  05163800          bsr.a   sub_FFF24F2D  ; XREF OUT: 0xFFF24F2D:sub_FFF24F2D
loc_FFF2171B:
  ; XREF IN: 0xFFF21716(Code_Near_Jump)
  FFF2171B  39DAFB            bsr.w   sub_FFF212F5  ; XREF OUT: 0xFFF212F5:sub_FFF212F5
loc_FFF2171E:
  ; XREF IN: 0xFFF2170A(Code_Near_Jump)
  FFF2171E  FD74D601          xor     #1, r6
  FFF21722  5B61              movu.b  r6, r1
  FFF21724  390DFF            bsr.w   sub_FFF21631  ; XREF OUT: 0xFFF21631:sub_FFF21631
  FFF21727  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF2172D  F057              bset    #7, [r5].b
  FFF2172F  F054              bset    #4, [r5].b
  FFF21731  EF71              mov.l   r7, r1
  FFF21733  3F6702            rtsd    #8, r6-r7
