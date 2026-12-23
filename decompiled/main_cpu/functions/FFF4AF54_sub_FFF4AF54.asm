; ============================================================================
; Function: sub_FFF4AF54
; Address:  0xFFF4AF54 - 0xFFF4AF8A (size=54 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4AEB4 (sub_FFF4AE8A) [Code_Near_Call]
;   <- 0xFFF4AF08 (sub_FFF4AEBE) [Code_Near_Call]
;   <- 0xFFF4AF4A (sub_FFF4AF12) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1AEA6 (sub_FFF1AEA6) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
; ============================================================================

sub_FFF4AF54:
  ; XREF IN: 0xFFF4AEB4(Code_Near_Call), 0xFFF4AF08(Code_Near_Call), 0xFFF4AF4A(Code_Near_Call)
  FFF4AF54  7EA6              push.l  r6
  FFF4AF56  6040              sub     #4, sp
  FFF4AF58  EF25              mov.l   r2, r5
  FFF4AF5A  FF0221            sub     r2, r1, r2
  FFF4AF5D  EF16              mov.l   r1, r6
  FFF4AF5F  6012              sub     #1, r2
  FFF4AF61  715101            add     #1, r5, r1
  FFF4AF64  0542FFFC          bsr.a   sub_FFF1AEA6  ; XREF OUT: 0xFFF1AEA6:sub_FFF1AEA6
  FFF4AF68  75452A            mov.l   #2Ah, r5 ; '*'
  FFF4AF6B  C301              mov.b   r1, 4+var_4[sp]
  FFF4AF6D  FD2065            mov.b   r5, [r6+]
  FFF4AF70  EF02              mov.l   sp, r2
  FFF4AF72  6623              mov.l   #2, r3
  FFF4AF74  EF61              mov.l   r6, r1
  FFF4AF76  055CFDFC          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF4AF7A  6226              add     #2, r6
  FFF4AF7C  66D5              mov.l   #0Dh, r5
  FFF4AF7E  FD2065            mov.b   r5, [r6+]
  FFF4AF81  716101            add     #1, r6, r1
  FFF4AF84  F8640A            mov.b   #0Ah, [r6]
  FFF4AF87  3F6602            rtsd    #8, r6-r6
