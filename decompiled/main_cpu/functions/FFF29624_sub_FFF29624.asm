; ============================================================================
; Function: sub_FFF29624
; Address:  0xFFF29624 - 0xFFF29644 (size=32 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2938B (sub_FFF29371) [Code_Near_Call]
;   <- 0xFFF29429 (sub_FFF29417) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9C0C8: '\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t'
; ============================================================================

sub_FFF29624:
  ; XREF IN: 0xFFF2938B(Code_Near_Call), 0xFFF29429(Code_Near_Call)
  FFF29624  6040              sub     #4, sp
  FFF29626  E301              mov.l   r1, 4+var_4[sp]
  FFF29628  5805              movu.b  4+var_4[sp], r5
  FFF2962A  F406              btst    #6, [sp].b
  FFF2962C  FCDB32            scgeu.l r3
  FFF2962F  6DA5              shll    #1Ah, r5
  FFF29631  6C43              shll    #4, r3
  FFF29633  69C5              shlr    #1Ch, r5
  FFF29635  4B53              add     r5, r3
  FFF29637  FB22C8C0F9FF      mov.l   #asc_FFF9C0C8, r2; "\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t"  ; XREF OUT: 0xFFF9C0C8:asc_FFF9C0C8
  FFF2963D  5B33              movu.b  r3, r3
  FFF2963F  FEC321            movu.b  [r3, r2], r1
  FFF29642  6701              rtsd    #1
