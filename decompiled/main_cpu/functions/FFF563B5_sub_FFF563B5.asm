; ============================================================================
; Function: sub_FFF563B5
; Address:  0xFFF563B5 - 0xFFF5640D (size=88 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF56479 (sub_FFF56456) [Code_Near_Call]
;   <- 0xFFF56495 (sub_FFF56456) [Code_Near_Call]
; ============================================================================

sub_FFF563B5:
  ; XREF IN: 0xFFF56479(Code_Near_Call), 0xFFF56495(Code_Near_Call)
  FFF563B5  5B33              movu.b  r3, r3
  FFF563B7  6103              cmp     #0, r3
  FFF563B9  17                beq.s   loc_FFF563C0  ; XREF OUT: 0xFFF563C0:loc_FFF563C0
  FFF563BA  6113              cmp     #1, r3
  FFF563BC  2027              beq.b   loc_FFF563E3  ; XREF OUT: 0xFFF563E3:loc_FFF563E3
  FFF563BE  2E4E              bra.b   loc_FFF5640C  ; XREF OUT: 0xFFF5640C:loc_FFF5640C
loc_FFF563C0:
  ; XREF IN: 0xFFF563B9(Code_Near_Jump)
  FFF563C0  5825              movu.b  [r2], r5
  FFF563C2  6C85              shll    #8, r5
  FFF563C4  492501            add     1[r2], r5
  FFF563C7  FD74950A          divu    #0Ah, r5
  FFF563CB  5F53              movu.w  r5, r3
  FFF563CD  EF35              mov.l   r3, r5
  FFF563CF  FD749564          divu    #64h, r5 ; 'd'
  FFF563D3  C315              mov.b   r5, [r1]
  FFF563D5  EF35              mov.l   r3, r5
  FFF563D7  FD749564          divu    #64h, r5 ; 'd'
  FFF563DB  751564            mul     #64h, r5 ; 'd'
  FFF563DE  4353              sub     r5, r3
  FFF563E0  801B              mov.b   r3, 1[r1]
  FFF563E2  02                rts
loc_FFF563E3:
  ; XREF IN: 0xFFF563BC(Code_Near_Jump)
  FFF563E3  5825              movu.b  [r2], r5
  FFF563E5  6C85              shll    #8, r5
  FFF563E7  492501            add     1[r2], r5
  FFF563EA  5F55              movu.w  r5, r5
  FFF563EC  FB2AE803          mov.l   #3E8h, r2
  FFF563F0  EF54              mov.l   r5, r4
  FFF563F2  FC2724            divu    r2, r4
  FFF563F5  C314              mov.b   r4, [r1]
  FFF563F7  EF54              mov.l   r5, r4
  FFF563F9  FC2724            divu    r2, r4
  FFF563FC  4F24              mul     r2, r4
  FFF563FE  4345              sub     r4, r5
  FFF56400  75153C            mul     #3Ch, r5 ; '<'
  FFF56403  7255F401          add     #1F4h, r5, r5
  FFF56407  FC2725            divu    r2, r5
  FFF5640A  801D              mov.b   r5, 1[r1]
loc_FFF5640C:
  ; XREF IN: 0xFFF563BE(Code_Near_Jump)
  FFF5640C  02                rts
