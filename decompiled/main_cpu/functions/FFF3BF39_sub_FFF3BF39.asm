; ============================================================================
; Function: sub_FFF3BF39
; Address:  0xFFF3BF39 - 0xFFF3BF6F (size=54 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2DFC5 (sub_FFF37AED) [Code_Near_Call]
; ============================================================================

sub_FFF3BF39:
  ; XREF IN: 0xFFF2DFC5(Code_Near_Call)
  FFF3BF39  5F11              movu.w  r1, r1
  FFF3BF3B  7114DB            add     #-25h, r1, r4
  FFF3BF3E  FB525C62F8FF      mov.l   #unk_FFF8625C, r5  ; XREF OUT: 0xFFF8625C:unk_FFF8625C
  FFF3BF44  751418            mul     #18h, r4
  FFF3BF47  5B22              movu.b  r2, r2
  FFF3BF49  4B45              add     r4, r5
  FFF3BF4B  75516C            cmp     #6Ch, r1 ; 'l'
  FFF3BF4E  2011              beq.b   loc_FFF3BF5F  ; XREF OUT: 0xFFF3BF5F:loc_FFF3BF5F
  FFF3BF50  7551AA            cmp     #-56h, r1
  FFF3BF53  200C              beq.b   loc_FFF3BF5F  ; XREF OUT: 0xFFF3BF5F:loc_FFF3BF5F
  FFF3BF55  7551CA            cmp     #-36h, r1
  FFF3BF58  17                beq.s   loc_FFF3BF5F  ; XREF OUT: 0xFFF3BF5F:loc_FFF3BF5F
  FFF3BF59  7551CE            cmp     #-32h, r1
  FFF3BF5C  17                beq.s   loc_FFF3BF63  ; XREF OUT: 0xFFF3BF63:loc_FFF3BF63
  FFF3BF5D  2E0F              bra.b   loc_FFF3BF6C  ; XREF OUT: 0xFFF3BF6C:loc_FFF3BF6C
loc_FFF3BF5F:
  ; XREF IN: 0xFFF3BF4E(Code_Near_Jump), 0xFFF3BF53(Code_Near_Jump), 0xFFF3BF58(Code_Near_Jump)
  FFF3BF5F  6102              cmp     #0, r2
  FFF3BF61  1D                bne.s   loc_FFF3BF66  ; XREF OUT: 0xFFF3BF66:loc_FFF3BF66
  FFF3BF62  0A                bra.s   loc_FFF3BF6C  ; XREF OUT: 0xFFF3BF6C:loc_FFF3BF6C
loc_FFF3BF63:
  ; XREF IN: 0xFFF3BF5C(Code_Near_Jump)
  FFF3BF63  6102              cmp     #0, r2
  FFF3BF65  1F                bne.s   loc_FFF3BF6C  ; XREF OUT: 0xFFF3BF6C:loc_FFF3BF6C
loc_FFF3BF66:
  ; XREF IN: 0xFFF3BF61(Code_Near_Jump)
  FFF3BF66  FB524DCAF9FF      mov.l   #unk_FFF9CA4D, r5  ; XREF OUT: 0xFFF9CA4D:unk_FFF9CA4D
loc_FFF3BF6C:
  ; XREF IN: 0xFFF3BF5D(Code_Near_Jump), 0xFFF3BF62(Code_Near_Jump), 0xFFF3BF65(Code_Near_Jump)
  FFF3BF6C  EF51              mov.l   r5, r1
  FFF3BF6E  02                rts
