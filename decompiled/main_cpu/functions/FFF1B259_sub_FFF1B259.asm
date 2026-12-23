; ============================================================================
; Function: sub_FFF1B259
; Address:  0xFFF1B259 - 0xFFF1B276 (size=29 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF08B48 (sub_FFF08AFC) [Code_Near_Call]
;   <- 0xFFF17B25 (sub_FFF17B1A) [Code_Near_Jump]
;   <- 0xFFF56EE1 (sub_FFF56ED0) [Code_Near_Call]
;   <- 0xFFF56F1C (sub_FFF56F0B) [Code_Near_Call]
;   <- 0xFFF56F47 (sub_FFF56F36) [Code_Near_Call]
;   <- 0xFFF56F6E (sub_FFF56F61) [Code_Near_Call]
;   <- 0xFFF56F90 (sub_FFF56F83) [Code_Near_Call]
; ============================================================================

sub_FFF1B259:
  ; XREF IN: 0xFFF08B48(Code_Near_Call), 0xFFF17B25(Code_Near_Jump), 0xFFF56EE1(Code_Near_Call), 0xFFF56F1C(Code_Near_Call), 0xFFF56F47(Code_Near_Call), 0xFFF56F6E(Code_Near_Call), 0xFFF56F90(Code_Near_Call)
  FFF1B259  660F              mov.l   #0, r15
  FFF1B25B  6614              mov.l   #1, r4
  FFF1B25D  5B33              movu.b  r3, r3
loc_FFF1B25F:
  ; XREF IN: 0xFFF1B271(Code_Near_Jump)
  FFF1B25F  FD3815            movu.b  [r1+], r5
  FFF1B262  4735              cmp     r3, r5
  FFF1B264  1D                bne.s   loc_FFF1B269  ; XREF OUT: 0xFFF1B269:loc_FFF1B269
  FFF1B265  EF4F              mov.l   r4, r15
  FFF1B267  2E0C              bra.b   loc_FFF1B273  ; XREF OUT: 0xFFF1B273:loc_FFF1B273
loc_FFF1B269:
  ; XREF IN: 0xFFF1B264(Code_Near_Jump)
  FFF1B269  6012              sub     #1, r2
  FFF1B26B  5B22              movu.b  r2, r2
  FFF1B26D  6214              add     #1, r4
  FFF1B26F  6102              cmp     #0, r2
  FFF1B271  21EE              bne.b   loc_FFF1B25F  ; XREF OUT: 0xFFF1B25F:loc_FFF1B25F
loc_FFF1B273:
  ; XREF IN: 0xFFF1B267(Code_Near_Jump)
  FFF1B273  5BF1              movu.b  r15, r1
  FFF1B275  02                rts
