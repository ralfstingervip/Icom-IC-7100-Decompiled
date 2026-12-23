; ============================================================================
; Function: sub_FFF3DB72
; Address:  0xFFF3DB72 - 0xFFF3DBA9 (size=55 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3DB18 (sub_FFF3DAA5) [Code_Near_Call]
;   <- 0xFFF3DB5C (sub_FFF3DAA5) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF3D233 (sub_FFF3D233) [Code_Near_Call]
;   -> 0xFFF3D413 (sub_FFF3D413) [Code_Near_Call]
; ============================================================================

sub_FFF3DB72:
  ; XREF IN: 0xFFF3DB18(Code_Near_Call), 0xFFF3DB5C(Code_Near_Call)
  FFF3DB72  6E67              pushm   r6-r7
  FFF3DB74  6040              sub     #4, sp
  FFF3DB76  EF17              mov.l   r1, r7
  FFF3DB78  FB12BE360000      mov.l   #byte_36BE, r1  ; XREF OUT: 0x000036BE:byte_36BE
  FFF3DB7E  5B22              movu.b  r2, r2
  FFF3DB80  6606              mov.l   #0, r6
  FFF3DB82  E301              mov.l   r1, 4+var_4[sp]
  FFF3DB84  6102              cmp     #0, r2
  FFF3DB86  2012              beq.b   loc_FFF3DB98  ; XREF OUT: 0xFFF3DB98:loc_FFF3DB98
  FFF3DB88  EF01              mov.l   sp, r1
  FFF3DB8A  39A9F6            bsr.w   sub_FFF3D233  ; XREF OUT: 0xFFF3D233:sub_FFF3D233
  FFF3DB8D  EC01              mov.l   4+var_4[sp], r1
  FFF3DB8F  FB42BE360000      mov.l   #byte_36BE, r4  ; XREF OUT: 0x000036BE:byte_36BE
  FFF3DB95  FF0641            sub     r4, r1, r6
loc_FFF3DB98:
  ; XREF IN: 0xFFF3DB86(Code_Near_Jump)
  FFF3DB98  7544C0            mov.l   #-40h, r4
  FFF3DB9B  6683              mov.l   #8, r3
  FFF3DB9D  EF72              mov.l   r7, r2
  FFF3DB9F  3974F8            bsr.w   sub_FFF3D413  ; XREF OUT: 0xFFF3D413:sub_FFF3D413
  FFF3DBA2  4B16              add     r1, r6
  FFF3DBA4  5B61              movu.b  r6, r1
  FFF3DBA6  3F6703            rtsd    #0Ch, r6-r7
