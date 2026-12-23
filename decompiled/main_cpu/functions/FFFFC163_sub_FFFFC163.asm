; ============================================================================
; Function: sub_FFFFC163
; Address:  0xFFFFC163 - 0xFFFFC17D (size=26 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF06217 (sub_FFF061EB) [Code_Near_Call]
;   <- 0xFFF0622C (sub_FFF061EB) [Code_Near_Call]
;   <- 0xFFFFC312 (sub_FFFFC2F7) [Code_Near_Call]
;   <- 0xFFFFC32A (sub_FFFFC2F7) [Code_Near_Call]
;   <- 0xFFFFC346 (sub_FFFFC2F7) [Code_Near_Call]
;   <- 0xFFFFC583 (sub_FFFFC575) [Code_Near_Jump]
; ============================================================================

sub_FFFFC163:
  ; XREF IN: 0xFFF06217(Code_Near_Call), 0xFFF0622C(Code_Near_Call), 0xFFFFC312(Code_Near_Call), 0xFFFFC32A(Code_Near_Call), 0xFFFFC346(Code_Near_Call), 0xFFFFC583(Code_Near_Jump)
  FFFFC163  660F              mov.l   #0, r15
  FFFFC165  2E11              bra.b   loc_FFFFC176  ; XREF OUT: 0xFFFFC176:loc_FFFFC176
loc_FFFFC167:
  ; XREF IN: 0xFFFFC178(Code_Near_Jump)
  FFFFC167  5814              movu.b  [r1], r4
  FFFFC169  4424              cmp     [r2], r4
  FFFFC16B  15                beq.s   loc_FFFFC170  ; XREF OUT: 0xFFFFC170:loc_FFFFC170
  FFFFC16C  661F              mov.l   #1, r15
  FFFFC16E  2E0C              bra.b   loc_FFFFC17A  ; XREF OUT: 0xFFFFC17A:loc_FFFFC17A
loc_FFFFC170:
  ; XREF IN: 0xFFFFC16B(Code_Near_Jump)
  FFFFC170  6211              add     #1, r1
  FFFFC172  6212              add     #1, r2
  FFFFC174  6013              sub     #1, r3
loc_FFFFC176:
  ; XREF IN: 0xFFFFC165(Code_Near_Jump)
  FFFFC176  6103              cmp     #0, r3
  FFFFC178  21EF              bne.b   loc_FFFFC167  ; XREF OUT: 0xFFFFC167:loc_FFFFC167
loc_FFFFC17A:
  ; XREF IN: 0xFFFFC16E(Code_Near_Jump)
  FFFFC17A  EFF1              mov.l   r15, r1
  FFFFC17C  02                rts
