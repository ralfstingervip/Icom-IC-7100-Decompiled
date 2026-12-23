; ============================================================================
; Function: sub_FFF229AE
; Address:  0xFFF229AE - 0xFFF229E6 (size=56 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2194F (sub_FFF2193A) [Code_Near_Call]
;   <- 0xFFF22957 (sub_FFF228EB) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF0E4D1 (sub_FFF0E4D1) [Code_Near_Call]
;   -> 0xFFF0E55D (sub_FFF0E55D) [Code_Near_Call]
;   -> 0xFFF3EEC4 (sub_FFF3EEC4) [Code_Near_Jump]
; ============================================================================

sub_FFF229AE:
  ; XREF IN: 0xFFF2194F(Code_Near_Call), 0xFFF22957(Code_Near_Call)
  FFF229AE  6E67              pushm   r6-r7
  FFF229B0  FB42AED50000      mov.l   #byte_D5AE, r4  ; XREF OUT: 0x0000D5AE:byte_D5AE
  FFF229B6  DF16              mov.w   r1, r6
  FFF229B8  F84401            mov.b   #1, [r4]
  FFF229BB  0557C001          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF229BF  FB12C1D50000      mov.l   #byte_D5C1, r1  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF229C5  EF62              mov.l   r6, r2
  FFF229C7  EF17              mov.l   r1, r7
  FFF229C9  7612E803          mul     #3E8h, r2
  FFF229CD  6613              mov.l   #1, r3
  FFF229CF  0502BBFE          bsr.a   sub_FFF0E4D1  ; XREF OUT: 0xFFF0E4D1:sub_FFF0E4D1
  FFF229D3  6106              cmp     #0, r6
  FFF229D5  FCDB28            scge.l  r2
  FFF229D8  6603              mov.l   #0, r3
  FFF229DA  EF71              mov.l   r7, r1
  FFF229DC  0581BBFE          bsr.a   sub_FFF0E55D  ; XREF OUT: 0xFFF0E55D:sub_FFF0E55D
  FFF229E0  6F67              popm    r6-r7
  FFF229E2  04E2C401          bra.a   sub_FFF3EEC4  ; XREF OUT: 0xFFF3EEC4:sub_FFF3EEC4
